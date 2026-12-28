# 00 — Project overview

> **Outcome:** turn a spare laptop into a small Linux web server, deploy a static website with CloudPanel, and publish it through Cloudflare Tunnel.

[← Back to README](../README.md) · [Next: hardware preparation →](01-hardware-preflight.md)

## What is a server?

A server is a computer or program that provides a service to other devices. A laptop can act as a server. The important difference is its role: instead of mainly consuming services, it waits for requests and responds to them.

In this project:

- **Server:** your old laptop running Ubuntu Server.
- **Client:** a phone or computer visiting your website.
- **SSH:** an encrypted way to control the server remotely.
- **Control panel:** a web interface for managing hosted websites.
- **Tunnel:** an outbound connection that lets Cloudflare route public requests to a private service.

## What we are building

1. Install Ubuntu Server 24.04 LTS on a spare laptop.
2. Update it and identify its local network address.
3. Connect to it using OpenSSH from Windows or Termius.
4. Install CloudPanel on the clean server.
5. Create a Static HTML site and upload this repository's example website.
6. Configure HTTPS at the origin and publish the site through Cloudflare Tunnel.
7. Optionally use Tailscale for private administration.

See [the architecture diagram](../assets/architecture.svg).

## Why these tools?

| Tool | Job | Required? |
|---|---|---|
| Ubuntu Server 24.04 LTS | Operating system | Yes |
| OpenSSH | Remote administration | Yes |
| Termius | Graphical SSH client | No — Windows Terminal also works |
| CloudPanel | Hosting control panel | Yes for this guide |
| Cloudflare Tunnel | Public access without inbound router ports | Yes for the public demo |
| Tailscale | Private access from your own devices | Optional |

## Costs and limitations

The software in this walkthrough has free editions or free plans, but the project is not guaranteed to cost nothing.

- A custom domain is normally paid.
- The laptop consumes electricity.
- Your internet connection and upload bandwidth matter.
- A replacement SSD, charger or USB drive may cost money.
- Free service plans have limits and terms that can change. Check the provider's current pricing before publishing.

This is a learning and personal-project setup, not a promise of enterprise uptime. If the laptop shuts down, loses power, overheats, or loses internet access, the website becomes unavailable.

## Why Ubuntu Server 24.04 LTS?

This guide pins one release so that screenshots and commands remain consistent. CloudPanel lists Ubuntu 24.04 among its supported systems and its manual installation guide includes Ubuntu 24.04. Check the official requirements and installer guide before following the installation steps, because supported releases can change.

- [CloudPanel requirements](https://www.cloudpanel.io/docs/v2/requirements/)
- [CloudPanel manual installation](https://www.cloudpanel.io/docs/v2/getting-started/other/)

## Placeholders used in this guide

| Placeholder | Replace with |
|---|---|
| <code>SERVER_IP</code> | The server's current private/LAN IP, e.g. <code>192.168.1.50</code> |
| <code>SERVER_USER</code> | The Ubuntu user created during installation |
| <code>YOUR_DOMAIN</code> | A domain you control, e.g. <code>example.com</code> |
| <code>YOUR_SUBDOMAIN</code> | A hostname you choose, e.g. <code>home.example.com</code> |
| <code>SITE_USER</code> | The site-specific user CloudPanel creates |
| <code>SITE_ROOT</code> | The actual document root shown or confirmed for your site |

Do not copy placeholders literally.

## Before you begin

- Back up files from the laptop. Ubuntu installation can erase the selected disk.
- Use a laptop you own or have permission to repurpose.
- Have a second computer available for SSH and file upload.
- Prefer Ethernet for initial setup.
- Keep the server ventilated and connected to reliable power.
- Use a domain you control for the custom-hostname Tunnel stage.

## Project safety model

The public route should expose **only the website**. Do not publish the CloudPanel administrator interface or SSH over the public hostname.

The intended layout is:
- Cloudflare Tunnel → website origin on the laptop.
- SSH → local network, or private Tailscale network.
- CloudPanel admin UI → local network, or private Tailscale network.

## Completion checklist

- [ ] Ubuntu boots successfully.
- [ ] The server has internet access.
- [ ] SSH works from a second device.
- [ ] CloudPanel is installed on a clean supported OS.
- [ ] The sample website loads from the local network.
- [ ] Cloudflare Tunnel is Healthy.
- [ ] Public HTTPS works from mobile data.
- [ ] SSH and CloudPanel administration remain private.
- [ ] You have a backup plan.

[Next: hardware & preparation →](01-hardware-preflight.md)