#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <sys/mman.h>
#include <unistd.h>
#include <stdint.h>

int main() {
    int fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (fd < 0) { perror("open"); return 1; }
    void *map = mmap(NULL, 0x4000, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0x396408000);
    if (map == MAP_FAILED) { perror("mmap"); return 1; }
    volatile uint64_t *regs = (volatile uint64_t *)map;
    
    // Construct Msg0: EP=0x00, Tag=0x00, Op=0x10 (cmsgWAKE), Param=0x00, Payload=0x00000000
    uint64_t msg0 = 0x0000000000100000ULL;
    uint64_t msg1 = 0x0000000000000000ULL;
    
    // Write Msg0 to 0x800 and Msg1 to 0x808 (TX FIFO)
    regs[0x800/8] = msg0;
    regs[0x808/8] = msg1;
    printf("Sent cmsgWAKE (0x10) on EP 0x00\n");
    return 0;
}
