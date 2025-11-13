# Setup

This repository is used to create a docker container that runs Ubuntu 22.04 and Gazebo Garden.

First of all, clone the CrazySim repository, then [install docker](https://docs.docker.com/engine/install/ubuntu/) if you don't have it on your machine.

```bash

git clone https://github.com/radupascale/CrazySim-px505.git CrazySim --recursive

```

Setup the docker container with the necessary dependencies for CrazySim and install Gazebo Garden (this might take a while).
The container mounts the cloned repository in the volume `/app/data/**CrazySim**`

This steps in `setup.sh` are EPHEMERAL (ie. you have to redo them everytime you start the container). It's annoying, but I don't know how to do it otherwise. I'll look into a way to avoid this later.

```bash

xhost +local:docker
# The build flag is only needed the first time you run the container
docker compose up --build -d

docker compose exec gz-garden-ubuntu /bin/bash

cd /app/data
./scripts/setup.sh

```

After that, you can test that it works by running from one terminal the script that launches Gazebo and the plugin:

```bash

cd /app/data/CrazySim/crazyflie-firmware
bash tools/crazyflie-simulation/simulator_files/gazebo/launch/sitl_singleagent.sh -m crazyflie -x 0 -y 0

```

From another terminal, run:

```bash

cfclient

```

