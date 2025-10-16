FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    cmake \
    git \
    wget \
    curl \
    vim \
    libgl1-mesa-dev \
    libx11-xcb1 \
    libxcb1 \
    libxcb-glx0 \
    libxcb-keysyms1 \
    libxcb-image0 \
    libxcb-shm0 \
    libxcb-icccm4 \
    libxcb-sync1 \
    libxcb-xfixes0 \
    libxcb-shape0 \
    libxcb-randr0 \
    libxcb-render-util0 \
    libxcb-render0 \
    libxcb-xinerama0 \
    libxcb-xkb1 \
    libx11-dev \
    libxkbcommon-x11-0 \
    qt6-base-dev \
    qt6-declarative-dev \
    qt6-webengine-dev \
    qt6-webengine-dev-tools \
    libqt6opengl6-dev \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

CMD ["/bin/bash"]

