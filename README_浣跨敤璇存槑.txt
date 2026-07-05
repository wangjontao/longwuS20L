LongWu S20L MT7986 GitHub Actions 编译包

使用方法：
1. 解压本压缩包。
2. 将里面的 .github、files、.config、diy-part1.sh、diy-part2.sh 覆盖到你的 GitHub 仓库根目录。
3. 进入 GitHub Actions，运行 “Build LongWu S20L OpenWrt”。
4. 编译成功后在 Artifacts 或 Releases 下载固件。

默认配置：
- 管理地址：192.168.9.1
- root 密码：password
- 2.4G WiFi：A_2.4G
- 5G WiFi：A_5G
- WiFi 密码：a1111111

集成插件：
- luci-app-passwall
- luci-app-passwall2
- luci-app-homeproxy
- luci-app-openclash
- luci-app-nps / nps

MT7986 说明：
当前 .config 使用：
CONFIG_TARGET_mediatek_filogic_DEVICE_mediatek_mt7986a-rfb=y

如果你的源码里有龙物 S20L 专用 profile，比如 longwu_s20l、longwu_s20l-emmc、s20l 等，需要把 .config 里的 mediatek_mt7986a-rfb 改成真实 profile。
如果 GitHub Actions 报 profile not selected 或 target not found，说明当前源码没有这个 profile，需要先补 S20L 的 DTS / image profile。
