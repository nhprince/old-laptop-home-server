# Security policy

## Scope

This repository is a learning guide for a personal home server. It is not a production-hardening standard.

## Never publish secrets

Do not commit:
- SSH private keys.
- Ubuntu, CloudPanel or database passwords.
- Cloudflare Tunnel tokens or credential JSON files.
- Cloudflare API tokens.
- Origin certificate private keys.
- Personal IP addresses, router credentials or private hostnames.
- <code>.env</code> files containing secrets.

If a secret is exposed, revoke or rotate it immediately. Removing the file in a later commit does not remove it from earlier Git history.

## Keep administration private

- Do not route the CloudPanel dashboard (8443) publicly.
- Do not expose SSH (22) to the public internet.
- Do not open router ports for this project.
- Publish only the intended website through Cloudflare Tunnel.
- Use Tailscale or a trusted LAN for private administration.

## Report a security issue

Do not post credentials, private keys, Tunnel tokens or exploitable details in a public issue. Contact the repository owner privately through the GitHub profile to coordinate a responsible report.

## Safe use

Only install this project on a computer you own or have permission to administer. Read the commands before running them.