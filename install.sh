#!/bin/sh
# Run as root: devel-su sh install.sh
set -e
cd "$(dirname "$0")"
install -D -m 755 bluetooth-visible /usr/local/bin/bluetooth-visible
install -D -m 644 bluetooth-visible.service /etc/systemd/system/bluetooth-visible.service
systemctl daemon-reload
systemctl enable --now bluetooth-visible.service
systemctl --no-pager status bluetooth-visible.service | head -8
