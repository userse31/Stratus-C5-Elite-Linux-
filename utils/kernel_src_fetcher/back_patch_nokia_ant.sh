#!/bin/bash

cd linux-nokia-ant/
patch -p1 < ../initial_patches/a16s_base_patches.patch
patch -p1 < ../initial_patches/stratus_dev_tree.patch
patch -p1 < ../initial_patches/xingbangda_jd9161z_lcm_driver.patch
cd ..
