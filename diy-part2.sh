#!/bin/bash
set -e

# Default LAN IP and hostname at build-time.
sed -i 's/192.168.1.1/192.168.9.1/g' package/base-files/files/bin/config_generate || true
sed -i 's/OpenWrt/LongWu-S20L/g' package/base-files/files/bin/config_generate || true

# OpenClash po2lmo helper, required by many OpenClash compile guides.
if [ -d package/luci-app-openclash/tools/po2lmo ]; then
  pushd package/luci-app-openclash/tools/po2lmo
  make
  sudo make install
  popd
fi

# Avoid dnsmasq / dnsmasq-full conflicts when OpenClash is selected.
./scripts/feeds install -f dnsmasq-full || true
