#!/bin/bash

echo "This will uninstall Clang 11.0.1 and gcc-arm-8.3 which is assumed to be located at /opt/clang-11.0.1 and /opt/arm-8.3 respectively."
echo "This requires root."
read -p "Press enter to continue."

echo "Uninistalling Clang..."
sudo rm -r /opt/clang-11.0.1/

echo "Uninstalling GCC"
sudo rm -r /opt/arm-8.3/

echo "Done."
