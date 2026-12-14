obj-m += apple_sep.o
obj-m += apple_mesa.o

apple_sep-y := apple_sep_core.o

KDIR ?= /lib/modules/$(shell uname -r)/build

all:
	$(MAKE) -C $(KDIR) M=$(CURDIR) modules

clean:
	rm -f *.o *.ko *.mod *.mod.c *.mod.o *.o.ur-safe *.cmd Module.symvers modules.order .*.cmd
