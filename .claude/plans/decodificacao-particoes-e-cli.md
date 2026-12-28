# Plano: corrigir a decodificação, ler as partições do HEX e criar a linha de comando

## Context

O projeto lê um `.hex` do ATmega328P e imprime assembly AVR. O README e os testes internos (`0 failed`) indicam que está pronto, mas a saída diverge de `test_file/blink/build/blink.asm`, gerado pelo `avr-objdump`:

| Medida no `blink.hex` | Resultado |
|---|---|
| Instruções comparadas | 372 |
| Mnemônico correto | 306 |
| Totalmente corretas (desvios relativos sem sinal contam como erro) | 256 |

Os testes não percebem isso porque cada máscara só é testada contra ela mesma. Além disso, o código decodifica tudo em sequência a partir do zero: não conhece as partições da memória nem sabe onde cada instrução começa, e por isso transforma tabelas de dados em instruções falsas (`0x68–0xb7` no `blink.hex`).

O objetivo é mapear as partições antes de desassemblar, ter saída igual à referência em todos os HEX de exemplo, testes que falhem quando houver erro e o arquivo de entrada passado por argumento.

**Decisões do usuário**
- Escopo: decodificação + leitor HEX + CLI, mantendo a arquitetura atual.
- Ler as partições do HEX e descobrir o início de cada instrução **antes** de desassemblar.
- Usar os PDFs de `docs/` como referência das instruções.
- Toda ferramenta de teste em Python fica no `.claude/` do projeto (`.claude/tests/`), nunca em outra pasta do repositório. Na execução, salvar essa preferência na memória.
- Criar mais exemplos em `test_file/`, além de `empty` e `blink`.
- README: manter o padrão existente e avisar antes de adicionar algo novo.
- Saída: mnemônicos do manual em maiúsculas, com destino absoluto (`BRNE 0xcc`, `POP r15`, `RJMP 0x108`).
- `search_instruction` pode ser alterado; a restrição do `prompt.txt` não vale mais. O usuário já apagou esse arquivo: não restaurá-lo.

## Como funciona hoje

`main.cpp` → `readHexFile` → vetor de words → `search_instruction` percorre a tabela de `init.h` e usa a **primeira** entrada cujo `Check_*` casa → o handler `E_*` monta o texto. Por isso, a ordem da tabela e a precisão das máscaras definem o resultado.

**Fluxo novo:** HEX → segmentos com endereço → mapa de partições e inícios de instrução → desassemblagem guiada pelo mapa.

## Referências em `docs/`
Os PDFs são a fonte de verdade para opcodes, operandos e memória; o `avr-objdump` é a conferência automática. Se divergirem, vale o PDF, e a divergência fica registrada no teste. Ambos têm texto extraível com `pdftotext -layout` (páginas abaixo = páginas do PDF).

**Manual** = `atmel-0856-avr-instruction-set-manual.pdf` · **Datasheet** = `Atmel-7810-Automotive-Microcontrollers-ATmega328P_Datasheet.pdf`

| Assunto | Onde | Usado em |
|---|---|---|
| Modos de endereçamento | Manual, p. 14–20 | Operandos |
| Desvios condicionais e complementares | Manual, p. 21 e 40–60 | `BRBC`/`BRBS` e nomes |
| Opcode de cada instrução | Manual, p. 30–188 | Máscaras e handlers |
| `ADIW` / `SBIW` | Manual, p. 33 / 154 | `K` de 6 bits |
| `CALL` / `JMP` | Manual, p. 63 / 103 | `k` de 22 bits |
| `RCALL` / `RJMP` | Manual, p. 137 / 142 | Destino relativo |
| `IN` / `OUT` | Manual, p. 100 / 134 | `A` de 6 bits |
| `LDD` / `STD` | Manual, p. 109–114 / 175–178 | `q` de 6 bits |
| Instruções existentes no ATmega328P | Datasheet, p. 281–284 | Conteúdo da tabela |
| Flash de 16K words, PC de 14 bits | Datasheet, p. 17 | Limites |
| Vetores (Tabela 11-1) | Datasheet, p. 49–50 | Mapa de partições |
| Tamanhos de boot (Tabela 26-7) | Datasheet, p. 239 | Mapa de partições |

**Já cruzado:** das 129 máscaras de `opcode.h`, só a de `CLR` não corresponde a nenhum opcode do manual (p. 71: `0010 01dd dddd dddd`). As trocas entre `BRBS` e `BRCC` foram confirmadas nas p. 41 e 42. Os endereços do datasheet estão em **words**: `0x3F00` equivale ao byte `0x7E00`.

Cada handler alterado recebe um comentário com a página, como já é feito em `E_CPC`; as páginas erradas são corrigidas (`MULS` é p. 126, não 112; `MULSU` é p. 127, não 113).

## Etapas

### 1. Testes primeiro
- **`.claude/tests/compare_reference.py`** (novo, só Python padrão): executa o binário, normaliza as duas saídas (ANSI, caixa, base numérica, `.+N` → destino absoluto) e compara endereço, mnemônico e operandos.
  - Usa `--linear`, pois o objdump também decodifica em sequência, e os `.asm` versionados. Se receber `--objdump <caminho>`, usa `avr-objdump -m avr5 -D -z` em todos os HEX de `test_file/`, descobertos automaticamente.
  - Mostra a cobertura: quais mnemônicos do datasheet aparecem nos exemplos.
  - Modo `--all-opcodes`: gera em pasta temporária HEX com as 65.536 words, cada uma seguida de `0000`, dividido em partes que caibam na flash, e compara com o objdump. Diferenças aceitas ficam numa lista explícita e comentada.
- **`.claude/tests/check_masks_against_manual.py`** (novo): extrai os opcodes do manual com `pdftotext` e verifica, por instrução, se a máscara de `opcode.h` corresponde. Comparar pelo nome também detecta trocas como a de `BRBS`/`BRCC`. Sem `pdftotext`, avisa que foi pulado.
- **`headers/test.h`**: trocar o teste aleatório por verificações determinísticas:
  - para as 65.536 words, `Check_*` deve concordar com a máscara textual da entrada (também para a primeira word das instruções de 32 bits);
  - a entrada vencedora na busca nunca pode ser mais genérica que outra que também casa;
  - mapa de partições com programas mínimos: dado entre funções, instrução de 32 bits pulada por `SBRC`, laço e destino fora do segmento;
  - tabela de casos fixos `{endereço, opcode, texto esperado}`, montada a partir do manual, com ao menos um caso por defeito abaixo.

### 2. Novos exemplos (`test_file/`)
Hoje `empty` e `blink` cobrem 55 dos 111 mnemônicos do datasheet. Dos 56 ausentes, 13 são apelidos (`CLR`, `LSL`, `TST`, `BRLO`...) e 43 são formas canônicas sem nenhum teste.

| Exemplo | O que exercita |
|---|---|
| `arithmetic` | `MUL`, `NEG`, `ASR`, `LSR`, `ROR`, `SWAP`, comparações com sinal (`BRGE`, `BRLT`) |
| `button` | Acesso direto a portas: `SBI`, `CBI`, `SBIC`, `SBIS`, `BST`, `BLD` |
| `interrupts` | `ISR` de INT0 e Timer1, `SLEEP`, `WDR`; vetores com destinos próprios |
| `progmem_table` | Textos e tabela de ponteiros de função em `PROGMEM`: dados na flash, `LPM`, `ICALL` |
| `struct_stack` | Variáveis locais e estruturas: `LDD`/`STD` com vários deslocamentos |
| `serial` | `Serial.println`: programa maior, com métodos virtuais e dados iniciais de `.data` |
| `all_instructions` | Assembly embutido com todas as formas canônicas do datasheet, os 16 desvios condicionais para frente e para trás e operandos nos limites |

- Mesma estrutura dos atuais: `<nome>/<nome>.ino` e `<nome>/build/` com `.hex`, `.asm` e as versões `with_bootloader`.
- O compilador escolhe as instruções dos seis primeiros, então a coluna indica a intenção; `all_instructions` é o que garante a cobertura. Ele é feito para desassemblar, **não para gravar na placa** (contém `SPM` e `BREAK`), e terá esse aviso no topo.
- **`.claude/tests/build_examples.py`** (novo): compila com o `avr-gcc` 7.3.0 e o core Arduino AVR 1.8.7 já instalados, usando as opções do `platform.txt` para o Uno, e junta o `optiboot_atmega328.hex`. Só gera os exemplos novos; os arquivos de `empty` e `blink` não são alterados.
- Os `.asm` vêm do `avr-objdump`, nunca do nosso programa, para continuarem sendo referência independente.

### 3. Máscaras e tabela (`headers/opcode.h`, `headers/init.h`)
`opcode.h` não é UTF-8 válido: converter antes de editar, conferindo que só os comentários mudam.

| Defeito | Correção |
|---|---|
| `LD_Y_IV`/`LD_Z_IV` não verificam o bit 12 e capturam `POP`, `LPM`, `OUT` | Exigir bit 12 = 0, como já faz `STD_Y_IV` |
| `CLR` casa `1001 01xx…` e captura `RET`, `RETI`, `DEC`, `COM`, `ADIW`, `SBIW` | Remover: `CLR Rd` é alias de `EOR Rd,Rd` |
| `BRBS` e `BRCC` com máscaras trocadas | `BRBS` = `1111 00…sss`; `BRCC` = `1111 01…000` |
| `BRNE` e outros desvios condicionais ausentes | `E_BRBS`/`E_BRBC` escolhem o nome numa tabela de 8 posições pelo bit `s`; removem-se as entradas `BRCC`, `BRCS` e `BREQ` |
| `BCLR`/`BSET` vêm antes de `CLI`, `SEI` etc. | Mover para depois das formas específicas |
| `ADIW` tem máscara, mas não tem `Check`, handler nem registro | Implementar junto com `SBIW` |
| `LDS_16`/`STS_16` não existem no ATmega328P e conflitam com `LDD`/`STD` | Remover |
| `SBRC` não verifica o bit 3 | Exigir bit 3 = 0 |
| `LSL`, `ROL`, `TST`, `SBR`, `SER` e `SPM` duplicado nunca são alcançados | Remover; a saída usa a forma canônica, como o objdump |

`DES`, `EICALL`, `EIJMP`, `ELPM`, `LAC`, `LAS`, `LAT` e `XCH` estão no manual geral, mas não na lista do datasheet. Continuam sendo decodificadas, agrupadas em `init.h` com um comentário de que não existem no ATmega328P.

As entradas genéricas `None`, no fim da tabela, continuam sendo o fallback para `.WORD`.

### 4. Handlers e busca (`headers/instructions.h`)
- **Nome exibido:** preencher o campo `mnemonic`, que já existe e hoje vale sempre `"None"` (`LD_X_I` → `LD`, `LD_Y_IV` → `LDD`, `STD_Y_I` → `ST`, `LDS_32` → `LDS`). `func_name` continua como identificador interno.
- **Destino relativo:** adicionar o endereço atual a `inst`, preenchido por `search_instruction`. Um helper faz a extensão de sinal e calcula `(endereço + 1 + k) * WORD` para `RJMP`, `RCALL` e `BRxx`, limitado à flash de 32 KB.
- **Helpers de operandos**, para corrigir cada extração em um só lugar:
  - `A` de `IN`/`OUT`: bits 10:9 e 3:0;
  - `q` de `LDD`/`STD`: bits 13, 11:10 e 2:0;
  - `K` de `ADIW`/`SBIW`: bits 7:6 e 3:0;
  - `k` de 22 bits, comum a `JMP` e `CALL` (o `JMP` ignora o bit 16 e o `CALL` inverte as words).
- **`E_CPC`:** remover o `+ 16` de `Rd`.
- **Formato:** constantes e endereços de I/O em hexadecimal com `hex_format`; `.WORD` com 4 dígitos; `SPM Z+` na segunda forma.
- **`search_instruction`:** corrigir `str::cout` (quebra o build no Windows) e não testar 32 bits quando não houver a segunda word.

### 5. Leitor Intel HEX (`headers/readhex.h`, `src/readhex.cpp`)
Hoje ele pula quantidades fixas de caracteres e depende de sobras no fim, descartadas com `size() - 3` no `main`.
- Ler linha a linha, aceitando LF e CRLF, e validar `:`, tamanho e checksum.
- Tratar os tipos 00, 01, 02 e 04; ignorar 03 e 05; rejeitar os demais.
- Retornar segmentos `{endereço, words}`, unindo registros contíguos. Isso preserva o bootloader em `0x7e00` sem preencher o intervalo vazio.
- Dar erro com o número da linha para arquivo inválido, sem registro de fim ou fora dos 32 KB.
- `FileException::what()` passa a sobrescrever `std::exception`, com captura por referência constante.

### 6. Mapa de partições (`headers/partition.h`, novo)
O Intel HEX informa endereços e bytes, mas não o que é código ou dado. O mapa é deduzido em uma passada anterior à impressão:

1. **Pontos de entrada:** os 26 vetores (Datasheet, Tabela 11-1; bytes `0x00` a `0x64`, um a cada 4) e o início de um segmento na área de boot (Tabela 26-7; bytes `0x7000`, `0x7800`, `0x7c00` ou `0x7e00`). O tamanho do boot depende dos fuses, que não estão no HEX, então é deduzido pelo segmento.
2. **Seguir o fluxo** a partir deles, marcando o início e o tamanho (2 ou 4 bytes) de cada instrução:
   - `JMP`/`RJMP`: segue só o destino;
   - `CALL`/`RCALL`/`BRxx`: segue o destino e a próxima instrução;
   - `CPSE`, `SBRC`, `SBRS`, `SBIC`, `SBIS`: segue a próxima e a posterior, respeitando o tamanho da instrução pulada;
   - `RET`, `RETI`, `IJMP`, `EIJMP`: encerra o caminho.
3. **Classificar** cada intervalo: `VETORES`, `APLICAÇÃO`, `BOOTLOADER` ou `DADOS / NÃO ALCANÇADO`.
4. **Imprimir** o resumo das partições e depois cada uma com seu título. O código usa os inícios do mapa; o que não foi alcançado sai como `.WORD`.

Para isso, separar de `search_instruction` uma função `find_instruction`, que só localiza a entrada da tabela, sem imprimir. Os handlers de salto guardam o destino em `inst`, e o mapa o reutiliza.

**Protótipo já testado nos quatro HEX atuais, sem destinos inválidos:**

| Arquivo | Segmentos | Não alcançado |
|---|---|---|
| `blink.hex` | `0x0–0x39b` | `0x68–0xb7` (tabelas) |
| `blink.with_bootloader.hex` | + `0x7e00–0x7ff3`, `0x7ffe–0x7fff` | `0x68–0xb7`, `0x7ffe–0x7fff` |
| `empty.hex` | `0x0–0x1bb` | nenhum |
| `empty.with_bootloader.hex` | + `0x7e00–0x7ff3`, `0x7ffe–0x7fff` | `0x7ffe–0x7fff` |

Nos exemplos novos, `progmem_table` deve mostrar os textos como não alcançados e testar o limite abaixo; `interrupts` deve mostrar as ISRs como código.

**Limite:** código chamado só por ponteiro (`ICALL`/`IJMP`) pode não ser alcançado. Por isso o rótulo não afirma que é dado, o programa avisa quando há saltos indiretos e `--linear` decodifica tudo em sequência.

### 7. Linha de comando (`src/main.cpp`)
```
disassembler <arquivo.hex>            mapeia as partições e desassembla
disassembler --partitions <arquivo>   mostra só o mapa de partições
disassembler --linear <arquivo.hex>   ignora o mapa e decodifica em sequência
disassembler --dump <arquivo.hex>     mostra também as words lidas
disassembler --test                   executa os testes internos
```
- Sem argumentos: mostra o uso e retorna 2. Erros vão para stderr com código 1, e `--test` retorna 1 se houver falha.
- Percorrer as partições usando o endereço real e liberar também `p_inst->s`.

### 8. README
Manter o padrão existente: mesmas seções, ordem, títulos, tom e listas curtas. Nenhuma seção nova.

**Correções no texto atual**
- "Como compilar": sem mudança; o comando continua válido.
- "Como executar": trocar a instrução de editar `src/main.cpp` pelo arquivo como argumento.
- "Recursos implementados" e "O que ele faz": ajustar as frases sobre handlers e testes ao comportamento real.
- "Notas técnicas": atualizar a descrição do leitor HEX.

**Itens novos, dentro das seções existentes (aviso ao usuário)**
- "O que ele faz": uma linha sobre o mapa de partições.
- "Estrutura do repositório": uma linha para `partition.h`; a linha de `test_file/` passa a citar os novos exemplos.
- "Como executar": as opções `--partitions`, `--linear`, `--dump` e `--test`.
- "Notas técnicas": uma linha sobre como o início das instruções é encontrado.

Se surgir a necessidade de qualquer outro acréscimo, perguntar ao usuário **antes** de escrever. Os scripts de `.claude/tests/` não entram no README. Os previews mostram a saída antiga; novas capturas ficam a cargo do usuário.

## Fora do escopo
- Unificar os handlers `E_*` repetidos, separar headers em `.cpp` e adicionar CMake.
- Remover do Git o binário `disassembler`. Ele está versionado e o `.gitignore` tem `.disassembler`, provavelmente um erro de digitação. Vou compilar em `bin/`, já ignorado, para não alterá-lo.
- Fazer commits, salvo pedido.

## Verificação
```bash
python3 .claude/tests/build_examples.py   # só para regenerar os exemplos novos
mkdir -p bin
g++ -std=c++11 -Wall -Wextra -I headers src/main.cpp src/readhex.cpp -o bin/disassembler
./bin/disassembler --test
python3 .claude/tests/check_masks_against_manual.py
python3 .claude/tests/compare_reference.py ./bin/disassembler
OBJ=~/.arduino15/packages/arduino/tools/avr-gcc/7.3.0-atmel3.6.1-arduino7/bin/avr-objdump
python3 .claude/tests/compare_reference.py ./bin/disassembler --objdump "$OBJ"
python3 .claude/tests/compare_reference.py ./bin/disassembler --objdump "$OBJ" --all-opcodes
```
1. Rodar os testes novos logo após as etapas 1 e 2 e confirmar que **falham** com a decodificação atual.
2. No final, exigir zero divergências em todos os HEX, 100% das formas canônicas do datasheet cobertas e somente as exceções listadas no teste de todos os opcodes.
3. Rodar `--partitions` em todos os HEX; os quatro atuais devem bater com a tabela da etapa 6. No modo padrão, as instruções alcançadas devem ser idênticas às do modo `--linear`.
4. Compilar com `-fsanitize=address,undefined` e repetir os testes.
5. Testar entradas inválidas: arquivo inexistente, checksum errado, linha truncada, sem registro de fim e instrução de 32 bits cortada no fim.
