# 03 — First boot and network setup

[← Install Ubuntu](02-install-ubuntu.md) · [Next: SSH & Termius →](04-ssh-and-termius.md)

> **Run the commands in this guide on the Ubuntu server**, either at its keyboard or through an existing terminal session.

## 1. Update Ubuntu

~~~bash
sudo apt update
sudo apt full-upgrade
~~~

- <code>apt update</code> refreshes the package index.
- <code>apt full-upgrade</code> installs available updates and handles dependency changes.

Read the proposed package changes before accepting. A kernel update may require a reboot.

## 2. Inspect the server

Run these read-only commands:

~~~bash
hostnamectl
lsb_release -a
free -h
df -h
~~~

They show the host name, OS version, memory and disk usage.

## 3. Find the local IP address

~~~bash
hostname -I
ip -brief address
ip route
~~~

Look for the private address assigned to your active network interface. Common home LAN ranges include:
- <code>192.168.x.x</code>
- <code>10.x.x.x</code>
- <code>172.16.x.x</code> through <code>172.31.x.x</code>

Example only: <code>192.168.1.50</code>.

Do not publish your real home IP address in a screenshot, video, public comment or GitHub issue.

## 4. Reserve the address in your router (recommended)

A DHCP reservation tells the router to give the laptop the same local IP address in future.

1. Open your router's admin page from your home network.
2. Find LAN, DHCP or address reservation settings.
3. Identify the laptop by its hostname or network MAC address.
4. Reserve the current address for that device.
5. Save and reconnect the laptop if the router requires it.

Router interfaces differ. Follow your router manufacturer's instructions. A DHCP reservation is generally easier to maintain than manually editing Ubuntu's Netplan configuration.

## 5. Reboot if needed

If updates installed a new kernel or requested a restart:

~~~bash
sudo reboot
~~~

Reconnect after the laptop boots.

## 6. Keep the laptop awake

For a small home server, the machine must stay on while visitors use the website.

- Keep the charger connected.
- Keep the vents clear.
- Prefer leaving the lid open unless you have verified safe cooling and lid behavior.
- Check the laptop firmware's battery and thermal settings.
- Do not disable thermal protections.

Do not run a generic command that masks every sleep target unless you understand the effect. If you need lid-close behavior changed, review Ubuntu's current logind documentation and test it locally before relying on it.

## Verification checklist

- [ ] <code>apt update</code> completes without errors.
- [ ] You can see the Ubuntu version.
- [ ] Memory and disk look sufficient.
- [ ] The server has a LAN address.
- [ ] The server can reach the internet.
- [ ] You know how to find the server again.

[Next: SSH & Termius →](04-ssh-and-termius.md)