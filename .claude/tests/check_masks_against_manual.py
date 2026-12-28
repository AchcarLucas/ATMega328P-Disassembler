#!/usr/bin/env python3
"""Confere as máscaras de headers/opcode.h com os opcodes do manual em docs/.

Compara pelo nome da instrução, então detecta também máscaras trocadas entre
si. Exige o pdftotext (pacote poppler-utils); sem ele, avisa e não verifica.
"""
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
MANUAL = ROOT / "docs/atmel-0856-avr-instruction-set-manual.pdf"
GROUP = r"[01A-Za-z]{4}"


def shape(mask):
    """Só os bits fixos importam: 0, 1 ou x."""
    return re.sub(r"[^01]", "x", mask.replace(" ", ""))


def manual_opcodes():
    """{instrução: {formato: página}}, a partir das páginas 30 a 188."""
    text = subprocess.run(["pdftotext", "-layout", str(MANUAL), "-"],
                          capture_output=True, text=True, check=True).stdout
    opcodes, name = {}, None
    for number, page in enumerate(text.split("\f"), 1):
        if number < 30:
            continue
        # A página de SBCI traz dois títulos na mesma linha; vale o primeiro.
        for line in page.splitlines():
            title = re.match(r"^\s*\d+\.\s+([A-Z]+)(?:\s+\([A-Z -]+\))?(?:\s+[–-]\s|\s*$)", line)
            if title:
                name = title[1]
            row = re.search(rf"(?<!\w)({GROUP})\s+({GROUP})\s+({GROUP})\s+({GROUP})\s*$", line)
            if row and name and re.search("[01]", row[1]):
                opcodes.setdefault(name, {}).setdefault(shape("".join(row.groups())), number)
    return opcodes


def main():
    if not shutil.which("pdftotext"):
        print("pdftotext não instalado: verificação pulada.")
        return 0

    manual = manual_opcodes()
    header = (ROOT / "headers/opcode.h").read_text(encoding="latin-1")
    failures = checked = 0
    for macro, mask in re.findall(r'#define (\w+)_MASK\s+"([^"]+)"', header):
        # LD_X_II -> LD, LDS_32 -> LDS, STD_Y_I -> STD
        name = macro.split("_")[0]
        first_word = shape(mask)[:16]
        options = dict(manual.get(name, {}))
        if name == "STD":
            options.update(manual.get("ST", {}))
        checked += 1
        if first_word not in options:
            failures += 1
            expected = ", ".join(f"{m} (p. {p})" for m, p in options.items()) or "não encontrada"
            print(f"ERRO {macro}: {first_word}; no manual: {expected}")
    print(f"{checked - failures}/{checked} máscaras iguais às do manual.")
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main())
