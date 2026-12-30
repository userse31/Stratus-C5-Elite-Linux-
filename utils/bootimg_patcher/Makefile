ZIMAGE=/tmp/postmarketOS-export/vmlinuz
INIT=/tmp/postmarketOS-export/initramfs

all:
	cp ./boot.img ./new-boot.img
	#cp $(ZIMAGE) .
#For whatever reason tools like magiskboot don't work, but shoving the new kernel directly into the boot.img does!
#Kernel begins 2048 bytes into boot.img and spans 8237056 bytes until running into the ramdisk.
#This whole "dd" crap isn't ideal because, well, we can't resize and rearrange crap!
#But hey: It is a start!
	@dd if=$(ZIMAGE) of=./new-boot.img bs=2048 seek=1 conv=notrunc status=none
	@dd if=$(INIT) of=./new-boot.img bs=1 seek=8239104 conv=notrunc status=none
	@echo "Now merely flash \"new-boot.img\" onto the Stratus C5 Elite's boot_a partition."
	@echo "mtkclient: sudo python3.10 ./mtk.py w boot_a ./new-boot.img"
	@echo "fastboot: fastboot flash boot_a ./new-boot.img"
	@echo "mtkclient is fantastic because even if the phone won't boot, you can still flash things."
	@echo "Although of course that won't fix a flaky USB connector on the phone if you wore it out by using an OTG cable and a mouse because the touchscreen on your phone is broken lol."

test:
	mkbootimg \
  		--kernel $(ZIMAGE) \
		--ramdisk $(INIT) \
		--base 0x40000000 \
		--kernel_offset 0x00008000 \
  		--ramdisk_offset 0x05000000 \
  		--tags_offset 0x04000000 \
  		--pagesize 2048 \
  		--header_version 2 \
		--dtb ./stock_dtb \
		--cmdline "bootopt=64S3,32S1,32S1 buildvariant=user" \
  		-o new-boot.img

clean:
#	- adb reboot fastboot
	- rm ./zImage
	- rm ./new-boot.img
	@echo "Cleaned."

fastboot:
	- adb reboot fastboot
	fastboot flash boot_a ./new-boot.img
	fastboot reboot


#kernel=+2048 bytes in.
#initramfs=+8239104 bytes in.
#devtree=+16902208 bytes in.
