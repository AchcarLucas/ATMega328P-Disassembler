void separator()
{
    std::cout << "-----------------------------------------------------------------------------------" << std::endl;
}

void print_test_info(bool b_test) {
    #if defined(_WIN32) || defined(_WIN64)
        std::cout << (b_test ? "PASSED in the test" : "FAILED in the test") << std::endl;
    #else
        std::cout << (b_test ? "\x1B[32mPASSED in the test\033[0m" : "\x1B[31mFAILED in the test\033[0m") << std::endl;
    #endif
}

/*
* Mostra o resultado de um teste e devolve quantas falhas ele soma: 0 ou 1
*/
int test_if(bool b_test, const std::string &group, const std::string &description) {
    std::cout << "Test |" << std::setw(12) << std::setfill(' ') << group << " | " << description << " - ";
    print_test_info(b_test);
    return b_test ? 0 : 1;
}

/*
* Compara a primeira word do opcode com a máscara: letras aceitam 0 ou 1
*/
bool matches_mask(const std::string &mask, unsigned int opcode) {
    for(int b = 0; b < 16; ++b) {
        char expected = (opcode >> (15 - b)) & 1 ? '1' : '0';
        if((mask[b] == '0' || mask[b] == '1') && mask[b] != expected)
            return false;
    }
    return true;
}

int fixed_bits(const std::string &mask) {
    return std::count(mask.begin(), mask.begin() + 16, '0') + std::count(mask.begin(), mask.begin() + 16, '1');
}

bool check(const s_instructions &s, unsigned int opcode) {
    return s.mask.length() == 32 ? s.c_32((unsigned long) opcode << 16) : s.c_16(opcode);
}

/*
* Para os 65536 valores possíveis da primeira word:
*   - o Check_* de cada instrução precisa concordar com a máscara dela
*   - a instrução escolhida não pode ser mais genérica que outra que também casa
*/
int test_masks(packet_instructions *p_inst) {
    s_instructions *p = p_inst->s;
    int failed = 0;

    for(short int i = 0; i < p_inst->len; ++i) {
        if(p[i].func_name == "None")
            continue;

        bool same = true, chosen = true;
        for(unsigned int opcode = 0; opcode < 0x10000; ++opcode) {
            bool match = matches_mask(p[i].mask, opcode);
            same = same && check(p[i], opcode) == match;
            if(match) {
                s_instructions *found = find_instruction(p_inst, opcode, (unsigned long) opcode << 16, true);
                chosen = chosen && fixed_bits(found->mask) >= fixed_bits(p[i].mask);
            }
        }
        failed += test_if(same && chosen, "mask", p[i].func_name + " (" + p[i].mask + ")");
    }
    return failed;
}

struct decode_case {
    unsigned int address; // em bytes
    unsigned short first, second;
    const char *expected;
};

/*
* Opcodes montados a partir do AVR Instruction Set Manual
*/
int test_decode(packet_instructions *p_inst) {
    static const decode_case cases[] = {
        // Eram confundidas com CLR, LDD e BCLR / BSET
        { 0x000, 0x9508, 0, "RET" },
        { 0x000, 0x9518, 0, "RETI" },
        { 0x000, 0x954A, 0, "DEC r20" },
        { 0x000, 0x9590, 0, "COM r25" },
        { 0x000, 0x90FF, 0, "POP r15" },
        { 0x000, 0x9124, 0, "LPM r18, Z" },
        { 0x000, 0x94F8, 0, "CLI" },
        { 0x000, 0x9478, 0, "SEI" },
        // Constante de 6 bits
        { 0x000, 0x9601, 0, "ADIW r24, 0x1" },
        { 0x000, 0x96FF, 0, "ADIW r30, 0x3f" },
        { 0x000, 0x9720, 0, "SBIW r28, 0x0" },
        { 0x000, 0x9750, 0, "SBIW r26, 0x10" },
        // Endereço de entrada e saída
        { 0x000, 0xB72F, 0, "IN r18, 0x3f" },
        { 0x000, 0xBE1F, 0, "OUT 0x3f, r1" },
        { 0x000, 0xBD24, 0, "OUT 0x24, r18" },
        { 0x000, 0x9BA8, 0, "SBIS 0x15, 0" },
        // Deslocamento, inclusive na faixa que era tomada por LDS / STS de 16 bits
        { 0x000, 0x8189, 0, "LDD r24, Y+1" },
        { 0x000, 0xAC07, 0, "LDD r0, Z+63" },
        { 0x000, 0xA218, 0, "STD Y+32, r1" },
        { 0x000, 0x8FF0, 0, "STD Z+24, r31" },
        { 0x000, 0x8040, 0, "LD r4, Z" },
        { 0x000, 0x921D, 0, "ST X+, r1" },
        // Desvios relativos, para frente, para trás e dando a volta na flash
        { 0x0D2, 0xF7E1, 0, "BRNE 0xcc" },
        { 0x0F4, 0xF0C9, 0, "BREQ 0x128" },
        { 0x0FE, 0xF4A8, 0, "BRCC 0x12a" },
        { 0x1F2, 0xF3A8, 0, "BRCS 0x1de" },
        { 0x000, 0xF40C, 0, "BRGE 0x4" },
        { 0x148, 0xCFDF, 0, "RJMP 0x108" },
        { 0x000, 0xCFFE, 0, "RJMP 0x7ffe" },
        { 0x000, 0xDFFF, 0, "RCALL 0x0" },
        // Instruções de 32 bits
        { 0x000, 0x940C, 0x005C, "JMP 0xb8" },
        { 0x000, 0x940D, 0x0000, "JMP 0x20000" },
        { 0x000, 0x940E, 0x015D, "CALL 0x2ba" },
        { 0x000, 0x95FF, 0xFFFF, "CALL 0x7ffffe" },
        { 0x000, 0x9120, 0x0080, "LDS r18, 0x80" },
        { 0x000, 0x9320, 0x0100, "STS 0x100, r18" },
        // Demais
        { 0x000, 0x0404, 0, "CPC r0, r4" },
        { 0x000, 0x07B2, 0, "CPC r27, r18" },
        { 0x000, 0x0202, 0, "MULS r16, r18" },
        { 0x000, 0x0303, 0, "MULSU r16, r19" },
        { 0x000, 0x01BC, 0, "MOVW r22, r24" },
        { 0x000, 0xFC07, 0, "SBRC r0, 7" },
        { 0x000, 0x95E8, 0, "SPM" },
        { 0x000, 0x95F8, 0, "SPM Z+" },
        // Opcodes que não existem
        { 0x000, 0xFC08, 0, ".WORD 0xfc08" },
        { 0x000, 0x0001, 0, ".WORD 0x0001" }
    };

    int failed = 0;
    for(size_t c = 0; c < sizeof(cases) / sizeof(cases[0]); ++c) {
        inst *i = decode_instruction(p_inst, cases[c].address / WORD, cases[c].first,
                                     (unsigned long) cases[c].first << 16 | cases[c].second, true);
        std::string text = i->mnemonic_assembly;
        delete i;
        failed += test_if(text == cases[c].expected, "decode",
                          text == cases[c].expected ? text : text + " (esperado: " + cases[c].expected + ")");
    }

    // JMP na última word do arquivo: falta a segunda parte
    inst *i = decode_instruction(p_inst, 0, 0x940C, 0x940C0000, false);
    failed += test_if(i->mnemonic_assembly == ".WORD 0x940c" && i->pc == 1, "decode", "JMP cortado no fim");
    delete i;
    return failed;
}

hex_segment make_segment(PC address, const unsigned short *words, size_t count) {
    hex_segment segment;
    segment.address = address;
    segment.words.assign(words, words + count);
    return segment;
}

/*
* Início das instruções e partições encontradas, como "0 3 | A:0-0 D:1-2 A:3-3"
*/
std::string describe_map(const partition_map &map) {
    static const char letters[] = { 'V', 'A', 'B', 'D' };
    std::stringstream stream;
    stream << std::hex;
    for(PC pc = 0; pc < FLASH_WORDS; ++pc)
        if(map.length[pc] != 0)
            stream << pc << " ";
    stream << "|";
    for(size_t p = 0; p < map.partitions.size(); ++p)
        stream << " " << letters[map.partitions[p].type] << ":" << map.partitions[p].first << "-" << map.partitions[p].last;
    return stream.str();
}

int test_map(packet_instructions *p_inst, const std::string &name, const std::vector<hex_segment> &segments,
             const std::string &expected, size_t outside = 0, size_t indirect = 0) {
    partition_map map = build_partitions(p_inst, segments);
    std::string found = describe_map(map);
    bool ok = found == expected && map.outside.size() == outside && map.indirect.size() == indirect;
    return test_if(ok, "partition", ok ? name : name + ": " + found + " (esperado: " + expected + ")");
}

#define SEGMENT(address, words) make_segment(address, words, sizeof(words) / sizeof(words[0]))

/*
* Programas mínimos, com endereços em words
*/
int test_partitions(packet_instructions *p_inst) {
    int failed = 0;

    const unsigned short data[] = { 0xC002, 0xFFFF, 0x1234, 0x9508 };           // RJMP, dados, RET
    failed += test_map(p_inst, "dados entre funções", { SEGMENT(0, data) }, "0 3 | A:0-0 D:1-2 A:3-3");

    const unsigned short skip[] = { 0xFC00, 0x940C, 0x0005, 0x9508, 0xFFFF, 0x9508 }; // SBRC, JMP, RET, dado, RET
    failed += test_map(p_inst, "pulo sobre instrução de 32 bits", { SEGMENT(0, skip) }, "0 1 3 5 | A:0-3 D:4-4 A:5-5");

    const unsigned short loop[] = { 0xCFFF, 0x0000 };                           // RJMP para si mesmo
    failed += test_map(p_inst, "laço infinito", { SEGMENT(0, loop) }, "0 | A:0-0 D:1-1");

    const unsigned short call[] = { 0xD001, 0xCFFF, 0x9508 };                   // RCALL, RJMP, RET
    failed += test_map(p_inst, "chamada e retorno", { SEGMENT(0, call) }, "0 1 2 | A:0-2");

    const unsigned short outside[] = { 0x940C, 0x1000 };                        // JMP para fora do arquivo
    failed += test_map(p_inst, "destino fora do arquivo", { SEGMENT(0, outside) }, "0 | A:0-1", 1);

    const unsigned short last[] = { 0x0000 };                                   // NOP na última word da flash
    failed += test_map(p_inst, "fim da flash", { SEGMENT(0x3FFF, last) }, "3fff | A:3fff-3fff", 1);

    const unsigned short indirect[] = { 0x9509, 0x9409, 0x9508 };               // ICALL, IJMP, RET
    failed += test_map(p_inst, "saltos indiretos", { SEGMENT(0, indirect) }, "0 1 | A:0-1 D:2-2", 0, 2);

    const unsigned short ret[] = { 0x9508 };
    failed += test_map(p_inst, "bootloader", { SEGMENT(0, ret), SEGMENT(0x3F00, ret), SEGMENT(0x3FFF, ret) },
                       "0 3f00 | A:0-0 B:3f00-3f00 D:3fff-3fff");

    std::vector<unsigned short> table;                                          // 26 vetores, RETI
    std::string starts;
    for(int v = 0; v < VECTOR_COUNT; ++v) {
        table.push_back(0x940C);
        table.push_back(VECTOR_COUNT * VECTOR_WORDS);
        starts += hex_format(v * VECTOR_WORDS, false) + " ";
    }
    table.push_back(0x9518);
    failed += test_map(p_inst, "tabela de vetores", { make_segment(0, table.data(), table.size()) },
                       starts + "34 | V:0-33 A:34-34");

    return failed;
}

int test_instructions(packet_instructions *p_inst) {
    std::cout << "Testing ..." << std::endl;

    int failed = test_masks(p_inst);
    separator();
    failed += test_decode(p_inst);
    separator();
    failed += test_partitions(p_inst);
    separator();

    std::cout << "result test: " << std::dec << failed << " failed" << std::endl;
    return failed;
}
