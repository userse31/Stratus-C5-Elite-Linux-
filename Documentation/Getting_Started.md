# Getting Start

This is the getting started guide.

# Backup the phone.

I'm not talking about the your personal data, I'm talking about the phone's firmware.

Anyone who comes to me asking for the stock partitions will be relentlessly mocked. [And then have this link sent their way.](https://archive.org/details/stratus_c5.tar.7z)

Still though: You must backup your phone's entire NAND flash! Not just "some of it", not just boot_a, **all of it.**

We're doing stuff with the phone's partitions and things and will need the ability to unbrick the device is that happens.

Go over and install [MTKClient](https://github.com/bkerler/mtkclient)

With it installed type in and run the following command:

sudo python3.10 ./mtk.py rf ./stratus_c5_elite.img

MTKClient will now be waiting for a Mediatek phone in download mode to connect.

With the phone completely off, plug it in whilst holding the power button. When MTKClient connects release the power button. It'll take a little while to read in all 16GB.

With an entire backup of your phone's NAND make a backup of it somewhere. Ideally multiple copies, especially onto "cold storage". Ideally something like a hard drive or optical disk, something that won't be connected to your computer 24/7. This file is very precious so you want to minimize any accidental data loss from happening.

If desired you can compress the image to save disk space.
