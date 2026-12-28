#!/usr/bin/env python3
"""Compila os exemplos de test_file/ para o Arduino Uno (ATmega328P).

Usa o avr-gcc e o core Arduino AVR instalados pela IDE, com as mesmas opções
do platform.txt. Gera em <exemplo>/build/ o .hex, o .asm (sempre pelo
avr-objdump, nunca pelo nosso programa) e as versões com bootloader.

Uso: build_examples.py [nome ...]      (sem nomes: todos os exemplos novos)
"""
import argparse
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
EXAMPLES = ROOT / "test_file"
# Gerados pela IDE e versionados: não são recompilados.
KEEP = {"blink", "empty"}

PACKAGE = Path.home() / ".arduino15/packages/arduino"
FLASH_SIZE = 0x8000


def newest(folder):
    versions = sorted(p for p in folder.glob("*") if p.is_dir())
    if not versions:
        sys.exit(f"Não encontrado: {folder}")
    return versions[-1]


def run(*cmd, cwd=None):
    done = subprocess.run([str(c) for c in cmd], capture_output=True, text=True, cwd=cwd)
    if done.returncode:
        sys.exit(f"Falhou: {' '.join(map(str, cmd))}\n{done.stderr}")
    return done.stdout


def hex_body(path):
    """Registros sem EOF (01) nem endereço de início (03/05)."""
    lines = path.read_text().split()
    return [l for l in lines if l[7:9] not in ("01", "03", "05")]


def hex_to_bin(lines):
    image, base = bytearray(b"\xff" * FLASH_SIZE), 0
    for line in lines:
        raw = bytes.fromhex(line[1:])
        address, kind, data = raw[1] << 8 | raw[2], raw[3], raw[4:-1]
        if kind == 0:
            image[base + address:base + address + len(data)] = data
        elif kind == 2:
            base = int.from_bytes(data, "big") << 4
        elif kind == 4:
            base = int.from_bytes(data, "big") << 16
    assert len(image) == FLASH_SIZE, "programa maior que a flash"
    return bytes(image)


def build(name, tools, core):
    sketch = EXAMPLES / name / f"{name}.ino"
    if not sketch.exists():
        sys.exit(f"Exemplo não encontrado: {sketch}")
    out = EXAMPLES / name / "build"
    out.mkdir(exist_ok=True)

    common = ["-c", "-g", "-Os", "-w", "-ffunction-sections", "-fdata-sections", "-flto",
              "-mmcu=atmega328p", "-DF_CPU=16000000L", "-DARDUINO=10819",
              "-DARDUINO_AVR_UNO", "-DARDUINO_ARCH_AVR",
              f"-I{core}/cores/arduino", f"-I{core}/variants/standard"]
    c_flags = common + ["-std=gnu11", "-fno-fat-lto-objects"]
    cpp_flags = common + ["-std=gnu++11", "-fpermissive", "-fno-exceptions",
                          "-fno-threadsafe-statics", "-Wno-error=narrowing"]

    with tempfile.TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        source = tmp / f"{name}.ino.cpp"
        source.write_text(f'#include <Arduino.h>\n#line 1 "{name}.ino"\n' + sketch.read_text())
        # Caminhos relativos: o caminho do projeto não vai para os arquivos gerados.
        run(tools / "avr-g++", *cpp_flags, source.name, "-o", "sketch.o", cwd=tmp)

        objects = []
        for src in sorted((core / "cores/arduino").iterdir()):
            obj = tmp / (src.name + ".o")
            if src.suffix == ".c":
                run(tools / "avr-gcc", *c_flags, src, "-o", obj)
            elif src.suffix == ".cpp":
                run(tools / "avr-g++", *cpp_flags, src, "-o", obj)
            elif src.suffix == ".S":
                run(tools / "avr-gcc", *common, "-x", "assembler-with-cpp", src, "-o", obj)
            else:
                continue
            objects.append(obj)
        run(tools / "avr-gcc-ar", "rcs", tmp / "core.a", *objects)

        elf = tmp / f"{name}.elf"
        run(tools / "avr-gcc", "-w", "-Os", "-g", "-flto", "-fuse-linker-plugin",
            "-Wl,--gc-sections", "-mmcu=atmega328p", "-o", elf,
            tmp / "sketch.o", tmp / "core.a", "-lm")
        run(tools / "avr-objcopy", "-O", "ihex", "-R", ".eeprom", elf, out / f"{name}.hex")

    program = hex_body(out / f"{name}.hex")
    bootloader = hex_body(core / "bootloaders/optiboot/optiboot_atmega328.hex")
    merged = [":020000040000FA"] + program + bootloader
    boot_hex = out / f"{name}.with_bootloader.hex"
    boot_hex.write_text("\n".join(merged + [":00000001FF"]) + "\n")
    (out / f"{name}.with_bootloader.bin").write_bytes(hex_to_bin(merged))

    for image in (f"{name}.hex", f"{name}.with_bootloader.hex"):
        listing = run(tools / "avr-objdump", "-m", "avr5", "-D", image, cwd=out)
        (out / image).with_suffix(".asm").write_text(listing)

    size = sum(int(l[1:3], 16) for l in program if l[7:9] == "00")
    print(f"{name}: {size} bytes")


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("names", nargs="*")
    names = parser.parse_args().names
    if KEEP & set(names):
        sys.exit("blink e empty são originais da IDE e não são recompilados.")
    names = names or sorted(p.name for p in EXAMPLES.iterdir() if p.is_dir() and p.name not in KEEP)

    tools = newest(PACKAGE / "tools/avr-gcc") / "bin"
    core = newest(PACKAGE / "hardware/avr")
    for name in names:
        build(name, tools, core)


if __name__ == "__main__":
    main()
