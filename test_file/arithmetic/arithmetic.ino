/*
  Arithmetic

  Multiplicações, deslocamentos, negação e comparações com sinal.
  Exercita: MUL, MULSU, NEG, ASR, LSR, ROR, SWAP, BRGE, BRTC.

  As variáveis são volatile para o compilador não calcular tudo antes.
*/

volatile uint8_t  ua = 37, ub = 200;
volatile int8_t   sa = -12, sb = 90;
volatile uint16_t uw = 51234;
volatile int16_t  sw = -1234;
volatile int32_t  sl = -70000;
volatile int32_t  result;

void setup() {
}

void loop() {
  result = ua * ub;             // MUL (sem sinal)
  result = sa * sb;             // MULSU + MUL (com sinal, em 16 bits)
  result = sa * ub;             // MULSU (com e sem sinal)

  uw = uw >> 1;                 // LSR + ROR
  sw = sw >> 1;                 // ASR + ROR
  ua = (ua << 4) | (ua >> 4);   // SWAP
  sa = -sa;                     // NEG

  if (sa < sb) {                // BRGE
    sl = sl * sw;
  } else if (sa < 0) {
    sl = sl / 7;
  }

  result = sl;
}
