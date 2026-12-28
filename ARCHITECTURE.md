# Architecture

This project has two deliberately separate paths: a **public path for the website** and a **private path for administration**.

![Home server architecture](assets/architecture.svg)

## Public website path

1. A visitor opens the public hostname, such as `home.example.com`.
2. Cloudflare receives the public HTTPS request.
3. The request is sent through the existing Cloudflare Tunnel connection.
4. The `cloudflared` connector on the laptop forwards it to the local CloudPanel-managed website.
5. The website responds through the same path.

The connector initiates outbound connections to Cloudflare. This is why the normal Tunnel setup does not require inbound router port forwarding or a public static IP.

## Private administration path

Your administrator device connects to the laptop:
- over the home LAN using OpenSSH; or
- over your private Tailscale network when away from home.

Keep CloudPanel administration on port 8443 and SSH on port 22 private. The public Tunnel route should publish only the website hostname and its local web service.

## Ports in this guide

| Port | Purpose | Publicly exposed by this project? |
|---:|---|---|
| 22/TCP | SSH administration | No |
| 80/TCP | HTTP web origin / redirect | No direct router exposure |
| 443/TCP | HTTPS web origin | Reached locally by the Tunnel connector |
| 8443/TCP | CloudPanel administration | No |

The table describes services on the server, not router port-forwarding rules.

## Why HTTPS is used between Tunnel and origin

CloudPanel's Static HTML site defaults to redirecting HTTP to HTTPS. The Tunnel therefore uses an HTTPS origin. Its origin certificate must match the site's hostname, and the connector must trust the issuing CA.

For the dashboard-managed Tunnel route, configure:
- Service URL: `https://127.0.0.1:443`
- HTTP Host Header: the public website hostname
- Origin Server Name: the certificate hostname
- CA Pool: the matching Cloudflare Origin CA root file
- Disable TLS certificate verification: off

See [the Cloudflare Tunnel chapter](docs/07-cloudflare-tunnel.md) and [Cloudflare's origin parameters](https://developers.cloudflare.com/tunnel/reference/origin-parameters/).