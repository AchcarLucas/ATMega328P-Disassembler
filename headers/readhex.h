#include <iostream>
#include <fstream>
#include <sstream>
#include <iomanip>
#include <string>
#include <vector>

// Flash do ATmega328P, em bytes (Datasheet, página 17)
#define FLASH_SIZE 0x8000

class FileException : public std::exception {
    private:
        std::string message;
    public:
        FileException(std::string msg) : message(msg) {}
        ~FileException() noexcept {}
        const char *what() const noexcept override {
            return message.c_str();
        }
};

/*
* Trecho contínuo da flash presente no arquivo HEX
*/
struct hex_segment {
    unsigned short address; // endereço da primeira word, em words
    std::vector<unsigned short> words;
};

std::vector<hex_segment> readHexFile(std::string file_name);
void debugHexFile(const std::vector<hex_segment> &segments);
