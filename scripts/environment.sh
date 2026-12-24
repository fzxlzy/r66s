
#!/bin/bash
set -euo pipefail

# =========================================================
# OpenWrt Build Environment
# Ubuntu 22.04 LTS
# Target: FastRhino R66S / Rockchip ARM64
# =========================================================

export DEBIAN_FRONTEND=noninteractive

echo "===== 初始化 OpenWrt 编译环境 ====="

sudo apt-get update -qq

# =========================================================
# 基础编译工具
# =========================================================

sudo apt-get install -y --no-install-recommends \
    build-essential \
    clang \
    flex \
    bison \
    gawk \
    gcc-multilib \
    g++-multilib \
    gettext \
    autoconf \
    automake \
    autopoint \
    libtool \
    cmake \
    ninja-build \
    pkgconf \
    texinfo \
    patch

# =========================================================
# 系统开发库
# =========================================================

sudo apt-get install -y --no-install-recommends \
    libncurses-dev \
    libssl-dev \
    zlib1g-dev \
    libelf-dev \
    libglib2.0-dev \
    libzstd-dev \
    libfuse-dev

# =========================================================
# Python 环境
# =========================================================

sudo apt-get install -y --no-install-recommends \
    python3 \
    python3-dev \
    python3-setuptools \
    python3-distutils \
    python3-pyelftools \
    python3-venv

# =========================================================
# 源码管理 / 下载工具
# =========================================================

sudo apt-get install -y --no-install-recommends \
    git \
    subversion \
    wget \
    curl \
    rsync \
    ca-certificates \
    ccache

# =========================================================
# 压缩 / 文件处理工具
# =========================================================

sudo apt-get install -y --no-install-recommends \
    file \
    unzip \
    zip \
    xz-utils \
    bzip2 \
    gzip \
    zstd \
    cpio \
    tar \
    jq \
    xsltproc \
    swig

# =========================================================
# 固件 / 镜像构建工具
# =========================================================

sudo apt-get install -y --no-install-recommends \
    device-tree-compiler \
    genisoimage \
    qemu-utils

# =========================================================
# 清理 APT 缓存
# =========================================================

sudo apt-get clean

# =========================================================
# 检查编译环境
# =========================================================

echo "===== 编译工具版本 ====="

gcc --version | sed -n '1p'
g++ --version | sed -n '1p'
clang --version | sed -n '1p'
make --version | sed -n '1p'
python3 --version
git --version
cmake --version | sed -n '1p'
ccache --version | sed -n '1p'

echo "===== 检查关键编译工具 ====="

for tool in \
    gcc \
    g++ \
    make \
    clang \
    python3 \
    git \
    wget \
    curl \
    rsync \
    ccache \
    bison \
    flex \
    gawk \
    patch \
    unzip \
    zstd
do
    if command -v "$tool" >/dev/null 2>&1; then
        echo "[PASS] $tool"
    else
        echo "[FAIL] $tool not found"
        exit 1
    fi
done

echo "===== 当前磁盘空间 ====="
df -h

echo "===== OpenWrt 编译环境初始化完成 ====="
