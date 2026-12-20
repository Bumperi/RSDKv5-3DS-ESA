#!/bin/bash
set -ex

echo "## Cloning repos"
git clone --recursive https://github.com/Bumperi/Sonic-Mania-Decomp-Extra-Slot-Amy.git
git clone --recursive https://github.com/Bumperi/RSDKv5-3DS-Extra-Slot-Amy.git Sonic-Mania-Decomp-Extra-Slot-Amy/dependencies/v5_3DS

echo "## Switching to 3ds-main branch"
cd Sonic-Mania-Decomp-Extra-Slot-Amy/dependencies/v5_3DS
git checkout 3ds-main
cd ../../

echo "## Creating build directory"
mkdir -p build
cd build

echo "## Building"
cmake .. -DCMAKE_TOOLCHAIN_FILE=/opt/devkitpro/cmake/3DS.cmake -DRSDK_PATH="dependencies/v5_3DS" -DRETRO_REVISION=2 -DGAME_STATIC=ON
make -j$(nproc)

echo "## Done building 3DSX, build is in $(pwd)/dependencies/v5_3DS/RetroEngine.3dsx"

echo "## Now building CIA from ELF"
export ELF_PATH=$(pwd)/dependencies/v5_3DS/RSDKv5.elf
cd ../dependencies/v5_3DS/3ds
./build_cia.sh $ELF_PATH
echo "## Done! CIA is in $(pwd)/out/"
