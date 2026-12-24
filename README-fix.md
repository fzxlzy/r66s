# R66S v25.12.4 编译修复包

从 fzxlzy/r66s 当前实际文件生成，未提交或推送。解压到现有仓库根目录，覆盖以下三个文件。
- configs/rockchip.txt
- configs/packages.txt
- .github/workflows/build-rockchip.yml

其余脚本保持原样。本包修复官方设备名称及 Nikki feed 两个 Mihomo 变体互斥导致的 Kconfig 循环；仅在 CI 临时 checkout 排除 alpha，保留 meta v1.19.35。三方 feed 固定为失败日志中相同的版本；官方 feeds 已由 tag 固定。PassWall2 使用自身真实的 Nftables 配置符号。缺失的五个可选 LuCI 界面暂时关闭，ZeroTier 核心保留。Nikki 和 PassWall2 不同时启用透明代理。

## 来源
- https://github.com/openwrt/openwrt/blob/v25.12.4/target/linux/rockchip/image/armv8.mk
- https://github.com/openwrt/openwrt/blob/v25.12.4/scripts/package-metadata.pl
- https://github.com/nikkinikki-org/OpenWrt-nikki/blob/2f47af550bc2562f103b4966f494e456b0e0b931/mihomo-meta/Makefile
- https://github.com/nikkinikki-org/OpenWrt-nikki/blob/2f47af550bc2562f103b4966f494e456b0e0b931/mihomo-alpha/Makefile
- https://github.com/nikkinikki-org/OpenWrt-nikki/blob/2f47af550bc2562f103b4966f494e456b0e0b931/nikki/Makefile
- https://github.com/Openwrt-Passwall/openwrt-passwall2/blob/54856294f61fae9bf7e8ae16d43db79a7cb5bd40/luci-app-passwall2/Makefile

## 验证范围
基于源码检查并进行 YAML/Bash 静态语法验证；未运行 GitHub Actions、完整 defconfig 或编译/刷机。首次手动触发 workflow，确认所有核心配置通过且不存在 recursive dependency detected，之后才编译与发布。保留旧固件备份；从 LEDE 迁移建议全新刷机，不保留旧 firewall3 配置。
