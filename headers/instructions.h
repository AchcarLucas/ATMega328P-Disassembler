#include <sstream>

#include "opcode.h"

#define WORD 2

#define STR_NONE ".WORD"

#define R_REGISTER "r"


// Flash de 32 KB: 16K words, PC de 14 bits (Datasheet, página 17)
#define FLASH_WORDS 0x4000

struct inst {
    std::string mnemonic_assembly;
    PC pc;              // tamanho da instrução, em words
    PC address;         // endereço da instrução, em words
    bool has_target;    // desvio ou chamada com destino conhecido
    unsigned int target; // destino, em words
};

struct s_instructions {
    std::string mnemonic;
    std::string func_name;
    std::string mask;

    bool (*c_16)(std::bitset<16>);
    bool (*c_32)(std::bitset<32>);

    inst *(*e_16)(inst *, s_instructions, std::bitset<16>);
    inst *(*e_32)(inst *, s_instructions, std::bitset<32>);
};

struct packet_instructions {
    s_instructions *s;
    short int len;
};

/*
* Funções de verificação dos opcodes
*/

bool Check_ADC(std::bitset<16> x) { return ADC(x) }
bool Check_ADD(std::bitset<16> x) { return ADD(x) }
bool Check_ADIW(std::bitset<16> x) { return ADIW(x) }
bool Check_AND(std::bitset<16> x) { return AND(x) }
bool Check_ANDI(std::bitset<16> x) { return ANDI(x) }
bool Check_ASR(std::bitset<16> x) { return ASR(x) }
bool Check_BCLR(std::bitset<16> x) { return BCLR(x) }
bool Check_BLD(std::bitset<16> x) { return BLD(x) }
bool Check_BRBC(std::bitset<16> x) { return BRBC(x) }
bool Check_BRBS(std::bitset<16> x) { return BRBS(x) }
bool Check_BREAK(std::bitset<16> x) { return BREAK(x) }
bool Check_BSET(std::bitset<16> x) { return BSET(x) }
bool Check_BST(std::bitset<16> x) { return BST(x) }
bool Check_CALL(std::bitset<32> x) { return CALL(x) }
bool Check_CBI(std::bitset<16> x) { return CBI(x) }
bool Check_CLC(std::bitset<16> x) { return CLC(x) }
bool Check_CLH(std::bitset<16> x) { return CLH(x) }
bool Check_CLI(std::bitset<16> x) { return CLI(x) }
bool Check_CLN(std::bitset<16> x) { return CLN(x) }
bool Check_CLS(std::bitset<16> x) { return CLS(x) }
bool Check_CLT(std::bitset<16> x) { return CLT(x) }
bool Check_CLV(std::bitset<16> x) { return CLV(x) }
bool Check_CLZ(std::bitset<16> x) { return CLZ(x) }
bool Check_COM(std::bitset<16> x) { return COM(x) }
bool Check_CP(std::bitset<16> x) { return CP(x) }
bool Check_CPC(std::bitset<16> x) { return CPC(x) }
bool Check_CPI(std::bitset<16> x) { return CPI(x) }
bool Check_CPSE(std::bitset<16> x) { return CPSE(x) }
bool Check_DEC(std::bitset<16> x) { return DEC(x) }
bool Check_DES(std::bitset<16> x) { return DES(x) }
bool Check_EICALL(std::bitset<16> x) { return EICALL(x) }
bool Check_EIJMP(std::bitset<16> x) { return EIJMP(x) }
bool Check_ELPM_I(std::bitset<16> x) { return ELPM_I(x) }
bool Check_ELPM_II(std::bitset<16> x) { return ELPM_II(x) }
bool Check_ELPM_III(std::bitset<16> x) { return ELPM_III(x) }
bool Check_EOR(std::bitset<16> x) { return EOR(x) }
bool Check_FMUL(std::bitset<16> x) { return FMUL(x) }
bool Check_FMULS(std::bitset<16> x) { return FMULS(x) }
bool Check_FMULSU(std::bitset<16> x) { return FMULSU(x) }
bool Check_ICALL(std::bitset<16> x) { return ICALL(x) }
bool Check_IJMP(std::bitset<16> x) { return IJMP(x) }
bool Check_IN(std::bitset<16> x) { return IN(x) }
bool Check_INC(std::bitset<16> x) { return INC(x) }
bool Check_JMP(std::bitset<32> x) { return JMP(x) }
bool Check_LAC(std::bitset<16> x) { return LAC(x) }
bool Check_LAS(std::bitset<16> x) { return LAS(x) }
bool Check_LAT(std::bitset<16> x) { return LAT(x) }
bool Check_LD_X_I(std::bitset<16> x) { return LD_X_I(x) }
bool Check_LD_X_II(std::bitset<16> x) { return LD_X_II(x) }
bool Check_LD_X_III(std::bitset<16> x) { return LD_X_III(x) }
bool Check_LD_Y_I(std::bitset<16> x) { return LD_Y_I(x) }
bool Check_LD_Y_II(std::bitset<16> x) { return LD_Y_II(x) }
bool Check_LD_Y_III(std::bitset<16> x) { return LD_Y_III(x) }
bool Check_LD_Y_IV(std::bitset<16> x) { return LD_Y_IV(x) }
bool Check_LD_Z_I(std::bitset<16> x) { return LD_Z_I(x) }
bool Check_LD_Z_II(std::bitset<16> x) { return LD_Z_II(x) }
bool Check_LD_Z_III(std::bitset<16> x) { return LD_Z_III(x) }
bool Check_LD_Z_IV(std::bitset<16> x) { return LD_Z_IV(x) }
bool Check_LDI(std::bitset<16> x) { return LDI(x) }
bool Check_LDS_32(std::bitset<32> x) { return LDS_32(x) }
bool Check_LPM_I(std::bitset<16> x) { return LPM_I(x) }
bool Check_LPM_II(std::bitset<16> x) { return LPM_II(x) }
bool Check_LPM_III(std::bitset<16> x) { return LPM_III(x) }
bool Check_LSR(std::bitset<16> x) { return LSR(x) }
bool Check_MOV(std::bitset<16> x) { return MOV(x) }
bool Check_MOVW(std::bitset<16> x) { return MOVW(x) }
bool Check_MUL(std::bitset<16> x) { return MUL(x) }
bool Check_MULS(std::bitset<16> x) { return MULS(x) }
bool Check_MULSU(std::bitset<16> x) { return MULSU(x) }
bool Check_NEG(std::bitset<16> x) { return NEG(x) }
bool Check_NOP(std::bitset<16> x) { return NOP(x) }
bool Check_OR(std::bitset<16> x) { return OR(x) }
bool Check_ORI(std::bitset<16> x) { return ORI(x) }
bool Check_OUT(std::bitset<16> x) { return OUT(x) }
bool Check_POP(std::bitset<16> x) { return POP(x) }
bool Check_PUSH(std::bitset<16> x) { return PUSH(x) }
bool Check_RCALL(std::bitset<16> x) { return RCALL(x) }
bool Check_RET(std::bitset<16> x) { return RET(x) }
bool Check_RETI(std::bitset<16> x) { return RETI(x) }
bool Check_RJMP(std::bitset<16> x) { return RJMP(x) }
bool Check_ROR(std::bitset<16> x) { return ROR(x) }
bool Check_SBC(std::bitset<16> x) { return SBC(x) }
bool Check_SBCI(std::bitset<16> x) { return SBCI(x) }
bool Check_SBI(std::bitset<16> x) { return SBI(x) }
bool Check_SBIC(std::bitset<16> x) { return SBIC(x) }
bool Check_SBIS(std::bitset<16> x) { return SBIS(x) }
bool Check_SBIW(std::bitset<16> x) { return SBIW(x) }
bool Check_SBRC(std::bitset<16> x) { return SBRC(x) }
bool Check_SBRS(std::bitset<16> x) { return SBRS(x) }
bool Check_SEC(std::bitset<16> x) { return SEC(x) }
bool Check_SEH(std::bitset<16> x) { return SEH(x) }
bool Check_SEI(std::bitset<16> x) { return SEI(x) }
bool Check_SEN(std::bitset<16> x) { return SEN(x) }
bool Check_SES(std::bitset<16> x) { return SES(x) }
bool Check_SET(std::bitset<16> x) { return SET(x) }
bool Check_SEV(std::bitset<16> x) { return SEV(x) }
bool Check_SEZ(std::bitset<16> x) { return SEZ(x) }
bool Check_SLEEP(std::bitset<16> x) { return SLEEP(x) }
bool Check_SPM_I_II_III(std::bitset<16> x) { return SPM_I_II_III(x) }
bool Check_SPM_IV_V_VI(std::bitset<16> x) { return SPM_IV_V_VI(x) }
bool Check_ST_X_I(std::bitset<16> x) { return ST_X_I(x) }
bool Check_ST_X_II(std::bitset<16> x) { return ST_X_II(x) }
bool Check_ST_X_III(std::bitset<16> x) { return ST_X_III(x) }
bool Check_STD_Y_I(std::bitset<16> x) { return STD_Y_I(x) }
bool Check_STD_Y_II(std::bitset<16> x) { return STD_Y_II(x) }
bool Check_STD_Y_III(std::bitset<16> x) { return STD_Y_III(x) }
bool Check_STD_Y_IV(std::bitset<16> x) { return STD_Y_IV(x) }
bool Check_STD_Z_I(std::bitset<16> x) { return STD_Z_I(x) }
bool Check_STD_Z_II(std::bitset<16> x) { return STD_Z_II(x) }
bool Check_STD_Z_III(std::bitset<16> x) { return STD_Z_III(x) }
bool Check_STD_Z_IV(std::bitset<16> x) { return STD_Z_IV(x) }
bool Check_STS_32(std::bitset<32> x) { return STS_32(x) }
bool Check_SUB(std::bitset<16> x) { return SUB(x) }
bool Check_SUBI(std::bitset<16> x) { return SUBI(x) }
bool Check_SWAP(std::bitset<16> x) { return SWAP(x) }
bool Check_WDR(std::bitset<16> x) { return WDR(x) }
bool Check_XCH(std::bitset<16> x) { return XCH(x) }

bool CheckNull(std::bitset<32> x) { return true; }
bool CheckNull(std::bitset<16> x) { return true; }

std::string hex_format(int value, bool initial_zero = true)
{
    std::stringstream stream;
    stream << ((initial_zero) ? "0x" : "") << std::hex << value;
    return stream.str();
}

/*
* Extração dos operandos que ficam espalhados pelo opcode
*/

// 1011 xAAx xxxx AAAA - IN e OUT, páginas 100 e 134 (AVR Instruction Set Manual)
unsigned short operand_io(std::bitset<16> x) {
    return ((x.to_ulong() >> 5) & 0b110000) | (x.to_ulong() & 0b1111);
}

// 10q0 qqxx xxxx xqqq - LDD e STD, páginas 109 a 114 e 175 a 178 (AVR Instruction Set Manual)
unsigned short operand_displacement(std::bitset<16> x) {
    return ((x.to_ulong() >> 8) & 0b100000) | ((x.to_ulong() >> 7) & 0b011000) | (x.to_ulong() & 0b000111);
}

// 1001 011x KKdd KKKK - ADIW e SBIW, páginas 33 e 154 (AVR Instruction Set Manual)
unsigned short operand_word_immediate(std::bitset<16> x) {
    return ((x.to_ulong() >> 2) & 0b110000) | (x.to_ulong() & 0b1111);
}

// 1001 010k kkkk 11xk kkkk kkkk kkkk kkkk - JMP e CALL, páginas 103 e 63 (AVR Instruction Set Manual)
unsigned int operand_long_address(std::bitset<32> x) {
    unsigned int k = x.to_ulong();
    return ((k >> 3) & 0x3E0000) | (k & 0x1FFFF);
}

// Escreve o destino de um desvio, em bytes, e o guarda para o mapa de partições
inst *set_target(inst *i, unsigned int target) {
    i->has_target = true;
    i->target = target;
    i->mnemonic_assembly += " " + hex_format(target * WORD);
    return i;
}

// PC <- PC + k + 1, com k em complemento de dois e dando a volta no fim da flash
inst *set_relative_target(inst *i, int k, int bits) {
    if(k & (1 << (bits - 1)))
        k -= 1 << bits;
    return set_target(i, (i->address + 1 + k) & (FLASH_WORDS - 1));
}

/*
* Funções de execução dos opcodes
*/

/*
 * Página 103 (AVR Instruction Set Manual)
 */
inst *E_JMP(inst *i, s_instructions s, std::bitset<32> x) {
    return set_target(i, operand_long_address(x));
}

inst *E_ADC(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;
    unsigned short Rr = (((x.to_ulong() >> 5) & 0b10000) | (x.to_ulong() & 0b1111)) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_ADD(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;
    unsigned short Rr = (((x.to_ulong() >> 5) & 0b10000) | (x.to_ulong() & 0b1111)) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_AND(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;
    unsigned short Rr = (((x.to_ulong() >> 5) & 0b10000) | (x.to_ulong() & 0b1111)) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_ANDI(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = ((x.to_ulong() >> 4) & 0b1111) + 16;
    unsigned short K = (((x.to_ulong() >> 8) & 0b1111) << 4) | (x.to_ulong() & 0b1111);

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << hex_format(K);
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_ASR(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_BCLR(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short bit_s = (x.to_ulong() >> 4) & 0b111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << bit_s;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_BLD(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;
    unsigned short b = x.to_ulong() & 0b111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << b;
    i->mnemonic_assembly = stream.str();

    return i;
}

/*
 * Páginas 21 e 40 (AVR Instruction Set Manual)
 */
inst *E_BRBC(inst *i, s_instructions s, std::bitset<16> x) {
    // Um nome para cada bit do SREG: C, Z, N, V, S, H, T, I
    static const char *names[8] = {"BRCC", "BRNE", "BRPL", "BRVC", "BRGE", "BRHC", "BRTC", "BRID"};

    i->mnemonic_assembly = names[x.to_ulong() & 0b111];
    return set_relative_target(i, (x.to_ulong() >> 3) & 0b1111111, 7);
}

/*
 * Páginas 21 e 41 (AVR Instruction Set Manual)
 */
inst *E_BRBS(inst *i, s_instructions s, std::bitset<16> x) {
    // Um nome para cada bit do SREG: C, Z, N, V, S, H, T, I
    static const char *names[8] = {"BRCS", "BREQ", "BRMI", "BRVS", "BRLT", "BRHS", "BRTS", "BRIE"};

    i->mnemonic_assembly = names[x.to_ulong() & 0b111];
    return set_relative_target(i, (x.to_ulong() >> 3) & 0b1111111, 7);
}

inst *E_BREAK(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_BSET(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short bit_s = (x.to_ulong() >> 4) & 0b111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << bit_s;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_BST(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;
    unsigned short b = x.to_ulong() & 0b111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << b;
    i->mnemonic_assembly = stream.str();

    return i;
}

/*
 * Página 63 (AVR Instruction Set Manual)
 */
inst *E_CALL(inst *i, s_instructions s, std::bitset<32> x) {
    return set_target(i, operand_long_address(x));
}

inst *E_CBI(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short A = (x.to_ulong() >> 3) & 0b11111;
    unsigned short b = x.to_ulong() & 0b111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << hex_format(A) << ", " << b;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_CLC(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_CLH(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_CLI(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_CLN(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_CLS(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_CLT(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_CLV(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_CLZ(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_COM(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_CP(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;
    unsigned short Rr = (((x.to_ulong() >> 5) & 0b10000) | (x.to_ulong() & 0b1111)) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_CPI(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = ((x.to_ulong() >> 4) & 0b1111) + 16;
    unsigned short K = (((x.to_ulong() >> 8) & 0b1111) << 4) | (x.to_ulong() & 0b1111);

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << hex_format(K);
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_CPSE(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;
    unsigned short Rr = (((x.to_ulong() >> 5) & 0b10000) | (x.to_ulong() & 0b1111)) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_DEC(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_DES(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short K = (x.to_ulong() >> 4) & 0b1111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << hex_format(K);
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_EICALL(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_EIJMP(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_ELPM_I(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_ELPM_II(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", Z";
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_ELPM_III(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", Z+";
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_EOR(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;
    unsigned short Rr = (((x.to_ulong() >> 5) & 0b10000) | (x.to_ulong() & 0b1111)) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_FMUL(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = ((x.to_ulong() >> 4) & 0b111) + 16;
    unsigned short Rr = (x.to_ulong() & 0b111) + 16;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_FMULS(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = ((x.to_ulong() >> 4) & 0b111) + 16;
    unsigned short Rr = (x.to_ulong() & 0b111) + 16;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_FMULSU(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = ((x.to_ulong() >> 4) & 0b111) + 16;
    unsigned short Rr = (x.to_ulong() & 0b111) + 16;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_ICALL(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_IJMP(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_IN(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;
    unsigned short A = operand_io(x);

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << hex_format(A);
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_INC(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LAC(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " Z, " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LAS(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " Z, " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LAT(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " Z, " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LD_X_I(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", X";
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LD_X_II(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", X+";
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LD_X_III(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", -X";
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LD_Y_I(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", Y";
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LD_Y_II(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", Y+";
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LD_Y_III(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", -Y";
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LD_Y_IV(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;
    unsigned short q = operand_displacement(x);

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", Y+" << q;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LD_Z_I(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", Z";
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LD_Z_II(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", Z+";
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LD_Z_III(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", -Z";
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LD_Z_IV(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;
    unsigned short q = operand_displacement(x);

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", Z+" << q;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LDI(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = ((x.to_ulong() >> 4) & 0b1111) + 16;
    unsigned short K = (((x.to_ulong() >> 8) & 0b1111) << 4) | (x.to_ulong() & 0b1111);

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << hex_format(K);
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LDS_32(inst *i, s_instructions s, std::bitset<32> x) {
    unsigned short Rd = (x.to_ulong() >> 20) & 0b11111;
    unsigned long K = x.to_ulong() & 0b11111111111111111111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << hex_format(K);
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LPM_I(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_LPM_II(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", Z";
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LPM_III(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", Z+";
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_LSR(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_MOV(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;
    unsigned short Rr = (((x.to_ulong() >> 5) & 0b10000) | (x.to_ulong() & 0b1111)) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_MOVW(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = ((x.to_ulong() >> 4) & 0b1111) * 2;
    unsigned short Rr = (x.to_ulong() & 0b1111) * 2;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_MUL(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;
    unsigned short Rr = (((x.to_ulong() >> 5) & 0b10000) | (x.to_ulong() & 0b1111)) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_NEG(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_NOP(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_OR(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;
    unsigned short Rr = (((x.to_ulong() >> 5) & 0b10000) | (x.to_ulong() & 0b1111)) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_ORI(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = ((x.to_ulong() >> 4) & 0b1111) + 16;
    unsigned short K = (((x.to_ulong() >> 8) & 0b1111) << 4) | (x.to_ulong() & 0b1111);

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << hex_format(K);
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_OUT(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short A = operand_io(x);
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << hex_format(A) << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_POP(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_PUSH(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

/*
 * Página 137 (AVR Instruction Set Manual)
 */
inst *E_RCALL(inst *i, s_instructions s, std::bitset<16> x) {
    return set_relative_target(i, x.to_ulong() & 0b111111111111, 12);
}

inst *E_RET(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_RETI(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

/*
 * Página 142 (AVR Instruction Set Manual)
 */
inst *E_RJMP(inst *i, s_instructions s, std::bitset<16> x) {
    return set_relative_target(i, x.to_ulong() & 0b111111111111, 12);
}

inst *E_ROR(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_SBC(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;
    unsigned short Rr = (((x.to_ulong() >> 5) & 0b10000) | (x.to_ulong() & 0b1111)) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_SBCI(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = ((x.to_ulong() >> 4) & 0b1111) + 16;
    unsigned short K = (((x.to_ulong() >> 8) & 0b1111) << 4) | (x.to_ulong() & 0b1111);

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << hex_format(K);
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_SBI(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short A = (x.to_ulong() >> 3) & 0b11111;
    unsigned short b = x.to_ulong() & 0b111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << hex_format(A) << ", " << b;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_SBIC(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short A = (x.to_ulong() >> 3) & 0b11111;
    unsigned short b = x.to_ulong() & 0b111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << hex_format(A) << ", " << b;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_SBIS(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short A = (x.to_ulong() >> 3) & 0b11111;
    unsigned short b = x.to_ulong() & 0b111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << hex_format(A) << ", " << b;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_ADIW(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = ((x.to_ulong() >> 4) & 0b11) * 2 + 24;
    unsigned short K = operand_word_immediate(x);

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << hex_format(K);
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_SBIW(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = ((x.to_ulong() >> 4) & 0b11) * 2 + 24;
    unsigned short K = operand_word_immediate(x);

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << hex_format(K);
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_SBRC(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;
    unsigned short b = x.to_ulong() & 0b111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rr << ", " << b;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_SBRS(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;
    unsigned short b = x.to_ulong() & 0b111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rr << ", " << b;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_SEC(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_SEH(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_SEI(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_SEN(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_SES(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_SET(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_SEV(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_SEZ(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_SLEEP(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_SPM_I_II_III(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_SPM_IV_V_VI(inst *i, s_instructions s, std::bitset<16> x) {
    i->mnemonic_assembly += " Z+";
    return i;
}

inst *E_ST_X_I(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " X, " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_ST_X_II(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " X+, " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_ST_X_III(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " -X, " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_STD_Y_I(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " Y, " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_STD_Y_II(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " Y+, " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_STD_Y_III(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " -Y, " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_STD_Y_IV(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;
    unsigned short q = operand_displacement(x);

    std::stringstream stream;

    stream << i->mnemonic_assembly << " Y+" << q << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_STD_Z_I(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " Z, " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_STD_Z_II(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " Z+, " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_STD_Z_III(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " -Z, " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_STD_Z_IV(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rr = (x.to_ulong() >> 4) & 0b11111;
    unsigned short q = operand_displacement(x);

    std::stringstream stream;

    stream << i->mnemonic_assembly << " Z+" << q << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_STS_32(inst *i, s_instructions s, std::bitset<32> x) {
    unsigned short Rr = (x.to_ulong() >> 20) & 0b11111;
    unsigned long K = x.to_ulong() & 0b11111111111111111111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << hex_format(K) << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_SUB(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;
    unsigned short Rr = (((x.to_ulong() >> 5) & 0b10000) | (x.to_ulong() & 0b1111)) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_SUBI(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = ((x.to_ulong() >> 4) & 0b1111) + 16;
    unsigned short K = (((x.to_ulong() >> 8) & 0b1111) << 4) | (x.to_ulong() & 0b1111);

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << hex_format(K);
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_SWAP(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd;
    i->mnemonic_assembly = stream.str();

    return i;
}

inst *E_WDR(inst *i, s_instructions s, std::bitset<16> x) {
    return i;
}

inst *E_XCH(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;

    std::stringstream stream;

    stream << i->mnemonic_assembly << " Z, " << R_REGISTER << Rd;
    i->mnemonic_assembly = stream.str();

    return i;
}

/*
 * Página 79 (AVR Instruction Set Manual)
 */
inst *E_CPC(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = (x.to_ulong() >> 4) & 0b11111;
    unsigned short Rr = ((x.to_ulong() & 0b1111) | ((x.to_ulong() >> 5) & 0b10000));

    std::stringstream stream;
    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

/*
 * Opcode desconhecido ou dado: mostra o próprio valor
 */
inst *E_NONE_16(inst *i, s_instructions s, std::bitset<16> x) {
    std::stringstream stream;
    stream << STR_NONE << " 0x" << std::setw(4) << std::setfill('0') << std::hex << x.to_ulong();
    i->mnemonic_assembly = stream.str();
    return i;
}

inst *E_NONE_32(inst *i, s_instructions s, std::bitset<32> x) {
    std::stringstream stream;
    stream << STR_NONE << " 0x" << std::setw(8) << std::setfill('0') << std::hex << x.to_ulong();
    i->mnemonic_assembly = stream.str();
    return i;
}

/*
 * Página 126 (AVR Instruction Set Manual)
 */
inst *E_MULS(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = ((x.to_ulong() >> 4) & 0b1111) + 16;
    unsigned short Rr = ((x.to_ulong() & 0b1111) + 16);

    std::stringstream stream;
    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

/*
 * Página 127 (AVR Instruction Set Manual)
 */
inst *E_MULSU(inst *i, s_instructions s, std::bitset<16> x) {
    unsigned short Rd = ((x.to_ulong() >> 4) & 0b111) + 16;
    unsigned short Rr = ((x.to_ulong() & 0b111) + 16);

    std::stringstream stream;
    stream << i->mnemonic_assembly << " " << R_REGISTER << Rd << ", " << R_REGISTER << Rr;
    i->mnemonic_assembly = stream.str();

    return i;
}

/*
 * Localiza na tabela a instrução do opcode. A primeira que casa é a escolhida,
 * por isso as máscaras específicas vêm antes das genéricas em init.h.
 *
 * has_next indica se existe uma segunda word; sem ela, bitcode_32 não vale.
 */
s_instructions *find_instruction(packet_instructions *p_inst, std::bitset<16> bitcode_16, std::bitset<32> bitcode_32, bool has_next) {
    s_instructions *p = p_inst->s;

    for(short int i = 0; i < p_inst->len; ++i) {
        if(p[i].mask.length() == 16 && p[i].c_16(bitcode_16))
            return &p[i];
        if(p[i].mask.length() == 32 && has_next && p[i].c_32(bitcode_32))
            return &p[i];
    }

    return NULL;
}

/*
 * Decodifica a instrução do endereço pc (em words), sem imprimir nada
 */
inst *decode_instruction(packet_instructions *p_inst, PC pc, std::bitset<16> bitcode_16, std::bitset<32> bitcode_32, bool has_next) {
    s_instructions *s = find_instruction(p_inst, bitcode_16, bitcode_32, has_next);
    if(s == NULL)
        return NULL;

    inst *t_i = new inst();
    t_i->mnemonic_assembly = s->mnemonic;
    t_i->address = pc;

    if(s->mask.length() == 32) {
        // increase 32 bits
        t_i->pc = 2;
        return s->e_32(t_i, *s, bitcode_32);
    }

    // increase 16 bits
    t_i->pc = 1;
    return s->e_16(t_i, *s, bitcode_16);
}

void print_address(PC pc) {
    #if defined(_WIN32) || defined(_WIN64)
        std::cout << std::hex << (pc * WORD) << ":" << "\t\t";
    #else
        std::cout << "\x1B[32m" << std::hex << (pc * WORD) << "\033[0m" << ":" << "\t\t";
    #endif
}

/*
 * Mostra o endereço e o opcode e devolve a instrução decodificada
 */
inst *search_instruction(packet_instructions *p_inst, PC pc, std::bitset<16> bitcode_16, std::bitset<32> bitcode_32, bool has_next) {
    inst *i = decode_instruction(p_inst, pc, bitcode_16, bitcode_32, has_next);
    if(i == NULL)
        return NULL;

    print_address(pc);
    if(i->pc == 2)
        std::cout << std::setw(8) << std::setfill('0') << std::hex << bitcode_32.to_ulong() << "\t" << " ";
    else
        std::cout << std::setw(4) << std::setfill('0') << std::hex << bitcode_16.to_ulong() << "\t\t" << " ";

    return i;
}
