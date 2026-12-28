/*
* Mapa de partições
*
* O arquivo HEX só traz endereços e bytes: nada nele diz o que é código, o que
* é dado e onde começa cada instrução. O mapa descobre isso antes de
* desassemblar, seguindo o fluxo do programa a partir dos vetores e do
* bootloader. O que o fluxo não alcança pode ser dado ou código chamado só por
* ponteiro (ICALL / IJMP).
*/

// 26 vetores de 2 words, a partir do endereço 0 (Datasheet, páginas 49 e 50)
#define VECTOR_COUNT 26
#define VECTOR_WORDS 2

// Início da seção de boot para cada valor de BOOTSZ, em words (Datasheet, página 239)
static const PC BOOT_STARTS[4] = { 0x3800, 0x3C00, 0x3E00, 0x3F00 };

enum partition_type {
    PARTITION_VECTORS,
    PARTITION_APPLICATION,
    PARTITION_BOOTLOADER,
    PARTITION_UNREACHED
};

struct partition {
    partition_type type;
    PC first; // primeira word
    PC last;  // última word, inclusive
};

struct flash_image {
    std::vector<unsigned short> words;
    std::vector<bool> present;
};

struct partition_map {
    // Para cada word: tamanho da instrução que começa nela ou 0
    std::vector<unsigned char> length;
    std::vector<partition> partitions;
    // Endereços das instruções que dão origem a cada aviso
    std::vector<PC> indirect; // ICALL e IJMP, com destino desconhecido
    std::vector<PC> outside;  // continuam em um endereço que não está no arquivo
    std::vector<PC> unknown;  // o fluxo chegou a um opcode inválido
    std::vector<PC> overlap;  // começam no meio de outra instrução
};

std::string partition_name(partition_type type) {
    switch(type) {
        case PARTITION_VECTORS: return "VETORES";
        case PARTITION_APPLICATION: return "APLICAÇÃO";
        case PARTITION_BOOTLOADER: return "BOOTLOADER";
        default: return "DADOS / NÃO ALCANÇADO";
    }
}

flash_image build_flash(const std::vector<hex_segment> &segments) {
    flash_image flash;
    flash.words.assign(FLASH_WORDS, 0xFFFF);
    flash.present.assign(FLASH_WORDS, false);

    for(size_t s = 0; s < segments.size(); ++s) {
        for(size_t w = 0; w < segments[s].words.size(); ++w) {
            flash.words[segments[s].address + w] = segments[s].words[w];
            flash.present[segments[s].address + w] = true;
        }
    }
    return flash;
}

bool has_next_word(const flash_image &flash, PC pc) {
    return pc + 1 < FLASH_WORDS && flash.present[pc + 1];
}

std::bitset<32> long_opcode(const flash_image &flash, PC pc) {
    return (unsigned long) flash.words[pc] << 16 | (has_next_word(flash, pc) ? flash.words[pc + 1] : 0);
}

inst *decode_at(packet_instructions *p_inst, const flash_image &flash, PC pc) {
    return decode_instruction(p_inst, pc, flash.words[pc], long_opcode(flash, pc), has_next_word(flash, pc));
}

s_instructions *find_at(packet_instructions *p_inst, const flash_image &flash, PC pc) {
    return find_instruction(p_inst, flash.words[pc], long_opcode(flash, pc), has_next_word(flash, pc));
}

bool is_one_of(const std::string &name, const char *const *names, int count) {
    for(int n = 0; n < count; ++n)
        if(name == names[n])
            return true;
    return false;
}

/*
* Segue o fluxo a partir dos endereços em pending, marcando cada instrução
*/
void trace_flow(packet_instructions *p_inst, const flash_image &flash, std::vector<PC> pending, partition_map &map) {
    static const char *const skips[] = { "CPSE", "SBRC", "SBRS", "SBIC", "SBIS" };
    static const char *const ends[] = { "JMP", "RJMP", "RET", "RETI", "IJMP", "EIJMP" };
    static const char *const indirects[] = { "ICALL", "EICALL", "IJMP", "EIJMP" };

    while(!pending.empty()) {
        PC pc = pending.back();
        pending.pop_back();

        if(map.length[pc] != 0)
            continue;

        std::string name = find_at(p_inst, flash, pc)->func_name;
        if(name == "None") {
            map.unknown.push_back(pc);
            continue;
        }

        inst *i = decode_at(p_inst, flash, pc);
        PC size = i->pc;
        bool has_target = i->has_target;
        unsigned int target = i->target;
        delete i;

        if((pc > 0 && map.length[pc - 1] == 2) || (size == 2 && map.length[pc + 1] != 0)) {
            map.overlap.push_back(pc);
            continue;
        }
        map.length[pc] = size;

        if(is_one_of(name, indirects, 4))
            map.indirect.push_back(pc);

        std::vector<unsigned int> next;
        if(has_target)
            next.push_back(target);
        if(!is_one_of(name, ends, 6)) {
            unsigned int following = pc + size;
            next.push_back(following);
            // Um pulo salta a instrução seguinte inteira, seja de 16 ou 32 bits
            if(is_one_of(name, skips, 5) && following < FLASH_WORDS && flash.present[following])
                next.push_back(following + find_at(p_inst, flash, following)->mask.length() / 16);
        }

        for(size_t n = 0; n < next.size(); ++n) {
            if(next[n] < FLASH_WORDS && flash.present[next[n]])
                pending.push_back(next[n]);
            else
                map.outside.push_back(pc);
        }
    }
}

/*
* Posições da tabela de vetores em base que contêm um salto, fora o reset.
* Vazio se não houver tabela: um programa sem interrupções pode não ter uma, e
* aí o código normal ocupa esses endereços. Só é tabela se o reset salta para
* depois dela.
*/
std::vector<PC> find_vectors(packet_instructions *p_inst, const flash_image &flash, PC base) {
    static const char *const jumps[] = { "JMP", "RJMP", "RETI" };
    std::vector<PC> vectors;

    if(!flash.present[base] || !is_one_of(find_at(p_inst, flash, base)->func_name, jumps, 2))
        return vectors;

    inst *i = decode_at(p_inst, flash, base);
    unsigned int target = i->target;
    delete i;
    if(target < (unsigned int) base + VECTOR_COUNT * VECTOR_WORDS)
        return vectors;

    for(int v = 1; v < VECTOR_COUNT; ++v) {
        PC pc = base + v * VECTOR_WORDS;
        if(flash.present[pc] && is_one_of(find_at(p_inst, flash, pc)->func_name, jumps, 3))
            vectors.push_back(pc);
    }
    return vectors;
}

partition_map build_partitions(packet_instructions *p_inst, const std::vector<hex_segment> &segments) {
    flash_image flash = build_flash(segments);
    partition_map map;
    map.length.assign(FLASH_WORDS + 1, 0);

    // O tamanho do boot vem dos fuses, que não estão no HEX: é deduzido pelo
    // trecho que começa em um dos endereços possíveis
    PC boot = FLASH_WORDS;
    std::vector<PC> entries;
    std::vector<PC> vectors = find_vectors(p_inst, flash, 0);
    if(flash.present[0])
        entries.push_back(0);
    entries.insert(entries.end(), vectors.begin(), vectors.end());
    for(size_t s = 0; s < segments.size(); ++s) {
        for(int b = 0; b < 4 && boot == FLASH_WORDS; ++b) {
            if(segments[s].address == BOOT_STARTS[b]) {
                boot = BOOT_STARTS[b];
                std::vector<PC> boot_vectors = find_vectors(p_inst, flash, boot);
                entries.push_back(boot);
                entries.insert(entries.end(), boot_vectors.begin(), boot_vectors.end());
            }
        }
    }
    // Arquivo que não começa em 0 nem em uma seção de boot
    if(entries.empty())
        for(size_t s = 0; s < segments.size(); ++s)
            entries.push_back(segments[s].address);

    trace_flow(p_inst, flash, entries, map);

    bool open = false;
    for(PC pc = 0; pc < FLASH_WORDS; ++pc) {
        if(!flash.present[pc]) {
            open = false;
            continue;
        }

        bool reached = map.length[pc] != 0 || (pc > 0 && map.length[pc - 1] == 2);
        partition_type type = PARTITION_APPLICATION;
        if(!reached)
            type = PARTITION_UNREACHED;
        else if(pc >= boot)
            type = PARTITION_BOOTLOADER;
        else if(!vectors.empty() && pc < VECTOR_COUNT * VECTOR_WORDS)
            type = PARTITION_VECTORS;

        if(!open || map.partitions.back().type != type) {
            partition part;
            part.type = type;
            part.first = pc;
            map.partitions.push_back(part);
            open = true;
        }
        map.partitions.back().last = pc;
    }
    return map;
}

std::string format_range(const partition &part) {
    std::stringstream stream;
    stream << std::hex << std::setfill('0');
    stream << "0x" << std::setw(4) << part.first * WORD << " - 0x" << std::setw(4) << part.last * WORD + 1;
    return stream.str();
}

void print_warning(const std::string &message, std::vector<PC> addresses) {
    if(addresses.empty())
        return;

    std::sort(addresses.begin(), addresses.end());
    addresses.erase(std::unique(addresses.begin(), addresses.end()), addresses.end());

    std::cout << "Aviso: " << message << ":";
    for(size_t a = 0; a < addresses.size(); ++a)
        std::cout << " " << hex_format(addresses[a] * WORD);
    std::cout << std::endl;
}

void print_partitions(const partition_map &map) {
    std::cout << "Partições (endereços em bytes)" << std::endl;
    for(size_t p = 0; p < map.partitions.size(); ++p) {
        const partition &part = map.partitions[p];
        std::cout << "  " << format_range(part) << "  "
                  << std::dec << std::setw(6) << std::setfill(' ') << (part.last - part.first + 1) * WORD
                  << " bytes  " << partition_name(part.type) << std::endl;
    }
    print_warning("saltos indiretos, o destino pode estar em uma parte não alcançada", map.indirect);
    print_warning("instruções que continuam fora do arquivo", map.outside);
    print_warning("opcodes inválidos alcançados pelo programa", map.unknown);
    print_warning("instruções sobrepostas a outras", map.overlap);
}
