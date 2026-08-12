
obj-m += maxxter-gaming-mouse.o

TARGET := $(shell uname -r)

bear: # compile_commands.json for clangd
	bear -- make all

all:
	make -C /lib/modules/$(TARGET)/build M=$(CURDIR) modules

clean:
	make -C /lib/modules/$(TARGET)/build M=$(CURDIR) clean

load: all
	sudo insmod maxxter_gaming_mouse.ko

unload:
	sudo rmmod maxxter_gaming_mouse
