#include "../headers/readhex.h"

/*
* Tipos de registro do formato Intel HEX
*/
enum record_type {
    RECORD_DATA = 0x00,
    RECORD_END = 0x01,
    RECORD_SEGMENT_ADDRESS = 0x02,
    RECORD_START_SEGMENT = 0x03,
    RECORD_LINEAR_ADDRESS = 0x04,
    RECORD_START_LINEAR = 0x05
};

static FileException lineError(const std::string &file_name, int line, const std::string &reason) {
    std::stringstream stream;
    stream << file_name << ", linha " << line << ": " << reason;
    return FileException(stream.str());
}

static int hexDigit(char c) {
    if(c >= '0' && c <= '9') return c - '0';
    if(c >= 'A' && c <= 'F') return c - 'A' + 10;
    if(c >= 'a' && c <= 'f') return c - 'a' + 10;
    return -1;
}

/*
* Converte os dígitos depois do ':' em bytes. Retorna false se houver algo inválido.
*/
static bool unpackLine(const std::string &line, std::vector<unsigned char> &bytes) {
    if(line.size() % 2 == 0)
        return false;

    for(size_t c = 1; c < line.size(); c += 2) {
        int high = hexDigit(line[c]), low = hexDigit(line[c + 1]);
        if(high < 0 || low < 0)
            return false;
        bytes.push_back(high << 4 | low);
    }
    return true;
}

/*
* Agrupa os bytes lidos em trechos contínuos de words (little-endian).
* Um byte sem par é completado com 0xFF, o valor da flash apagada.
*/
static std::vector<hex_segment> buildSegments(const std::vector<unsigned char> &flash, const std::vector<bool> &used) {
    std::vector<hex_segment> segments;
    bool open = false;

    for(unsigned int address = 0; address < FLASH_SIZE; address += 2) {
        if(!used[address] && !used[address + 1]) {
            open = false;
            continue;
        }
        if(!open) {
            hex_segment segment;
            segment.address = address / 2;
            segments.push_back(segment);
            open = true;
        }
        segments.back().words.push_back(flash[address] | flash[address + 1] << 8);
    }
    return segments;
}

/*
* Cada linha do arquivo é um registro:
*   :LLAAAATT<dados>CC
*   LL quantidade de dados, AAAA endereço, TT tipo, CC checksum
*/
std::vector<hex_segment> readHexFile(std::string file_name) {
    std::ifstream file(file_name.c_str());
    if(!file)
        throw FileException("não foi possível abrir " + file_name);

    std::vector<unsigned char> flash(FLASH_SIZE, 0xFF);
    std::vector<bool> used(FLASH_SIZE, false);
    unsigned int base = 0;
    bool end = false;

    std::string line;
    int number = 0;
    while(!end && std::getline(file, line)) {
        ++number;

        // O Arduino gera o arquivo com fim de linha CRLF
        if(!line.empty() && line[line.size() - 1] == '\r')
            line.erase(line.size() - 1);
        if(line.empty())
            continue;
        if(line[0] != ':')
            throw lineError(file_name, number, "o registro deve começar com ':'");

        std::vector<unsigned char> bytes;
        if(!unpackLine(line, bytes))
            throw lineError(file_name, number, "dígitos hexadecimais inválidos");
        if(bytes.size() < 5 || bytes.size() != bytes[0] + 5u)
            throw lineError(file_name, number, "tamanho do registro incorreto");

        unsigned char sum = 0;
        for(size_t b = 0; b < bytes.size(); ++b)
            sum += bytes[b];
        if(sum != 0)
            throw lineError(file_name, number, "checksum incorreto");

        unsigned int length = bytes[0];
        unsigned int address = bytes[1] << 8 | bytes[2];
        unsigned char type = bytes[3];
        const unsigned char *data = &bytes[4];

        switch(type) {
            case RECORD_DATA:
                if(length > 0 && (base >= FLASH_SIZE || base + address + length > FLASH_SIZE))
                    throw lineError(file_name, number, "endereço fora dos 32 KB de flash do ATmega328P");
                for(unsigned int b = 0; b < length; ++b) {
                    if(used[base + address + b])
                        throw lineError(file_name, number, "endereço definido duas vezes");
                    flash[base + address + b] = data[b];
                    used[base + address + b] = true;
                }
                break;
            case RECORD_END:
                end = true;
                break;
            case RECORD_SEGMENT_ADDRESS:
            case RECORD_LINEAR_ADDRESS:
                if(length != 2)
                    throw lineError(file_name, number, "tamanho do registro incorreto");
                base = (data[0] << 8 | data[1]) << (type == RECORD_LINEAR_ADDRESS ? 16 : 4);
                break;
            case RECORD_START_SEGMENT:
            case RECORD_START_LINEAR:
                // Endereço de início para o gravador: não faz parte da flash
                break;
            default:
                throw lineError(file_name, number, "tipo de registro desconhecido");
        }
    }

    if(!end)
        throw FileException(file_name + ": registro de fim de arquivo não encontrado");

    std::vector<hex_segment> segments = buildSegments(flash, used);
    if(segments.empty())
        throw FileException(file_name + ": arquivo sem dados");
    return segments;
}

void debugHexFile(const std::vector<hex_segment> &segments) {
    for(size_t s = 0; s < segments.size(); ++s) {
        const std::vector<unsigned short> &words = segments[s].words;
        for(size_t w = 0; w < words.size(); ++w) {
            if(w % 8 == 0)
                std::cout << std::setw(4) << std::setfill('0') << std::hex << (segments[s].address + w) * 2 << " ";
            std::cout << " " << std::setw(4) << std::setfill('0') << std::hex << words[w];
            if(w % 8 == 7 || w + 1 == words.size())
                std::cout << std::endl;
        }
        std::cout << std::endl;
    }
}
