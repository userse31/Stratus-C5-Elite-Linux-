#!/bin/bash

echo "This is the toolchain installer. It will install Clang 11.0.1 and gcc-arm-8.3 into your /opt directory."
echo "/tmp will be used to stash the downloaded archives."
echo "This is not related to building via pmbootstrap and is instead for doing weird manual shenangigans outside of that program (as it is horribly slow)."
echo "This requires root (sudo)."

read -p "Press enter to continue."

echo "Obtaining Clang..."
wget https://github.com/picasso09/clang-11.0.1-r383902/archive/861bdd0cd29d9d66aa4f615519b4b47b03ab21d0.tar.gz -O /tmp/clang.tar.gz
#cp ./clang.tar.gz /tmp/clang.tar.gz

echo "Obtaining GCC..."
wget "https://master.dl.sourceforge.net/project/arm-rootfs-ressources/gcc-arm-8.3-2019.03-x86_64-arm-linux-gnueabihf.tar.xz?viasf=1&fid=d2531f415402dd56&e=1797825830&st=Sng6K7i3j9XwHqOg79aIsw" -O /tmp/gcc.tar.xz
#cp ./gcc.tar.xz /tmp/gcc.tar.xz

echo "Please enter your password to install everything to /opt"
echo "Installing Clang..."
sudo tar -xf /tmp/clang.tar.gz --directory /opt/
sudo mv /opt/clang-11.0.1-r383902-861bdd0cd29d9d66aa4f615519b4b47b03ab21d0/ /opt/clang-11.0.1
sudo chmod -R +rx /opt/clang-11.0.1

echo "Installing GCC"
sudo tar -xf /tmp/gcc.tar.xz --directory /opt/
sudo mv /opt/gcc-arm-8.3-2019.03-x86_64-arm-linux-gnueabihf/ /opt/arm-8.3/
sudo chmod -R +rx /opt/arm-8.3/

echo "Done."
