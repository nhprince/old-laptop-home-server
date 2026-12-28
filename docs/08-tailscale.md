# 08 — Optional: private remote access with Tailscale

[← Cloudflare Tunnel](07-cloudflare-tunnel.md) · [Next: security & maintenance →](09-security-maintenance.md)

Cloudflare Tunnel makes the **website** public. Tailscale solves a different problem: it lets your own devices reach each other privately.

You do not need Tailscale to publish the website.

Official docs: [Install Tailscale on Linux](https://tailscale.com/docs/install/linux).

## 1. Install Tailscale on Ubuntu

**Where:** Ubuntu server, through your existing LAN SSH session.

The official Tailscale quick-install script for mainstream Linux distributions is:

~~~bash
curl -fsSL https://tailscale.com/install.sh | sh
~~~

This downloads and runs the vendor's install script. Read the official installation page first if you prefer package-by-package installation.

## 2. Join your Tailnet

**Where:** Ubuntu server.

~~~bash
sudo tailscale up
~~~

Open the authentication URL printed in the terminal and sign in to the Tailscale account you control. Approve the device.

Show the assigned Tailscale IPv4 address:

~~~bash
tailscale ip -4
~~~

## 3. Install Tailscale on your admin device

Install the official Tailscale client on your Windows PC or phone and sign in to the same Tailnet.

Official downloads: https://tailscale.com/download

## 4. Connect privately over SSH

**Where:** Windows PowerShell.

~~~powershell
ssh SERVER_USER@TAILSCALE_IP
~~~

Replace the placeholders with your Ubuntu username and the Tailscale IP printed on the server.

You can also enter the Tailscale IP into Termius as a separate host entry.

## 5. Access CloudPanel privately

If CloudPanel is listening on port 8443 and the host firewall permits the connection from the Tailnet, you can reach:

~~~text
https://TAILSCALE_IP:8443
~~~

Use this only for private administration. Do not create a public Cloudflare Tunnel route for the CloudPanel dashboard.

## Security notes

- Enable multi-factor authentication on the Tailscale account.
- Review which devices are members of your Tailnet.
- Keep device access rules as restrictive as practical.
- Do not share an authentication link or device approval code.
- Do not enable Tailscale SSH or change SSH policy unless you understand its effect on the server's normal OpenSSH access.

[Next: security & maintenance →](09-security-maintenance.md)