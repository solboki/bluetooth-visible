# bluetooth-visible

Keeps Bluetooth visibility on in Sailfish OS.

After a reboot, Sailfish OS comes back with *Settings > Bluetooth > Visibility*
set to "Off". This small system service turns it back to "On", without a
timeout:

- when the phone starts;
- each time Bluetooth is switched on.

A manual "Off" in Settings is respected until the next Bluetooth power cycle
or reboot.

Tested on Sailfish OS 5.2.0.22.

## Install

As root, from a clone of this repository:

    devel-su sh install.sh

This copies the script to `/usr/local/bin/bluetooth-visible`, installs
`bluetooth-visible.service` in `/etc/systemd/system` and starts it.

## Uninstall

    devel-su sh uninstall.sh

## Note

The phone stays visible to any device scanning nearby. Pairing still needs
your confirmation.

## License

[0BSD](LICENSE): use, copy, modify and distribute freely, no conditions.
