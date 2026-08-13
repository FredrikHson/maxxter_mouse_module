
obj-m += maxxter-gaming-mouse.o

TARGET := $(shell uname -r)

all:
	make -C /lib/modules/$(TARGET)/build M=$(CURDIR) modules

clean:
	make -C /lib/modules/$(TARGET)/build M=$(CURDIR) clean

load: all
	sudo insmod maxxter-gaming-mouse.ko

unload:
	sudo rmmod maxxter-gaming-mouse

bear: # compile_commands.json for clangd
	bear -- make all

