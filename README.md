# ATMega328P-Disassembler

Um disassembler simples para o conjunto de instruções AVR do ATMega328P, escrito em C++.

<div align="center">
  <img src="./preview/image_1.png" width="20%" />
  <img src="./preview/image_2.png" width="45%" />
</div>

## O que ele faz

- Lê arquivos Intel HEX (`.hex`) gerados para o ATMega328P
- Mapeia as partições da memória: vetores, aplicação, bootloader e dados
- Identifica opcodes de 16 e 32 bits
- Traduz cada instrução para assembly AVR legível
- Inclui um conjunto de testes internos para validar as máscaras, a decodificação e o mapa de partições

## Por que este projeto

Este projeto é útil para:
- Aprender a estrutura de opcodes AVR
- Validar decodificação de instruções do ATMega328P
- Estudar o funcionamento de um desassemblador simples em C++

## Estrutura do repositório

- `src/`
  - `main.cpp` — linha de comando e fluxo principal de leitura, teste e desassemblagem
  - `readhex.cpp` — parser de arquivo Intel HEX
- `headers/`
  - `instructions.h` — implementa a decodificação `E_*` e a busca de instruções
  - `init.h` — cadastro de máscaras, verificadores e handlers de instrução
  - `opcode.h` — definições de máscaras e macros de opcode AVR
  - `partition.h` — mapa de partições e do início de cada instrução
  - `test.h` — testes unitários para instruções e partições
- `test_file/` — exemplos de HEX gerados a partir de sketches Arduino (`empty`, `blink`, `arithmetic`, `button`, `interrupts`, `progmem_table`, `struct_stack`, `serial` e `all_instructions`)
- `docs/` — documentos de referência usados durante o desenvolvimento
- `ATMega328P-Disassembler.cbp` — projeto Code::Blocks opcional

## Como compilar

A forma mais direta é com `g++`:

```bash
g++ -I headers src/main.cpp src/readhex.cpp -o disassembler
```

> Observação: o projeto também inclui um arquivo de configuração do Code::Blocks se preferir usar essa IDE.

## Como executar

Basta informar o arquivo HEX:

```bash
./disassembler test_file/blink/build/blink.hex
```

Outras opções:

```bash
./disassembler --partitions arquivo.hex   # mostra só o mapa de partições
./disassembler --linear arquivo.hex       # ignora o mapa e decodifica em sequência
./disassembler --dump arquivo.hex         # mostra também as words lidas
./disassembler --test                     # executa os testes internos
```

## Recursos implementados

- Suporte a instruções AVR `16-bit` e `32-bit`
- Handler `E_*` para cada instrução do ATMega328P
- Saída textual no formato de assembly, com o endereço de destino dos desvios
- Testes automáticos (`--test`) que mostram `PASSED` para cada item verificado

## Notas técnicas

- O parse de HEX é feito em `headers/readhex.h` / `src/readhex.cpp`, registro a registro, com verificação de checksum e endereço
- O arquivo HEX não informa o que é código ou dado: `headers/partition.h` segue o fluxo do programa a partir dos vetores e do bootloader para achar o início de cada instrução. Código chamado só por ponteiro (`ICALL` / `IJMP`) pode aparecer como não alcançado
- A decodificação usa `std::bitset` para manipular bits do opcode
- Os handlers produzem a string de assembly em `inst::mnemonic_assembly`
- A lógica de busca de instruções está em `headers/instructions.h`

## Licença

Licenciado sob a GNU GPL v3.

## Referências

- ATMega328P Datasheet
- AVR Instruction Set Manual
- Intel HEX format

