/*
  Serial

  Envia um contador pela serial. É um programa maior que os outros, com
  métodos virtuais (Print / HardwareSerial), interrupções da USART e textos
  copiados da flash para a RAM na inicialização.
*/

int counter = 1;

void setup() {
  Serial.begin(9600);
  Serial.println("ATMega328P-Disassembler");
}

void loop() {
  Serial.print("counter = ");
  Serial.println(counter);
  counter++;
  delay(1000);
}
