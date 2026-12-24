
#!/usr/bin/env bash
set -euo pipefail

# =========================================================
# OpenWrt CI Disk Cleanup
# Ubuntu 22.04 / GitHub Actions
# FastRhino R66S
# =========================================================

echo "===== OpenWrt 编译环境磁盘清理 ====="

echo "===== 清理前磁盘空间 ====="
df -hT

# =========================================================
# 清理不需要的大型开发环境
# =========================================================

CLEAN_DIRS=(
    "/usr/share/dotnet"
    "/usr/local/graalvm"
    "/usr/local/.ghcup"
    "/usr/local/share/powershell"
    "/usr/local/share/chromium"
    "/usr/local/lib/android"
    "/opt/ghc"
)

for dir in "${CLEAN_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        echo "[CLEAN] $dir"
        sudo rm -rf -- "$dir"
    else
        echo "[SKIP] $dir"
    fi
done

# =========================================================
# 清理 Docker 未使用资源
# =========================================================

if command -v docker >/dev/null 2>&1; then
    echo "===== 清理 Docker 未使用资源 ====="

    docker container prune -f || true
    docker image prune -a -f || true
    docker builder prune -a -f || true
fi

# =========================================================
# 清理 APT 下载缓存
# =========================================================

echo "===== 清理 APT 缓存 ====="

sudo apt-get clean

# =========================================================
# 保留以下编译环境
# =========================================================
#
# GCC / G++
# LLVM / Clang
# Python
# Node.js
# Go
# Rust
# Git
# CMake
# GitHub Actions Runtime
# OpenWrt Build Cache
#
# 不执行 apt autoremove
# 不删除 /opt/hostedtoolcache
# 不删除 OpenWrt 下载缓存
# 不删除 ccache
# =========================================================

echo "===== 清理后磁盘空间 ====="

df -hT

echo "===== 磁盘清理完成 ====="
