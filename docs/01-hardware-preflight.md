# 01 — Hardware and preparation

[← Overview](00-overview.md) · [Next: install Ubuntu →](02-install-ubuntu.md)

## 1. Check the laptop

Recommended for a comfortable first build:

| Part | Recommendation |
|---|---|
| CPU | 64-bit x86 processor |
| RAM | 4 GB or more recommended |
| Storage | 20 GB free recommended; SSD preferred |
| Network | Ethernet or working Wi-Fi |
| Power | Reliable charger and battery/power source |
| Cooling | Working fan and unobstructed vents |

CloudPanel's published minimum is lower (one CPU core, 2 GB RAM and 10 GB disk), but a machine at the minimum may feel constrained. Check the [official requirements](https://www.cloudpanel.io/docs/v2/requirements/).

## 2. Back up your data

> [!CAUTION]
> Installing Ubuntu can erase the selected drive. Copy every important file somewhere else, then verify that the backup opens. Do not rely on a backup you have not checked.

Also make sure you have permission to erase and repurpose the laptop, a working charger, and access to your router's admin interface if you need a DHCP reservation.

## 3. Download Ubuntu Server

**Where:** your Windows PC.

1. Open the [Ubuntu Server download page](https://ubuntu.com/download/server).
2. Download the current Ubuntu Server 24.04 LTS ISO.
3. If Ubuntu publishes a checksum file alongside the ISO, compare the downloaded ISO's SHA-256 with the official value before writing it to USB.

PowerShell checksum example:

~~~powershell
Get-FileHash .\ubuntu-24.04-live-server-amd64.iso -Algorithm SHA256
~~~

Replace the filename with the ISO you actually downloaded. Compare the displayed hash with the official checksum for that exact ISO file.

## 4. Create the USB installer

**Where:** your Windows PC.

1. Insert an 8 GB or larger USB drive.
2. Download [Rufus](https://rufus.ie/) from its official website.
3. Select the Ubuntu ISO.
4. Select the correct USB drive.
5. Use the recommended settings for the target laptop's UEFI/BIOS.
6. Start writing the image.

> [!WARNING]
> Rufus will erase the selected USB drive. Check the drive letter and capacity before you start.

If the laptop is old and only supports legacy BIOS, choose settings appropriate for that hardware. Do not blindly change firmware modes on a machine that already has another operating system you need.

## 5. Prepare the server laptop

- Connect the charger.
- Connect Ethernet if available.
- Plug in the installer USB.
- Open the boot menu (the key varies by manufacturer; common keys include F9, F12, Esc or F10).
- Select the USB device.

If the USB does not appear, check the laptop manufacturer's boot-menu instructions. Secure Boot support depends on the hardware and Ubuntu image; do not disable security features unless you have a specific compatibility reason.

## What comes next?

The next guide walks through the Ubuntu Server installer. The storage-selection screen is the most important part: verify the target drive before confirming any destructive changes.

[Next: install Ubuntu Server →](02-install-ubuntu.md)