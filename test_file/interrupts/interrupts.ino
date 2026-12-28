/*
  Interrupts

  Usa a interrupção externa INT0 e o Timer1, dormindo entre os eventos.
  Exercita: vetores com destinos próprios, RETI, SEI, CLI, SLEEP, WDR.
*/

#include <avr/interrupt.h>
#include <avr/sleep.h>
#include <avr/wdt.h>

volatile uint8_t  presses;
volatile uint16_t ticks;

ISR(INT0_vect) {
  presses++;
}

ISR(TIMER1_COMPA_vect) {
  ticks++;
  PINB = _BV(PINB5);            // inverte o LED
}

void setup() {
  cli();
  DDRB  |= _BV(DDB5);
  EICRA  = _BV(ISC01);          // INT0 na borda de descida
  EIMSK |= _BV(INT0);
  TCCR1A = 0;
  TCCR1B = _BV(WGM12) | _BV(CS12);
  OCR1A  = 31249;               // 0,5 s a 16 MHz com prescaler 256
  TIMSK1 = _BV(OCIE1A);
  wdt_enable(WDTO_2S);
  set_sleep_mode(SLEEP_MODE_IDLE);
  sei();
}

void loop() {
  wdt_reset();                  // WDR
  sleep_mode();                 // SLEEP

  uint16_t copy;
  cli();
  copy = ticks;
  sei();

  if (copy > 100 && presses > 3) {
    presses = 0;
  }
}
