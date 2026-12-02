#include <iostream>

int checksum_xor(int *msg, int msg_size) {
    int cs = msg[0];

    for (int i = 1; i < msg_size; i++) {
        cs ^= msg[i];
    }
    return cs;
}

int main(int argc, char *argv[]) {
    int teste[4];
    teste[0] = 0xff;
    teste[1] = 0x10;
    teste[2] = 0xff;
    teste[3] = 0xff;
    int checksum = checksum_xor(teste, 4);  
    std::cout << "Checksum: " << std::hex << static_cast<int>(checksum) << std::endl;
}