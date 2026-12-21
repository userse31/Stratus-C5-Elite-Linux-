#!/bin/bash

echo "This script checks the differences between linux-nokia-ant and linux-stratus-c5-elite and creates .patch files which get stored into new_patches."
echo "It is recommended to run \"make clean\" and \"make mrproper\" inside linux-stratus-c5-elite."
echo "The contents of new_patches will be wiped."
read -p "Press enter to continue."

rm ./new_patches/*.patch

diff -urN ./linux-nokia-ant/ ./linux-stratus-c5-elite/ > ./new_patches/new_patch.patch
