/*
  All Instructions

  ATENÇÃO: este exemplo existe só para testar o disassembler.
  NÃO GRAVE NA PLACA: ele contém SPM, BREAK, SLEEP e escritas em endereços
  arbitrários, e não faz nada de útil quando executado.

  Contém todas as formas canônicas das instruções listadas no datasheet do
  ATmega328P (páginas 281 a 284), com operandos nos limites. Apelidos como
  CLR, LSL, ROL, TST, SBR, CBR, SER, BRLO e BRSH geram o mesmo opcode de outra
  instrução (EOR, ADD, ADC, AND, ORI, ANDI, LDI, BRCS e BRCC).
*/

__attribute__((naked, noinline, used)) void all_instructions(void) {
  asm volatile(
    // Aritmética e lógica, dois registradores
    ".irp op, add, adc, sub, sbc, and, or, eor, cp, cpc, mul, mov \n\t"
    "\\op r0, r31   \n\t"
    "\\op r31, r0   \n\t"
    "\\op r15, r16  \n\t"
    "\\op r16, r15  \n\t"
    ".endr          \n\t"

    // Registrador e constante (r16 a r31)
    ".irp op, subi, sbci, andi, ori, cpi, ldi \n\t"
    "\\op r16, 0x00 \n\t"
    "\\op r31, 0xFE \n\t"
    "\\op r21, 0xA5 \n\t"
    ".endr          \n\t"

    // Par de registradores e constante de 6 bits
    ".irp op, adiw, sbiw \n\t"
    "\\op r24, 0    \n\t"
    "\\op r26, 15   \n\t"
    "\\op r28, 16   \n\t"
    "\\op r30, 63   \n\t"
    ".endr          \n\t"

    // Um registrador
    ".irp op, com, neg, inc, dec, asr, lsr, ror, swap, push, pop \n\t"
    "\\op r0        \n\t"
    "\\op r31       \n\t"
    ".endr          \n\t"

    // Multiplicações com registradores restritos
    "muls r16, r31  \n\t"
    "muls r31, r16  \n\t"
    ".irp op, mulsu, fmul, fmuls, fmulsu \n\t"
    "\\op r16, r23  \n\t"
    "\\op r23, r16  \n\t"
    ".endr          \n\t"
    "movw r0, r30   \n\t"
    "movw r30, r0   \n\t"

    // Memória de dados
    ".irp ptr, X, X+, -X, Y, Y+, -Y, Z, Z+, -Z \n\t"
    "ld r0, \\ptr   \n\t"
    "ld r25, \\ptr  \n\t"
    "st \\ptr, r0   \n\t"
    "st \\ptr, r25  \n\t"
    ".endr          \n\t"
    ".irp q, 1, 7, 8, 24, 31, 32, 47, 63 \n\t"
    "ldd r0, Y+\\q  \n\t"
    "ldd r31, Z+\\q \n\t"
    "std Y+\\q, r31 \n\t"
    "std Z+\\q, r0  \n\t"
    ".endr          \n\t"
    "lds r0, 0x0100  \n\t"
    "lds r31, 0xFFFF \n\t"
    "sts 0x0100, r31 \n\t"
    "sts 0xFFFF, r0  \n\t"

    // Memória de programa
    "lpm            \n\t"
    "lpm r0, Z      \n\t"
    "lpm r31, Z     \n\t"
    "lpm r0, Z+     \n\t"
    "lpm r29, Z+    \n\t"
    "spm            \n\t"

    // Entrada e saída
    "in r0, 0x00    \n\t"
    "in r31, 0x3F   \n\t"
    "in r16, 0x25   \n\t"
    "out 0x00, r31  \n\t"
    "out 0x3F, r0   \n\t"
    "out 0x1A, r17  \n\t"
    "sbi 0x00, 7    \n\t"
    "sbi 0x1F, 0    \n\t"
    "cbi 0x00, 7    \n\t"
    "cbi 0x1F, 0    \n\t"

    // Bits de registrador
    "bst r0, 7      \n\t"
    "bst r31, 0     \n\t"
    "bld r0, 7      \n\t"
    "bld r31, 0     \n\t"

    // Bits do SREG
    ".irp op, sec, sez, sen, sev, ses, seh, set, sei \n\t"
    "\\op           \n\t"
    ".endr          \n\t"
    ".irp op, clc, clz, cln, clv, cls, clh, clt, cli \n\t"
    "\\op           \n\t"
    ".endr          \n\t"

    // Pulos condicionais, inclusive sobre uma instrução de 32 bits
    "cpse r0, r31   \n\t"
    "nop            \n\t"
    "sbrc r0, 7     \n\t"
    "nop            \n\t"
    "sbrs r31, 0    \n\t"
    "nop            \n\t"
    "sbic 0x1F, 0   \n\t"
    "nop            \n\t"
    "sbis 0x00, 7   \n\t"
    "lds r16, 0x0100 \n\t"

    // Os 16 desvios condicionais, para trás e para frente
    ".irp op, brcs, breq, brmi, brvs, brlt, brhs, brts, brie, brcc, brne, brpl, brvc, brge, brhc, brtc, brid \n\t"
    "1: nop         \n\t"
    "\\op 1b        \n\t"
    "\\op 2f        \n\t"
    "nop            \n\t"
    "2: nop         \n\t"
    ".endr          \n\t"

    // Desvios condicionais na distância máxima (+63 e -64 words)
    "breq 3f        \n\t"
    "4: .rept 63    \n\t"
    "nop            \n\t"
    ".endr          \n\t"
    "3: brne 4b     \n\t"

    // Desvios e chamadas
    "rjmp 5f        \n\t"
    "6: ret         \n\t"
    "5: rcall 6b    \n\t"
    "call 6b        \n\t"
    "rcall 7f       \n\t"
    "jmp 8f         \n\t"
    "7: reti        \n\t"
    "8: icall       \n\t"

    // Controle
    "nop            \n\t"
    "sleep          \n\t"
    "wdr            \n\t"
    "break          \n\t"
    "sbrc r16, 0    \n\t"
    "ijmp           \n\t"
    "ret            \n\t"
  );
}

void setup() {
  all_instructions();
}

void loop() {
}
