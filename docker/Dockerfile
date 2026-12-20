#RK3568 LubanCat SDK build environment
FROM ubuntu:22.04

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
