#!/bin/bash
set -e
set -o pipefail

# 创建 OpenClash 核心目录（若不存在则自动创建）
mkdir -p files/etc/openclash/core
mkdir -p files/etc/config

# 根据平台设置 core 架构
case "${platform:-}" in
    rockchip|rk3399|rk3568|rk3576|armv8)
        core="arm64"
        ;;
    x86_64)
        core="amd64"
        ;;
    *)
        echo "Unsupported platform: ${platform:-unset}, skip mihomo core preset."
        exit 0
        ;;
esac

# 内核类型，默认 meta
mihomo_core="${mihomo_core:-meta}"
case "$mihomo_core" in
    smart)
        SUBDIR="smart"
        ;;
    meta|*)
        SUBDIR="meta"
        ;;
esac

# 下载链接
CLASH_META_URL="https://raw.githubusercontent.com/vernesong/OpenClash/core/master/${SUBDIR}/clash-linux-${core}.tar.gz"
echo "platform=${platform:-unset}"
echo "core=${core}"
echo "mihomo_core=${mihomo_core}"
echo "SUBDIR=${SUBDIR}"

# 下载并解压 Clash Meta 内核，输出为 clash_meta 可执行文件
wget -qO- "${CLASH_META_URL}" | tar -xzO > files/etc/openclash/core/clash_meta

# 检查 Clash Meta 内核是否下载成功
if [ ! -s files/etc/openclash/core/clash_meta ]; then
    echo "Error: clash_meta download failed."
    exit 1
fi

# 权限设置
chmod 0755 files/etc/openclash/core/clash_meta
echo "mihomo core preset done."
ls -lh files/etc/openclash/core/clash_meta
