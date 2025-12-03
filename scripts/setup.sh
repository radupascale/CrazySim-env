#!/bin/bash

# Setup crazyflie-lib
cd
pushd CrazySim/crazyflie-lib-python
git checkout sitl-release
pip install -e .
popd

# Setup cfclient
pushd crazyflie-clients-python
git checkout sitl-release
pip install -e .
popd

# Build the firmware
pushd CrazySim/crazyflie-firmware
git checkout sitl-release
mkdir -p sitl_make/build && cd $_
cmake ..
make all -j8

# add cfclient to PATH
echo 'export PATH="$PATH:~/.local/bin"' >> ~/.bashrc

echo '
function start_sim()
{
    cd ~/CrazySim/crazyflie-firmware

    chmod a+x tools/crazyflie-simulation/simulator_files/gazebo/launch/sitl_singleagent.sh

    bash tools/crazyflie-simulation/simulator_files/gazebo/launch/sitl_singleagent.sh -m x500 -x 0 -y 0
}' >> /home/pxdev/.bashrc

source ~/.bashrc