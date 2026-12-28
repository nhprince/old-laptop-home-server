# 09 — Security and maintenance

[← Tailscale (optional)](08-tailscale.md) · [Next: troubleshooting →](10-troubleshooting.md)

A server that works is not automatically a server that is safe. Keep the setup simple and maintain it regularly.

## 1. Keep administration private

- Do not publish CloudPanel's admin port (8443) through Cloudflare Tunnel.
- Do not expose SSH (port 22) publicly for convenience.
- Do not configure router port forwarding for this project.
- Access the panel from your LAN or private Tailscale network.
- Keep only the intended website hostname public.

CloudPanel has its own firewall guidance. Read its documentation before changing firewall rules. Avoid blindly enabling, resetting or disabling UFW after CloudPanel installation.

## 2. Protect credentials

- Use unique passwords for Ubuntu and CloudPanel.
- Prefer SSH keys for regular administration.
- Store the SSH private key only on your admin device.
- Keep Cloudflare Tunnel tokens private.
- Keep Origin Certificate private keys private.
- Never commit credentials or <code>.env</code> files to GitHub.
- Use MFA on Cloudflare and Tailscale accounts.

If a token or private key is accidentally published, revoke or rotate it immediately. Deleting the file in a later commit does not erase it from Git history.

## 3. Update the operating system

**Where:** Ubuntu server.

~~~bash
sudo apt update
sudo apt full-upgrade
~~~

Read the changes before accepting. Reboot during a maintenance window if required:

~~~bash
sudo reboot
~~~

Check CloudPanel's own update documentation for panel and service updates. Do not assume an Ubuntu update automatically updates every application.

## 4. Monitor basic resources

**Where:** Ubuntu server.

~~~bash
uptime
free -h
df -h
top
~~~

Watch memory pressure, disk space, CPU load, unexpected reboots, fan noise and temperature.

A full disk can cause services to fail. Leave room for logs, updates and backups.

## 5. Back up the website

At minimum, keep an offline or separate-device copy of:
- Website files.
- Database dumps if you later add a database.
- Important CloudPanel settings.
- A secure record of domains and service configuration.

Do not store the only backup on the same laptop. A failed drive would destroy both the site and the backup.

## 6. Power, heat and network

- Keep the laptop on reliable power.
- Keep ventilation openings clear.
- Check that the fan works.
- Consider a UPS if the website needs to stay online through brief power interruptions.
- Confirm your ISP permits the intended hosting use.
- Remember that home upload speed affects visitors.
- Test what happens after a router restart and a laptop reboot.

## 7. Understand uptime limitations

The site is unavailable when:
- The laptop is off or sleeping.
- The laptop loses power.
- Home internet is down.
- The router is unavailable.
- The web server or Tunnel connector fails.
- A certificate expires or configuration breaks.

This is an excellent learning lab, but it is not a substitute for redundant production hosting.

[Next: troubleshooting →](10-troubleshooting.md)