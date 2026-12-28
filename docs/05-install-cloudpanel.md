# 05 — Install CloudPanel

[← SSH & Termius](04-ssh-and-termius.md) · [Next: deploy the website →](06-deploy-static-site.md)

CloudPanel is a web hosting control panel. It gives you a browser interface for managing websites and related services.

Official documentation:
- [CloudPanel requirements](https://www.cloudpanel.io/docs/v2/requirements/)
- [Manual installation](https://www.cloudpanel.io/docs/v2/getting-started/other/)
- [CloudPanel security](https://www.cloudpanel.io/docs/v2/admin-area/security/)

## Read before installing

> [!CAUTION]
> CloudPanel is intended for an empty, dedicated server. Do not install it on a laptop that already hosts important services or contains a customized web stack. The installer changes system services and configuration.

This guide pins Ubuntu Server 24.04 LTS. CloudPanel's published requirements currently list Ubuntu 24.04 as supported. Verify the current supported OS and installer instructions immediately before installation.

Recommended for this walkthrough:
- 4 GB RAM or more (vendor minimum is 2 GB).
- At least 20 GB free disk space.
- A clean Ubuntu Server installation.
- Working internet access.
- A working SSH session.
- A recent backup or disposable test machine.

## 1. Become root

**Where:** SSH session on the Ubuntu server.

~~~bash
sudo -i
~~~

Your prompt should now indicate a root shell. Be careful: root commands can change the whole server.

## 2. Update the server and install prerequisites

**Where:** Ubuntu server, root shell.

~~~bash
apt update
apt -y upgrade
apt -y install curl wget sudo
~~~

Review the official installation page if it lists different prerequisites for the current CloudPanel release.

## 3. Download and verify the installer

**Where:** Ubuntu server, root shell.

The current CloudPanel manual installation page publishes a SHA-256 checksum for its installer. The value below was copied from the official documentation on 28 December 2026. **Re-check the official page before running it.** If the published checksum changes, use the current official value; never bypass a checksum mismatch.

~~~bash
curl -sS https://installer.cloudpanel.io/ce/v2/install.sh -o install.sh
echo "8146dbe0a488e7088b04071b0c34d59aa0ab1fe9dcec382d395fd155c9e6c476  install.sh" | sha256sum -c
~~~

Expected result:

~~~text
install.sh: OK
~~~

If the result is not <code>OK</code>, **stop**. Do not run the installer. Delete the downloaded file and investigate the mismatch using the official CloudPanel documentation.

## 4. Run the installer

CloudPanel currently documents MySQL 8.4 as one database engine option for the manual installation path.

**Where:** Ubuntu server, root shell.

~~~bash
sudo DB_ENGINE=MYSQL_8.4 bash install.sh
~~~

The installation can take several minutes. Do not interrupt it unless the installer reports a failure.

After successful installation, remove the downloaded installer:

~~~bash
rm -f install.sh
~~~

## 5. Open CloudPanel on your local network

From a browser on the same home network, open:

~~~text
https://SERVER_IP:8443
~~~

Replace <code>SERVER_IP</code> with the laptop's LAN address.

CloudPanel may initially use a self-signed certificate. A browser warning can therefore appear when using the raw local IP. This is not a warning to ignore on arbitrary websites: confirm you are connecting directly to your own server over the local network, and replace the initial certificate as part of the HTTPS origin setup in [the Cloudflare Tunnel guide](07-cloudflare-tunnel.md).

Create the administrator account with a unique, strong password. Do not reuse your Ubuntu password.

## 6. Keep the panel private

- Do not create a public Cloudflare Tunnel route to port 8443.
- Do not configure router port forwarding for 8443.
- Access the panel from the home LAN, or through a private Tailscale connection later.
- Keep CloudPanel and Ubuntu updated.
- Follow CloudPanel's current firewall guidance.

Do not blindly enable or reset UFW after CloudPanel installation. CloudPanel manages firewall rules; changing them without understanding the current rules can break access or expose services.

## 7. Verify

- [ ] The installer checksum matched the current official value.
- [ ] The installer completed without errors.
- [ ] The CloudPanel login page loads from the LAN.
- [ ] You created a unique administrator account.
- [ ] The admin interface is not published through Cloudflare Tunnel.

If installation fails, stop and capture the error without sharing passwords, tokens or private keys. Check [CloudPanel's official docs](https://www.cloudpanel.io/docs/v2/) before retrying.

[Next: deploy the sample website →](06-deploy-static-site.md)