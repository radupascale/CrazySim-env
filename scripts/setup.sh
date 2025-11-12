#!/bin/bash

# Setup crazyflie-lib
cd /app/data
pushd CrazySim/crazyflie-lib-python
git checkout sitl-release
pip install -e .
popd

# Setup cfclient
git clone https://github.com/radupascale/crazyflie-clients-python-px505.git crazyflie-clients-python
pushd crazyflie-clients-python
git checkout sitl-release
pip install -e .
popd

# Build the firmware
pushd CrazySim/crazyflie-firmware
git config --global --add safe.directory /app/data/CrazySim/crazyflie-firmware
git checkout sitl-release
mkdir -p sitl_make/build && cd $_
cmake ..
make all -j8