#!/bin/bash

echo "Fetching clang.tar.gz"
echo "---------------------"
wget https://github.com/picasso09/clang-11.0.1-r383902/archive/861bdd0cd29d9d66aa4f615519b4b47b03ab21d0.tar.gz -O ./clang.tar.gz

echo "Fetching gcc.tar.xz"
echo "-------------------"
wget "https://master.dl.sourceforge.net/project/arm-rootfs-ressources/gcc-arm-8.3-2019.03-x86_64-arm-linux-gnueabihf.tar.xz?viasf=1&fid=d2531f415402dd56&e=1797825830&st=Sng6K7i3j9XwHqOg79aIsw" -O ./gcc.tar.xz

echo "Done."
echo "You may now run \"pmbootstrap build linux-stratus-stratus-c5-elite\"."
echo "If it complains about checksums run \"pmbootstrap checksum linux-stratus-stratus-c5-elite\"."
