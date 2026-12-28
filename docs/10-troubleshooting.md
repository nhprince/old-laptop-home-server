# 10 — Troubleshooting

[← Security & maintenance](09-security-maintenance.md) · [Back to README](../README.md)

Work from the nearest failing point. Do not change several settings at once.

## SSH problems

### Connection timed out

Likely causes:
- The server and PC are not on a reachable network.
- The server IP changed.
- The server is asleep or powered off.
- A network firewall blocks the connection.

Checks on Ubuntu server:

~~~bash
hostname -I
ip route
sudo systemctl status ssh --no-pager
~~~

Confirm the actual IP from the server console. Check that your Windows PC is connected to the same LAN or that both devices are connected through the expected private network.

### Connection refused

The host answered, but there is no SSH service accepting the connection on that address/port.

~~~bash
sudo systemctl status ssh --no-pager
sudo journalctl -u ssh -n 50 --no-pager
~~~

If OpenSSH Server is missing:

~~~bash
sudo apt update
sudo apt install openssh-server
sudo systemctl enable --now ssh
~~~

### Permission denied

Confirm the username and authentication method. If you use a key, make sure the matching public key is in the correct user's <code>~/.ssh/authorized_keys</code>, with restrictive permissions.

### REMOTE HOST IDENTIFICATION HAS CHANGED

Do not automatically remove the old key. First confirm that the laptop was reinstalled or that its SSH host key legitimately changed. A changed key can also indicate that you are connecting to a different machine.

## CloudPanel problems

### Dashboard does not load

- Confirm CloudPanel installation completed.
- Confirm you're using <code>https://SERVER_IP:8443</code>.
- Confirm the server is online.
- Check the local network and CloudPanel service logs.
- Do not publish port 8443 publicly to solve the problem.

### Installer fails

- Check the exact Ubuntu release.
- Confirm the server is a clean install.
- Check available RAM and disk space.
- Re-check the checksum against the current official installer page.
- Read the final error lines before retrying.
- Do not repeatedly run the installer over a partially modified server without understanding the failure.

## Website problems

### Default page appears

- Verify the site hostname in CloudPanel.
- Verify the document root.
- Confirm <code>index.html</code> is in the document root, not an extra nested folder.
- Confirm you uploaded all three example files.

### 403 Forbidden

Possible causes include wrong file ownership or permissions, a missing index file, an incorrect document root, or a site-user issue.

Do not fix this with <code>chmod -R 777</code>. Inspect the CloudPanel site user and follow its file ownership guidance.

### 404 Not Found

Check the hostname, route and document root. Confirm <code>index.html</code> exists in the directory served by the site.

## Cloudflare Tunnel problems

### Tunnel status is Inactive or Down

~~~bash
sudo systemctl status cloudflared --no-pager
sudo journalctl -u cloudflared -n 80 --no-pager
~~~

Check internet access, service state, connector token status and outbound network access. Cloudflare documents Tunnel connectivity on port 7844; restrictive firewalls may need appropriate outbound access.

### Tunnel is Healthy but the site does not load

A Healthy connector does not prove the local origin works.

~~~bash
curl --resolve home.example.com:443:127.0.0.1 https://home.example.com/
~~~

Replace the hostname with your actual one. If you use Cloudflare Origin CA and curl does not trust it, pass the matching root CA with <code>--cacert</code>.

Check the Cloudflare route:
- Correct public hostname.
- Correct local Service URL.
- Correct port.
- Correct Origin Server Name.
- Correct CA Pool file path.
- TLS certificate verification remains enabled.

### ERR_TOO_MANY_REDIRECTS

CloudPanel's static site defaults to redirecting HTTP to HTTPS. If the Tunnel uses an HTTP Service URL, the origin may keep redirecting. Use the HTTPS origin configuration described in [the Tunnel guide](07-cloudflare-tunnel.md).

Do not switch Cloudflare to Flexible mode as a blind fix.

### x509 certificate error

The origin certificate hostname or CA trust may not match the route.

- Confirm the certificate includes the hostname.
- Confirm Origin Server Name matches the certificate.
- Confirm CA Pool points to the correct Cloudflare Origin CA root.
- Keep TLS verification enabled.

### Public site unavailable after reboot

Check whether the server booted, the web server is running, and the cloudflared service restarted.

~~~bash
sudo systemctl status cloudflared --no-pager
sudo journalctl -u cloudflared -b --no-pager
~~~

## Laptop and network problems

### Server IP changed

Check <code>hostname -I</code> on the server. Consider creating a DHCP reservation in the router.

### Laptop suspends

Keep it powered and ventilated. Verify the current Ubuntu logind and power settings for your laptop. Do not close the lid if it traps heat.

### Website loads slowly

Check home upload bandwidth, laptop CPU/RAM usage, disk health, and whether the site is doing more work than a simple static page.

## When asking for help

Share the Ubuntu version, which step failed, the exact non-sensitive error message, and relevant diagnostic output with private IPs, hostnames, tokens and personal details redacted.

Never share passwords, private keys, Tunnel tokens, API tokens, or certificate private keys.