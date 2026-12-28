/*
  Progmem Table

  Guarda textos e uma tabela de funções na memória flash.
  Exercita: LPM, ICALL e a separação entre código e dados.

  As funções da tabela só são chamadas por ponteiro (ICALL), então o mapa
  de partições não consegue descobrir que elas são código.
*/

#include <avr/pgmspace.h>

const char text_on[]  PROGMEM = "LED ligado";
const char text_off[] PROGMEM = "LED desligado";

typedef void (*action_t)(void);

volatile uint8_t last_char;
volatile uint8_t selected;

void led_on(void)  { PORTB |= _BV(PORTB5); }
void led_off(void) { PORTB &= ~_BV(PORTB5); }

const action_t actions[] PROGMEM = { led_on, led_off };
const char *const texts[] PROGMEM = { text_on, text_off };

void setup() {
  DDRB |= _BV(DDB5);
}

void loop() {
  uint8_t i = selected & 1;

  action_t action = (action_t) pgm_read_word(&actions[i]);
  action();                     // ICALL

  const char *p = (const char *) pgm_read_word(&texts[i]);
  char c;
  while ((c = pgm_read_byte(p++)) != 0) {   // LPM
    last_char = c;
  }

  selected++;
}
