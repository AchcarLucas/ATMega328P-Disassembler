// https://ww1.microchip.com/downloads/en/DeviceDoc/Atmel-7810-Automotive-Microcontrollers-ATmega328P_Datasheet.pdf
// http://ww1.microchip.com/downloads/en/devicedoc/atmel-0856-avr-instruction-set-manual.pdf
// https://cadernodelaboratorio.com.br/en/the-avr-generated-hex-file/

#include <iostream>
#include <iomanip>
#include <random>
#include <time.h>
#include <bitset>
#include <cstdio>
#include <string>
#include <algorithm>
#include <stdlib.h>

#define DEBUG true
#define IF_DEBUG if(DEBUG)

#include "../headers/instructions.h"
#include "../headers/init.h"
#include "../headers/test.h"
#include "../headers/readhex.h"

int main() {
    srand (time(NULL));

    packet_instructions *p_inst = init_instructions();

    test_instructions(p_inst);

    std::vector<hex_segment> segments;

    try {
        segments = readHexFile("test_file/blink/build/blink.hex");
    } catch(const FileException &e) {
        std::cerr << "[Caught Exception] " << e.what() << std::endl;
        return 1;
    }

    IF_DEBUG debugHexFile(segments);

    for(size_t s = 0; s < segments.size(); ++s) {
        const std::vector<unsigned short> &words = segments[s].words;

        for(size_t w = 0; w < words.size();) {
            bool has_next = w + 1 < words.size();
            std::bitset<16> bitcode_16 = words[w];
            std::bitset<32> bitcode_32 = (unsigned long) words[w] << 16 | (has_next ? words[w + 1] : 0);

            inst *i = search_instruction(p_inst, segments[s].address + w, bitcode_16, bitcode_32, has_next);
            w += i->pc;
            std::cout << i->mnemonic_assembly << std::endl;

            delete i;
        }
    }

    delete[] p_inst->s;
    delete p_inst;

    return 0;
}
