#!/bin/bash

echo "This script creates two folders: \"linux-nokia-ant\" and \"linux-stratus-c5-elite\"."
echo "This script creates the folder \"linux-nokia-ant\" which is the initital kernel source code I based all of this on."
echo "This will delete linux-nokia-ant and linux-stratus-c5-elite."
read -p "Press enter to continue."

rm f34b871adebfd992293dc385640efeec8aaa92e4.tar.gz
rm -r linux-nokia-ant
rm -r linux-stratus-c5-elite
wget https://github.com/halamix2/linux-nokia-ant/archive/f34b871adebfd992293dc385640efeec8aaa92e4.tar.gz
tar -xf ./f34b871adebfd992293dc385640efeec8aaa92e4.tar.gz
mv linux-nokia-ant-f34b871adebfd992293dc385640efeec8aaa92e4 linux-nokia-ant

echo "Done."
