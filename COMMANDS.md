# Copy-and-paste command reference

This page gathers the most-used commands in one place. Read the matching chapter before running them: some commands change system software or configuration.

Every block says where to run it. Replace placeholders first.

## 0. Placeholders

| Placeholder | Meaning |
|---|---|
| `SERVER_IP` | Server's current LAN or Tailscale IP |
| `SERVER_USER` | Ubuntu account created during installation |
| `SITE_USER` | Site-specific CloudPanel user |
| `YOUR_DOMAIN` | Domain you control, e.g. `example.com` |
| `YOUR_HOSTNAME` | Public hostname, e.g. `home.example.com` |

Example IP addresses and domains in this repository are not your actual server values.

## 1. Check the downloaded Ubuntu ISO

**Run on Windows PowerShell.**

Change the filename to the ISO you downloaded:

~~~powershell
Get-FileHash .\ubuntu-24.04-live-server-amd64.iso -Algorithm SHA256
~~~

Compare the result with the checksum published for that exact ISO on the official [Ubuntu download page](https://ubuntu.com/download/server).

## 2. Update Ubuntu after first login

**Run on Ubuntu Server.**

~~~bash
sudo apt update
sudo apt full-upgrade
~~~

Review the proposed changes before confirming. Reboot if a kernel or system update requires it:

~~~bash
sudo reboot
~~~

## 3. Install and enable OpenSSH Server

**Run on Ubuntu Server.**

~~~bash
sudo apt update
sudo apt install openssh-server
sudo systemctl enable --now ssh
sudo systemctl status ssh --no-pager
~~~

Expected status: `active`.

## 4. Find the server address and check resources

**Run on Ubuntu Server.**

~~~bash
hostnamectl
hostname -I
ip -brief address
ip route
free -h
df -h
uptime
~~~

Use the private address for a device on the same LAN. Do not post your home IP or other private network details publicly.

## 5. Connect from Windows

**Run on Windows PowerShell or Windows Terminal.**

~~~powershell
ssh SERVER_USER@SERVER_IP
~~~

Example only:

~~~powershell
ssh prince@192.168.1.50
~~~

Verify the server's SSH host fingerprint on first connection before accepting it.

## 6. Create an SSH key on Windows

**Run on Windows PowerShell.**

~~~powershell
ssh-keygen -t ed25519 -C "home-server-admin"
Get-Content "$env:USERPROFILE\.ssh\id_ed25519.pub"
~~~

Copy the public key line. Never copy or share the private key file `id_ed25519`.

**Run inside the Ubuntu SSH session.**

~~~bash
mkdir -p ~/.ssh
chmod 700 ~/.ssh
nano ~/.ssh/authorized_keys
~~~

Paste the public key as one line, save and exit Nano, then:

~~~bash
chmod 600 ~/.ssh/authorized_keys
~~~

**Test from a second Windows terminal.**

~~~powershell
ssh -i "$env:USERPROFILE\.ssh\id_ed25519" SERVER_USER@SERVER_IP
~~~

Keep the original SSH session open until the new key-based connection is proven to work.

## 7. Install CloudPanel

> [!CAUTION]
> Run this only on a clean, dedicated, supported server. The CloudPanel installer changes system services and configuration. Do not run it on a machine hosting other important services.

**Run on Ubuntu Server over SSH.**

~~~bash
sudo -i
apt update
apt -y upgrade
apt -y install curl wget sudo
curl -sS https://installer.cloudpanel.io/ce/v2/install.sh -o install.sh
~~~

**Verify the checksum before running the installer.**

The following checksum is the value copied from CloudPanel's official installation page on 28 December 2026. It can change. Open the official [CloudPanel manual installation page](https://www.cloudpanel.io/docs/v2/getting-started/other/) and compare its current SHA-256 value before proceeding.

~~~bash
echo "8146dbe0a488e7088b04071b0c34d59aa0ab1fe9dcec382d395fd155c9e6c476  install.sh" | sha256sum -c
~~~

Only continue if the result is `install.sh: OK`. Otherwise stop and investigate.

**Run on Ubuntu Server as root after successful checksum verification.**

~~~bash
DB_ENGINE=MYSQL_8.4 bash install.sh
~~~

After successful installation:

~~~bash
rm -f install.sh
~~~

Use CloudPanel's current official guide if the supported OS, checksum or installer parameters change.

## 8. Open CloudPanel on your LAN

**Open in a browser on your home network:**

~~~text
https://SERVER_IP:8443
~~~

Replace the address with the server's actual LAN IP. Create a unique CloudPanel administrator password. Keep this interface private; do not publish port 8443 through Cloudflare Tunnel.

## 9. Upload the example website with SCP

**Run on Windows PowerShell from the parent folder containing the cloned repository directory `old-laptop-home-server`.**

~~~powershell
scp .\old-laptop-home-server\example-website\index.html .\old-laptop-home-server\example-website\styles.css .\old-laptop-home-server\example-website\script.js SITE_USER@SERVER_IP:/home/SITE_USER/htdocs/YOUR_DOMAIN/
~~~

Replace the placeholders and confirm the actual document root in CloudPanel before uploading. If the site uses another path, use the path shown by the panel. Alternatively, upload the three files with Termius SFTP or WinSCP.

## 10. Install the Cloudflare Origin CA root

This guide uses an HTTPS origin because CloudPanel's Static HTML site redirects HTTP to HTTPS by default.

**Run on Ubuntu Server.**

For an RSA Origin CA certificate:

~~~bash
sudo install -d -m 755 /etc/cloudflared/certs
sudo curl -fsSL https://developers.cloudflare.com/ssl/static/origin_ca_rsa_root.pem -o /etc/cloudflared/certs/cloudflare-origin-ca.pem
sudo chmod 644 /etc/cloudflared/certs/cloudflare-origin-ca.pem
~~~

If you created an ECC Origin CA certificate, download the matching ECC root instead:

~~~bash
sudo curl -fsSL https://developers.cloudflare.com/ssl/static/origin_ca_ecc_root.pem -o /etc/cloudflared/certs/cloudflare-origin-ca.pem
sudo chmod 644 /etc/cloudflared/certs/cloudflare-origin-ca.pem
~~~

The CA root is public. The Origin Certificate private key is secret and must never be committed.

## 11. Test the local HTTPS origin

**Run on Ubuntu Server.**

~~~bash
curl --resolve YOUR_HOSTNAME:443:127.0.0.1 https://YOUR_HOSTNAME/
~~~

If the server's curl does not trust the Origin CA root, specify it:

~~~bash
curl --cacert /etc/cloudflared/certs/cloudflare-origin-ca.pem --resolve YOUR_HOSTNAME:443:127.0.0.1 https://YOUR_HOSTNAME/
~~~

A successful response should contain the sample website HTML.

Inspect the certificate:

~~~bash
openssl s_client -connect 127.0.0.1:443 -servername YOUR_HOSTNAME -brief </dev/null
~~~

## 12. Install Tailscale (optional)

Read the current [Tailscale Linux installation guide](https://tailscale.com/docs/install/linux) first.

**Run on Ubuntu Server.**

~~~bash
curl -fsSL https://tailscale.com/install.sh | sh
sudo tailscale up
tailscale ip -4
~~~

Sign in using the URL displayed by `tailscale up`. Install Tailscale on your administrator device and sign in to the same Tailnet.

**Connect privately from Windows PowerShell:**

~~~powershell
ssh SERVER_USER@TAILSCALE_IP
~~~

## 13. Check Tunnel status and logs

**Run on Ubuntu Server.**

~~~bash
sudo systemctl status cloudflared --no-pager
sudo journalctl -u cloudflared -n 80 --no-pager
~~~

These commands inspect the service; they do not repair a bad route or certificate configuration.

## 14. Update and monitor the server

**Run on Ubuntu Server.**

~~~bash
sudo apt update
sudo apt full-upgrade
uptime
free -h
df -h
~~~

## Commands deliberately not included

The following are generated per account or environment and must not be copied from a public guide:

- Cloudflare's Tunnel connector command containing the Tunnel token.
- Your SSH private key.
- Your CloudPanel, Ubuntu or database passwords.
- Cloudflare Origin Certificate private key.
- Any API token or credential file.

Retrieve account-specific installation commands from the relevant official dashboard. Never paste secrets into this repository or a public video.