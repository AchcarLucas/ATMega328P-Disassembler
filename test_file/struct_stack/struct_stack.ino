/*
  Struct Stack

  Estruturas e vetores locais, acessados por deslocamento a partir de Y e Z.
  Exercita: LDD, STD, criação do quadro de pilha (IN / OUT em SPL e SPH).
*/

struct Sample {
  uint8_t  id;
  uint16_t value;
  uint8_t  history[24];
  uint32_t total;
  uint8_t  flags;
};

volatile uint8_t output;

__attribute__((noinline)) void update(struct Sample *s, uint8_t n) {
  s->id    += n;
  s->value += s->id;
  s->total += s->value;
  s->flags ^= s->history[23];
}

__attribute__((noinline)) uint8_t process(uint8_t seed) {
  volatile uint8_t buffer[48];
  struct Sample sample;

  memset(&sample, seed, sizeof(sample));
  for (uint8_t i = 0; i < sizeof(buffer); i++) {
    buffer[i] = seed + i;
  }

  update(&sample, buffer[5]);
  update(&sample, buffer[40]);

  return sample.flags + sample.total + buffer[47];
}

void setup() {
}

void loop() {
  output = process(output);
}
