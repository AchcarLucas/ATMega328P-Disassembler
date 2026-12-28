// https://ww1.microchip.com/downloads/en/DeviceDoc/Atmel-7810-Automotive-Microcontrollers-ATmega328P_Datasheet.pdf
// http://ww1.microchip.com/downloads/en/devicedoc/atmel-0856-avr-instruction-set-manual.pdf
// https://cadernodelaboratorio.com.br/en/the-avr-generated-hex-file/

#include <iostream>
#include <iomanip>
#include <bitset>
#include <string>
#include <vector>
#include <algorithm>

#include "../headers/readhex.h"
#include "../headers/instructions.h"
#include "../headers/init.h"
#include "../headers/partition.h"
#include "../headers/test.h"

void print_usage() {
    std::cerr << "Uso:" << std::endl
              << "  disassembler <arquivo.hex>                mapeia as partições e desassembla" << std::endl
              << "  disassembler --partitions <arquivo.hex>   mostra só o mapa de partições" << std::endl
              << "  disassembler --linear <arquivo.hex>       ignora o mapa e decodifica em sequência" << std::endl
              << "  disassembler --dump <arquivo.hex>         mostra também as words lidas" << std::endl
              << "  disassembler --test                       executa os testes internos" << std::endl;
}

/*
* Mostra a instrução que começa em pc e devolve o tamanho dela, em words
*/
PC print_instruction(packet_instructions *p_inst, const flash_image &flash, PC pc) {
    inst *i = search_instruction(p_inst, pc, flash.words[pc], long_opcode(flash, pc), has_next_word(flash, pc));
    PC size = i->pc;
    std::cout << i->mnemonic_assembly << std::endl;
    delete i;
    return size;
}

void print_data(const flash_image &flash, PC pc) {
    s_instructions none;
    inst i = inst();
    print_address(pc);
    std::cout << std::setw(4) << std::setfill('0') << std::hex << flash.words[pc] << "\t\t" << " "
              << E_NONE_16(&i, none, flash.words[pc])->mnemonic_assembly << std::endl;
}

void disassemble_linear(packet_instructions *p_inst, const std::vector<hex_segment> &segments) {
    flash_image flash = build_flash(segments);
    for(size_t s = 0; s < segments.size(); ++s)
        for(size_t w = 0; w < segments[s].words.size();)
            w += print_instruction(p_inst, flash, segments[s].address + w);
}

void disassemble_partitions(packet_instructions *p_inst, const std::vector<hex_segment> &segments, const partition_map &map) {
    flash_image flash = build_flash(segments);
    for(size_t p = 0; p < map.partitions.size(); ++p) {
        const partition &part = map.partitions[p];
        std::cout << std::endl << "; " << partition_name(part.type) << " " << format_range(part) << std::endl;

        for(PC pc = part.first; pc <= part.last;) {
            if(map.length[pc] != 0) {
                pc += print_instruction(p_inst, flash, pc);
            } else {
                print_data(flash, pc);
                ++pc;
            }
        }
    }
}

int run(packet_instructions *p_inst, const std::string &option, const std::string &file_name) {
    std::vector<hex_segment> segments;

    try {
        segments = readHexFile(file_name);
    } catch(const FileException &e) {
        std::cerr << "Erro: " << e.what() << std::endl;
        return 1;
    }

    if(option == "--dump")
        debugHexFile(segments);

    if(option == "--linear") {
        disassemble_linear(p_inst, segments);
        return 0;
    }

    partition_map map = build_partitions(p_inst, segments);
    print_partitions(map);
    if(option != "--partitions")
        disassemble_partitions(p_inst, segments, map);
    return 0;
}

int main(int argc, char *argv[]) {
    std::string option, file_name;
    bool valid = true;

    for(int a = 1; a < argc; ++a) {
        std::string argument = argv[a];
        std::string &field = argument.compare(0, 2, "--") == 0 ? option : file_name;
        valid = valid && field.empty();
        field = argument;
    }

    if(option == "--test")
        valid = valid && file_name.empty();
    else
        valid = valid && !file_name.empty()
            && (option.empty() || option == "--partitions" || option == "--linear" || option == "--dump");

    if(!valid) {
        print_usage();
        return 2;
    }

    packet_instructions *p_inst = init_instructions();
    int result = option == "--test" ? (test_instructions(p_inst) == 0 ? 0 : 1) : run(p_inst, option, file_name);

    delete[] p_inst->s;
    delete p_inst;

    return result;
}
