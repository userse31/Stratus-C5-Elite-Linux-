#!/bin/bash

echo "This script creates the folder \"linux-stratus-c5-elite\" which is the kernel source code for the Stratus C5 Elite. It's a horrific hodge-podge of various things, but hey, it kinda works!"
echo "This script will delete linux-stratus-c5-elite."
read -p "Press enter to continue."

echo "Removing linux-stratus-c5-elite..."
rm -r ./linux-stratus-c5-elite/

echo "Creating linux-stratus-c5-elite..."
cp -r linux-nokia-ant/ linux-stratus-c5-elite/

echo "Applying patches..."
cd linux-stratus-c5-elite
patch -p1 < ../initial_patches/a16s_base_patches.patch
patch -p1 < ../initial_patches/stratus_dev_tree.patch
patch -p1 < ../initial_patches/xingbangda_jd9161z_lcm_driver.patch
patch -p1 < ../initial_patches/exynos_defconfig_remove.patch
cd ..

echo "Done."
