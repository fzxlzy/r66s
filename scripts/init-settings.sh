
#!/bin/bash
set -euo pipefail

# =========================================================
# FastRhino R66S - OpenWrt 初始化配置
# 适用于官方 OpenWrt
# 使用 UCI Defaults，不修改上游源码
# =========================================================

cd /workdir/openwrt

echo "===== 初始化 R66S 固件默认配置 ====="

mkdir -p files/etc/uci-defaults

cat > files/etc/uci-defaults/99-r66s-settings <<'EOF'
#!/bin/sh
set -e

# =========================================================
# 系统主机名
# =========================================================

uci set system.@system[0].hostname='OpenWrt-R66S'

# =========================================================
# 系统时区
# =========================================================

uci set system.@system[0].timezone='CST-8'
uci set system.@system[0].zonename='Asia/Shanghai'

# =========================================================
# NTP 时间同步
# =========================================================

uci -q delete system.ntp.server || true

uci add_list system.ntp.server='ntp.aliyun.com'
uci add_list system.ntp.server='cn.pool.ntp.org'
uci add_list system.ntp.server='time1.cloud.tencent.com'
uci add_list system.ntp.server='time.ustc.edu.cn'

uci set system.ntp.enabled='1'
uci set system.ntp.enable_server='0'

# =========================================================
# 保存系统配置
# =========================================================

uci commit system

# =========================================================
# 保持官方默认网络配置
# LAN IP: 192.168.1.1
#
# 不修改 LAN/WAN 接口
# 不修改 DHCP
# 不修改 firewall4
# 不修改 DNS
# 不修改 APK 软件源
# =========================================================

exit 0
EOF

chmod 0755 files/etc/uci-defaults/99-r66s-settings

# 检查脚本语法
sh -n files/etc/uci-defaults/99-r66s-settings

echo "[PASS] 默认主机名：OpenWrt-R66S"
echo "[PASS] 默认时区：Asia/Shanghai"
echo "[PASS] NTP 时间同步配置"
echo "[PASS] 保留官方默认网络配置"
echo "[PASS] 保留官方 firewall4 配置"
echo "[PASS] 保留官方 APK 软件源"
echo "[PASS] UCI Defaults 脚本语法检查通过"

echo "===== init-settings executed successfully ====="
