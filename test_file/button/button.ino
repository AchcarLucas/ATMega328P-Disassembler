/*
  Button

  Lê um botão no pino 2 (PD2) e copia o estado para o LED do pino 13 (PB5),
  acessando diretamente os registradores das portas.
  Exercita: SBI, CBI, SBIC, SBIS, SBRC, BST, BLD.
*/

volatile uint8_t state;

void setup() {
  DDRB  |= _BV(DDB5);           // SBI: LED como saída
  DDRD  &= ~_BV(DDD2);          // CBI: botão como entrada
  PORTD |= _BV(PORTD2);         // SBI: liga o pull-up
}

void loop() {
  if (PIND & _BV(PIND2)) {      // SBIS / SBIC
    PORTB &= ~_BV(PORTB5);
  } else {
    PORTB |= _BV(PORTB5);
  }

  while (PIND & _BV(PIND3)) {
  }

  uint8_t value = state;
  if (value & 0x10) {           // SBRC
    PORTB |= _BV(PORTB4);
  }

  // Copia o bit 2 de PIND para o bit 7 de value
  uint8_t input = PIND;
  asm volatile(
    "bst %1, 2 \n\t"
    "bld %0, 7 \n\t"
    : "+r" (value)
    : "r" (input)
  );
  state = value;
}
