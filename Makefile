
obj-m += maxxter_gaming_mouse.o

bear:
	bear -- make all
all:
	make -C /lib/modules/$(shell uname -r)/build M=$(PWD) modules

clean:
	make -C /lib/modules/$(shell uname -r)/build M=$(PWD) clean

load: all
	sudo insmod maxxter_gaming_mouse.ko

unload:
	sudo rmmod maxxter_gaming_mouse
