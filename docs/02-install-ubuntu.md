# 02 — Install Ubuntu Server 24.04 LTS

[← Hardware preparation](01-hardware-preflight.md) · [Next: first boot & networking →](03-first-boot-network.md)

This guide uses the Ubuntu Server 24.04 LTS installer. The exact screen wording can vary slightly between point releases.

## 1. Boot the USB installer

1. Start the laptop using the USB boot option.
2. Choose the Ubuntu Server installation entry.
3. Select language and keyboard layout.
4. Continue through the installer.

Official reference: [Ubuntu Server installation](https://ubuntu.com/server/docs/tutorial/basic-installation/).

## 2. Network configuration

If Ethernet is connected and DHCP is enabled on your router, Ubuntu will usually receive an address automatically.

For Wi-Fi, select the network and enter its password if the installer offers Wi-Fi setup. You can also configure Wi-Fi after installation.

Do not set a random static IP. We will identify the address after first boot and, ideally, reserve it in the router's DHCP settings.

## 3. Storage configuration — read carefully

For this learning build, a clean installation is simplest.

1. Choose the guided storage option only after confirming the correct target disk.
2. Review the proposed disk layout.
3. Confirm that the target is the laptop's intended internal drive.
4. Proceed only when you are certain you have backed up anything important.

> [!CAUTION]
> This step can overwrite existing partitions and files. If you are unsure which disk is selected, stop and identify it before continuing.

## 4. Create your administrator user

Create:
- A server name, for example <code>home-server</code>.
- A normal username, for example <code>prince</code>.
- A strong, unique password.

Ubuntu Server normally creates a user with administrative <code>sudo</code> privileges. Do not use a weak password just because the server is at home.

The guide refers to this account as <code>SERVER_USER</code>.

## 5. Install OpenSSH Server

When the installer offers the option to install OpenSSH Server, select it. This lets you connect from another device after installation.

If you miss this option, you can install OpenSSH after first boot using [the SSH guide](04-ssh-and-termius.md).

Do not import random SSH keys from unknown sources.

## 6. Finish installation

1. Review the summary.
2. Confirm installation.
3. Wait for it to finish.
4. Remove the USB when the installer requests it.
5. Reboot.
6. Log in using the username and password you created.

## 7. First login

You should arrive at a terminal prompt. That is normal — Ubuntu Server does not need a desktop environment for this project.

Do not worry if the screen looks unfamiliar. The next step updates the system and identifies its network address.

## If the laptop does not boot

- Reopen the boot menu and choose the USB explicitly.
- Check whether the ISO was written successfully.
- Verify the ISO checksum.
- Try another USB port.
- Check the laptop manufacturer's UEFI/BIOS documentation.

[Next: first boot & network →](03-first-boot-network.md)