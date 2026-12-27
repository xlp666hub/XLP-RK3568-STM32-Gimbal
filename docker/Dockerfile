#RK3568 LubanCat SDK build environment
FROM ubuntu:22.04
ARG DEBIAN_FRONTEND=noninteractive

WORKDIR /workspace

# Configure Ubuntu package mirrors
RUN sed -i -E 's#http://(archive|security)\.ubuntu\.com/ubuntu#http://mirrors.tuna.tsinghua.edu.cn/ubuntu#g' /etc/apt/sources.list

# Basic build tools
RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    curl \
    wget \
    ca-certificates \
    cmake \
    bc \
    bison \
    flex \
    gawk \
    && rm -rf /var/lib/apt/lists/*

# Linux kernel and U-Boot build dependencies
RUN apt-get update && apt-get install -y \
    libssl-dev \
    libelf-dev \
    libncurses-dev \
    libgmp-dev \
    libmpc-dev \
    device-tree-compiler \
    u-boot-tools \
    liblz4-tool \
    python-is-python3 \
    python3-pyelftools \
    && rm -rf /var/lib/apt/lists/*

# Debian 12 rootfs build tools
COPY sdk/debian12/ubuntu-build-service/packages/*.deb /tmp/debian-tools/

RUN dpkg -i /tmp/debian-tools/*.deb \
    && rm -rf /tmp/debian-tools

# ARM64 rootfs build support
RUN apt-get update && apt-get install -y \
    qemu-user-static \
    binfmt-support \
    sudo \
    fakeroot \
    cpio \
    rsync \
    && rm -rf /var/lib/apt/lists/*

# Additional Rockchip SDK build dependencies
RUN apt-get update && apt-get install -y \
    openssh-client \
    expect \
    tcl-expect-dev \
    patchelf \
    chrpath \
    texinfo \
    diffstat \
    gcc-multilib \
    g++-multilib \
    unzip \
    libgucharmap-2-90-dev \
    bzip2 \
    expat \
    gpgv2 \
    cpp-aarch64-linux-gnu \
    python3-pip \
    python2 \
    dpkg-dev \
    kmod \
    bsdextrautils \
    && rm -rf /var/lib/apt/lists/*

# Create development user
ARG USERNAME=developer
ARG USER_UID=1000
ARG USER_GID=1000

RUN groupadd --gid ${USER_GID} ${USERNAME} \
    && useradd --uid ${USER_UID} \
               --gid ${USER_GID} \
               --create-home \
               --shell /bin/bash \
               ${USERNAME}

# Allow passwordless sudo for SDK building
RUN echo "${USERNAME} ALL=(root) NOPASSWD: ALL" \
    > /etc/sudoers.d/sdk-developer \
    && chmod 0440 /etc/sudoers.d/sdk-developer \
    && visudo -cf /etc/sudoers.d/sdk-developer

USER ${USERNAME}
