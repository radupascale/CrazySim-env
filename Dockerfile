FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Dependencies for CrazySim
RUN apt-get update && apt-get install -y \
    git \
    libxcb-xinerama0 \
    libxcb-cursor0 \
    libxkbcommon-x11-0 \
    libfontconfig1 \
    libgl1-mesa-glx \
    python-is-python3 \
    pip \
    cmake \
    build-essential

RUN pip install Jinja2

# Install Gazebo Garden
RUN apt-get update && apt-get install -y \
    wget \
    gnupg \
    lsb-release \
    curl \
    && rm -rf /var/lib/apt/lists/*
RUN curl https://packages.osrfoundation.org/gazebo.gpg --output /usr/share/keyrings/pkgs-osrf-archive-keyring.gpg
RUN echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/pkgs-osrf-archive-keyring.gpg] http://packages.osrfoundation.org/gazebo/ubuntu-stable $(lsb_release -cs) main" | tee /etc/apt/sources.list.d/gazebo-stable.list > /dev/null
RUN apt-get update
RUN apt-get install -y gz-garden

RUN apt-get update && apt-get install -y nano vim
# Avoid running as sudo
ARG UID=1000
ARG GID=1000
RUN groupadd -g $GID pxdev && \
    useradd -u $UID -g $GID -m -s /bin/bash pxdev

USER pxdev
WORKDIR /home/pxdev

CMD ["bash"]
