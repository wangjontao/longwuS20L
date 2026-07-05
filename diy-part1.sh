#!/bin/bash
set -e

# Add PassWall / PassWall2 feeds
add_feed() {
  local line="$1"
  local key="$2"
  grep -q "$key" feeds.conf.default || echo "$line" >> feeds.conf.default
}

add_feed "src-git passwall_packages https://github.com/xiaorouji/openwrt-passwall-packages.git;main" "openwrt-passwall-packages"
add_feed "src-git passwall https://github.com/xiaorouji/openwrt-passwall.git;main" "openwrt-passwall.git"
add_feed "src-git passwall2 https://github.com/xiaorouji/openwrt-passwall2.git;main" "openwrt-passwall2.git"

# Keep Lean helloworld feed, useful for many proxy dependencies.
add_feed "src-git helloworld https://github.com/fw876/helloworld.git" "fw876/helloworld"

# OpenClash: clone official project and keep only luci-app-openclash package.
rm -rf package/luci-app-openclash package/OpenClash
mkdir -p package
if git clone --depth 1 https://github.com/vernesong/OpenClash.git package/OpenClash; then
  cp -a package/OpenClash/luci-app-openclash package/luci-app-openclash
  rm -rf package/OpenClash
fi

# HomeProxy. If this repository changes later, replace this line with your preferred homeproxy package source.
rm -rf package/luci-app-homeproxy
git clone --depth 1 https://github.com/douglarek/luci-app-homeproxy.git package/luci-app-homeproxy

# NPS server package and LuCI app.
rm -rf package/nps-openwrt
git clone --depth 1 https://github.com/djylb/nps-openwrt.git package/nps-openwrt
