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
    volatile uint32_t *regs = (volatile uint32_t *)map;
    
    printf("TX_WPTR: %u, TX_RPTR: %u\n", regs[0x100/4], regs[0x104/4]);
    printf("RX_WPTR: %u, RX_RPTR: %u\n", regs[0x118/4], regs[0x11c/4]);
    return 0;
}
