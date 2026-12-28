#!/usr/bin/env python3
"""Compara a saída do disassembler com a do avr-objdump.

Uso:
  compare_reference.py <disassembler>                     usa os .asm versionados
  compare_reference.py <disassembler> --objdump <caminho> gera a referência na hora
  ... --all-opcodes   também compara as 65.536 words possíveis (exige --objdump)

Também confere que o modo padrão (com mapa de partições) concorda com o modo
--linear em todas as instruções alcançadas, e mostra quais instruções do
datasheet aparecem nos exemplos.
"""
import argparse
import collections
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DATASHEET = ROOT / "docs/Atmel-7810-Automotive-Microcontrollers-ATmega328P_Datasheet.pdf"
FLASH_SIZE = 0x8000

# Mesmo opcode de outra instrução (manual, "see ..."): a saída usa a canônica.
ALIASES = {
    "BCLR", "BSET", "BRBC", "BRBS", "BRLO", "BRSH", "CBR", "CLR",
    "LSL", "ROL", "SBR", "SER", "TST",
}
RELATIVE = re.compile(r"^(RJMP|RCALL|BR[A-Z]{2})$")


def normalize(text, address):
    """Mnemônico e operandos em forma comum às duas ferramentas."""
    text = text.split(";")[0].strip()
    parts = text.split(None, 1)
    name = parts[0].upper()
    operands = [o.strip().upper() for o in parts[1].split(",")] if len(parts) > 1 else []
    result = []
    for operand in operands:
        relative = re.match(r"^\.([+-]\d+)$", operand)
        if relative:
            value = (address + 2 + int(relative[1])) % FLASH_SIZE
        elif re.match(r"^(0X[0-9A-F]+|\d+)$", operand):
            value = int(operand, 0)
            if name in ("JMP", "CALL") or RELATIVE.match(name):
                value %= 0x800000
        else:
            value = operand
        result.append(value)
    return (name, *result)


def parse_ours(output):
    output = re.sub(r"\x1b\[[0-9;]*m", "", output)
    found = {}
    for line in output.splitlines():
        m = re.match(r"^([0-9a-f]+):\s+([0-9a-f]{4}(?:[0-9a-f]{4})?)\s+(\S.*)$", line)
        if m:
            address = int(m[1], 16)
            if address in found:
                sys.exit(f"Endereço repetido na saída: {address:#x}")
            found[address] = normalize(m[3], address)
    return found


def parse_objdump(listing):
    """Aceita também listagens sem -z, em que '...' resume bytes zerados."""
    found, skipped, end = {}, False, None
    for line in listing.splitlines():
        if line.strip() == "...":
            skipped = True
            continue
        m = re.match(r"^\s*([0-9a-f]+):\t([0-9a-f ]+?)\s*\t(.*)$", line)
        if not m:
            continue
        address = int(m[1], 16)
        if skipped:
            for hole in range(end, address, 2):
                found[hole] = ("NOP",)
            skipped = False
        found[address] = normalize(m[3], address)
        end = address + len(m[2].split())
    return found


def run(*cmd):
    done = subprocess.run([str(c) for c in cmd], capture_output=True, text=True, errors="replace")
    if done.returncode:
        sys.exit(f"Falhou ({done.returncode}): {' '.join(map(str, cmd))}\n{done.stderr}")
    return done.stdout


def differences(ours, reference):
    for address in sorted(set(ours) | set(reference)):
        a, b = ours.get(address), reference.get(address)
        if a != b:
            yield address, a, b


def show(entry):
    if entry is None:
        return "(ausente)"
    return " ".join([entry[0], ", ".join(hex(o) if isinstance(o, int) else o for o in entry[1:])]).strip()


def report(title, diffs, total, limit=12):
    diffs = list(diffs)
    print(f"{'OK  ' if not diffs else 'ERRO'} {title}: {total - len(diffs) if diffs else total}/{total}")
    for address, a, b in diffs[:limit]:
        print(f"       {address:#06x}  nosso: {show(a):28} referência: {show(b)}")
    if len(diffs) > limit:
        print(f"       ... e mais {len(diffs) - limit}")
    return len(diffs)


def datasheet_mnemonics():
    if not shutil.which("pdftotext"):
        return None
    text = run("pdftotext", "-layout", "-f", 281, "-l", 284, DATASHEET, "-")
    return set(re.findall(r"^\s*([A-Z]{2,6})(?=\s)", text, re.M)) - {"MCU"}


def compare_examples(binary, objdump):
    failures, seen = 0, collections.Counter()
    for image in sorted(ROOT.glob("test_file/*/build/*.hex")):
        listing = image.with_suffix(".asm")
        if objdump:
            reference = parse_objdump(run(objdump, "-m", "avr5", "-D", "-z", image))
        elif listing.exists():
            reference = parse_objdump(listing.read_text())
        else:
            print(f"--   {image.name}: sem .asm versionado; use --objdump")
            continue
        linear = parse_ours(run(binary, "--linear", image))
        failures += report(image.name, differences(linear, reference), len(reference))
        seen.update(entry[0] for entry in reference.values())

        # No modo padrão, o que não é .WORD precisa ser igual ao modo linear.
        mapped = parse_ours(run(binary, image))
        code = {a: e for a, e in mapped.items() if e[0] != ".WORD"}
        wrong = [(a, e, linear.get(a)) for a, e in sorted(code.items()) if linear.get(a) != e]
        failures += report(f"{image.name} (com partições)", wrong, len(code))

    known = datasheet_mnemonics()
    if known is None:
        print("--   cobertura: pdftotext não instalado, pulado")
    else:
        missing = known - ALIASES - set(seen)
        total = len(known - ALIASES)
        print(f"{'OK  ' if not missing else 'ERRO'} cobertura do datasheet: {total - len(missing)}/{total}"
              + (f", faltam {sorted(missing)}" if missing else ""))
        failures += len(missing)
    return failures


def record(address, kind, data):
    raw = bytes([len(data), address >> 8, address & 0xFF, kind]) + data
    return ":" + (raw + bytes([-sum(raw) & 0xFF])).hex().upper()


def compare_all_opcodes(binary, objdump):
    """Cada word é seguida de 0000: basta para completar as de 32 bits."""
    failures, total = 0, 0
    per_file = FLASH_SIZE // 4
    with tempfile.TemporaryDirectory() as tmp:
        image = Path(tmp) / "opcodes.hex"
        for first in range(0, 0x10000, per_file):
            data = b"".join(op.to_bytes(2, "little") + b"\0\0" for op in range(first, first + per_file))
            lines = [record(a, 0, data[a:a + 16]) for a in range(0, len(data), 16)]
            image.write_text("\n".join(lines + [":00000001FF"]) + "\n")
            ours = parse_ours(run(binary, "--linear", image))
            reference = parse_objdump(run(objdump, "-m", "avr5", "-D", "-z", image))
            total += per_file
            diffs = list(differences(ours, reference))
            if diffs:
                failures += report(f"opcodes {first:#06x} a {first + per_file - 1:#06x}", diffs, per_file)
    print(f"{'OK  ' if not failures else 'ERRO'} todas as words: {total} comparadas, {failures} diferenças")
    return failures


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("binary", type=Path)
    parser.add_argument("--objdump", type=Path)
    parser.add_argument("--all-opcodes", action="store_true")
    args = parser.parse_args()
    if args.all_opcodes and not args.objdump:
        parser.error("--all-opcodes exige --objdump")

    binary = args.binary.resolve()
    failures = compare_examples(binary, args.objdump)
    if args.all_opcodes:
        failures += compare_all_opcodes(binary, args.objdump)
    print(f"\n{'Tudo certo.' if not failures else f'{failures} diferenças.'}")
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main())
