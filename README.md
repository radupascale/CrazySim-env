# Setup

This repository is used to create a docker container that runs Ubuntu 22.04 and Gazebo Garden.

First of all, clone the CrazySim repository and the `cfclient` repo, then [install docker](https://docs.docker.com/engine/install/ubuntu/) if you don't have it on your machine.

```bash

git clone https://github.com/radupascale/CrazySim-px505.git CrazySim --recursive
git clone https://github.com/radupascale/crazyflie-clients-python-px505.git crazyflie-clients-python

```

Setup the docker container with the necessary dependencies for CrazySim and install Gazebo Garden (this might take a while).
The container mounts the cloned repository in the volume `/home/pxdev/CrazySim`

This steps in `setup.sh` are EPHEMERAL (ie. you have to redo them everytime you start the container). It's annoying, but I don't know how to do it otherwise. I'll look into a way to avoid this later.


## Building the container
```bash
# Setup .env
echo "UID=$(id -u)" > .env
echo "GID=$(id -g)" >> .env

# The build flag is only needed the first time you run the container
docker compose up --build -d

```
## Using the container

```bash

xhost +local:docker

# If the container is not running already
docker compose up -d

docker compose exec gz-garden-ubuntu /bin/bash

# Build the firmware and install cfclient
./scripts/setup.sh

```


# Running the simulation

After the container is running, you can test that it works by running from one terminal the script that launches Gazebo and the plugin:

```bash

# function that runs the sitl_singleagent.sh script
start_sim

```

From another terminal, run:

```bash

cfclient

```

