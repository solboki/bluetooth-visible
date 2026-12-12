#!/bin/sh
# Run as root: devel-su sh uninstall.sh
systemctl disable --now bluetooth-visible.service
rm -f /etc/systemd/system/bluetooth-visible.service /usr/local/bin/bluetooth-visible
systemctl daemon-reload
