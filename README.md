<!--
  Old Laptop → Home Server
  Minimal, beginner-first project documentation.
-->

<p align="center">
  <img src="assets/hero.svg" alt="Old Laptop, New Server — turn a spare laptop into a home web server" width="100%">
</p>

<h1 align="center">Old Laptop. New Server.</h1>

<p align="center">
  A practical, beginner-friendly guide to turning a spare laptop into a Linux home server,
  hosting a website with CloudPanel, and publishing it through Cloudflare Tunnel.
</p>

<p align="center">
  <a href="#the-finished-build"><strong>See what you'll build</strong></a>
  &nbsp;·&nbsp;
  <a href="#start-here"><strong>Start the guide</strong></a>
  &nbsp;·&nbsp;
  <a href="docs/10-troubleshooting.md"><strong>Fix a problem</strong></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Ubuntu_Server-24.04_LTS-E95420?logo=ubuntu&logoColor=white" alt="Ubuntu Server 24.04 LTS">
  <img src="https://img.shields.io/badge/Hosting-CloudPanel-20252C" alt="CloudPanel">
  <img src="https://img.shields.io/badge/Remote_access-OpenSSH-1F6FEB" alt="OpenSSH">
  <img src="https://img.shields.io/badge/Public_access-Cloudflare_Tunnel-F38020?logo=cloudflare&logoColor=white" alt="Cloudflare Tunnel">
  <img src="https://img.shields.io/badge/License-MIT-16A34A" alt="MIT License">
</p>

---

> [!NOTE]
> This is the companion guide for the video **“Your Old Laptop Can Become a SERVER!”**.
> It is designed to be followed independently. Read each step before running its commands.

## The idea

That old laptop doesn't have to stay in a cupboard. With a clean Linux installation, it can become a small server that responds to requests from other devices.

In this project, you will install Ubuntu Server, connect over SSH, deploy a static website with CloudPanel, and publish it using Cloudflare Tunnel — without opening inbound ports on your home router.

## The finished build

<p align="center">
  <img src="assets/architecture.svg" alt="Architecture: visitors reach a home-laptop website through Cloudflare Tunnel; the administrator connects privately using SSH or optional Tailscale" width="100%">
</p>

**What you will have at the end:**

- A spare laptop running Ubuntu Server 24.04 LTS.
- Secure remote terminal access with OpenSSH.
- A web hosting control panel with CloudPanel.
- A sample website deployed from this repository.
- A public hostname routed through Cloudflare Tunnel.
- Optional private remote administration with Tailscale.

## Start here

| Step | Guide | What you do |
|:--:|---|---|
| 00 | [Project overview](docs/00-overview.md) | Understand the plan, terminology and costs |
| 01 | [Hardware & preparation](docs/01-hardware-preflight.md) | Check the laptop, back up data and prepare a USB |
| 02 | [Install Ubuntu Server](docs/02-install-ubuntu.md) | Install the operating system |
| 03 | [First boot & networking](docs/03-first-boot-network.md) | Update the server and identify its local IP |
| 04 | [SSH & Termius](docs/04-ssh-and-termius.md) | Connect remotely from another device |
| 05 | [Install CloudPanel](docs/05-install-cloudpanel.md) | Install the hosting control panel |
| 06 | [Deploy the sample website](docs/06-deploy-static-site.md) | Publish the included HTML/CSS/JS site locally |
| 07 | [Cloudflare Tunnel](docs/07-cloudflare-tunnel.md) | Give the site a public hostname |
| 08 | [Tailscale (optional)](docs/08-tailscale.md) | Reach the server privately while away |
| 09 | [Security & maintenance](docs/09-security-maintenance.md) | Keep the server safe and running |
| 10 | [Troubleshooting](docs/10-troubleshooting.md) | Diagnose common problems |

## Copy-and-paste command reference

The **[COMMANDS.md](COMMANDS.md)** page gathers the common commands in execution order, with clear labels for Windows and Ubuntu. The chapter guides remain the source of detailed explanations and expected results.

## Before you begin

| Item | Recommendation |
|---|---|
| Laptop | 64-bit x86 laptop with a working network adapter |
| Memory | 4 GB RAM recommended; CloudPanel's published minimum is 2 GB |
| Storage | 20 GB free recommended; SSD preferred |
| USB drive | 8 GB or larger |
| Network | Reliable home internet; Ethernet is preferable |
| Other device | A PC or phone to administer the server |
| Domain | Needed for the permanent custom-hostname Cloudflare Tunnel walkthrough |

CloudPanel currently lists Ubuntu 24.04 among its supported operating systems and specifies minimum requirements of one CPU core, 2 GB RAM and 10 GB disk. Those are vendor minimums, not a promise that every old laptop will feel fast. See [CloudPanel requirements](https://www.cloudpanel.io/docs/v2/requirements/).

## What is free — and what may cost money?

| Component | Cost |
|---|---|
| Ubuntu Server | Free |
| OpenSSH | Free |
| CloudPanel Community Edition | Free |
| Cloudflare Tunnel | Available on Cloudflare's Free plan; check current limits |
| Tailscale personal use | Has a free plan; check current limits |
| Domain registration | Usually paid |
| Electricity and internet | Your existing household costs |
| USB drive / replacement SSD | Depends on what you already own |

**“Free hosting” does not mean zero cost or guaranteed uptime.** The laptop must stay powered on, connected to the internet, and maintained. Your internet provider's terms and upload speed also matter.

## Important safety notes

> [!CAUTION]
> Installing Ubuntu can erase the selected disk. Back up anything important before starting. During installation, double-check the target drive before confirming storage changes.

> [!WARNING]
> Never publish your CloudPanel admin dashboard or SSH service as an unrestricted public website. This guide keeps administration private and uses Cloudflare Tunnel only for the intended website.

> [!IMPORTANT]
> Do not paste passwords, private SSH keys, Cloudflare Tunnel tokens, API tokens, or certificate private keys into GitHub, screenshots, video recordings, or public comments.

## How commands are labelled

For a consolidated, copy-and-paste sequence, use the **[Command reference](COMMANDS.md)**. Every command block in the chapter guides also identifies where it belongs:

- **Run on the Ubuntu server** — type it in the laptop's local terminal or an SSH session.
- **Run on Windows** — type it in PowerShell or Windows Terminal on your admin PC.
- **Dashboard step** — perform it in a browser; it is not a terminal command.

Replace placeholders such as `SERVER_IP`, `YOUR_DOMAIN`, and `SITE_USER` with your own values. Do not type the placeholder text literally.

## Verification status

The instructions and version-specific details were reviewed against the official vendor documentation on **28 December 2026**. The repository includes safe diagnostic commands and explicit verification steps.

**The complete end-to-end installation has not been independently run on your laptop as part of publishing this repository.** Treat the CloudPanel installation, certificate import, and Tunnel origin configuration as steps to verify on a clean test server before relying on them for an important website. Do not interpret documentation review as a successful physical deployment test.

## Repository map

- `docs/` — step-by-step beginner guides.
- `COMMANDS.md` — consolidated copy-and-paste command reference.
- `COMMANDS.md` — consolidated command reference for the main setup.
- `ARCHITECTURE.md` — public website and private administration paths.
- `commands/` — small, read-only diagnostic helpers.
- `example-website/` — the site you will deploy, with its own upload notes.
- `.github/workflows/` — lightweight validation of shell-script syntax and sample-site files.
- `assets/` — diagrams and visual assets.
- `video/` — recording checklist and chapter planning.
- [Sources & version notes](SOURCES.md) — official documentation and review date.
- [Security policy](SECURITY.md) — how to handle secrets and report problems.

## Start building

Open **[00 — Project overview](docs/00-overview.md)** and follow the numbered guides in order.

<p align="center">
  <strong>BUILD. EXPERIMENT. LEARN.</strong><br>
  <sub>Useful technology, made simple.</sub>
</p>
