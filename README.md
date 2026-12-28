<!-- OLD LAPTOP → HOME SERVER: one-page beginner walkthrough -->

<p align="center">
  <img src="assets/hero.svg" alt="Old laptop transformed into a home server" width="100%">
</p>

<h1 align="center">Old Laptop. New Server.</h1>

<p align="center">
  Turn a spare laptop into a Linux server, host your first website,
  and put it online — step by step.
</p>

<p align="center">
  <a href="#the-build">THE BUILD</a> ·
  <a href="#before-you-start">REQUIREMENTS</a> ·
  <a href="#step-1-prepare-the-laptop">START THE GUIDE</a> ·
  <a href="#troubleshooting">TROUBLESHOOTING</a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Ubuntu_Server-24.04_LTS-E95420?logo=ubuntu&logoColor=white" alt="Ubuntu Server 24.04 LTS">
  <img src="https://img.shields.io/badge/Panel-CloudPanel-20252C" alt="CloudPanel">
  <img src="https://img.shields.io/badge/Remote_access-SSH-1F6FEB" alt="SSH">
  <img src="https://img.shields.io/badge/Public_access-Cloudflare_Tunnel-F38020?logo=cloudflare&logoColor=white" alt="Cloudflare Tunnel">
  <img src="https://img.shields.io/badge/License-MIT-16A34A" alt="MIT License">
</p>

---

> [!NOTE]
> **You do not need to open a collection of separate guides to complete this project.**
> The full walkthrough is right here in this README. The linked files are optional reference material, diagrams, scripts and troubleshooting notes.

## The idea

That old laptop sitting in your cupboard can do more than collect dust.

We're going to install Linux on it, connect to it remotely, install a web hosting panel, deploy a real website, and make that website reachable from the internet using Cloudflare Tunnel.

By the end, you will have a small home server that you control.

**The goal:** take an ordinary old laptop and turn it into a computer that serves a website to visitors anywhere.

## The build

<p align="center">
  <img src="assets/architecture.svg" alt="Public visitors reach the home server through Cloudflare Tunnel; the owner administers it privately using SSH or Tailscale" width="100%">
</p>

### What we're using

| Tool | What it does |
|---|---|
| **Ubuntu Server 24.04 LTS** | Runs the laptop as a Linux server |
| **OpenSSH** | Lets you control it remotely |
| **Windows Terminal / Termius** | Connects to the server from your PC |
| **CloudPanel** | Provides a graphical website hosting panel |
| **Cloudflare Tunnel** | Publishes the website without router port forwarding |
| **Tailscale** *(optional)* | Provides private remote administration |

We use CloudPanel because it supports Static HTML sites as well as PHP, Node.js and Python applications. For this first project, we'll keep things simple and host a static website. See the [official CloudPanel documentation](https://www.cloudpanel.io/docs/v2/).

## Before you start

### Hardware checklist

CloudPanel's current published minimum is one CPU core, 2 GB RAM and 10 GB disk space. Those are minimum requirements, not a recommendation for a comfortable experience.

| Component | Recommended |
|---|---|
| Laptop | 64-bit x86 laptop |
| RAM | 4 GB or more |
| Storage | 20 GB free; SSD preferred |
| USB drive | 8 GB or larger |
| Network | Stable internet; Ethernet preferred |
| Other device | A Windows PC, Mac, or phone for administration |
| Power | A working charger and good ventilation |

A laptop with 2 GB RAM may be able to run the panel, but performance can be limited. If the machine struggles, consider a lighter web-server-only route rather than forcing a full hosting panel onto it.

Official references: [CloudPanel requirements](https://www.cloudpanel.io/docs/v2/requirements/) · [CloudPanel installation requirements](https://www.cloudpanel.io/docs/v2/getting-started/other/).

### What costs money?

| Item | Cost |
|---|---|
| Ubuntu Server | Free |
| OpenSSH | Free |
| CloudPanel Community Edition | Free |
| Cloudflare Tunnel | Available on Cloudflare's Free plan, subject to current limits |
| Tailscale | Has a free personal plan, subject to current limits |
| Custom domain | Usually paid |
| Electricity and internet | Your existing costs |
| USB drive / replacement SSD | Depends on what you already own |

> [!IMPORTANT]
> This is a low-cost home-lab project, not literally zero-cost hosting. Your laptop must remain powered on and connected to the internet. Home upload speed, electricity, internet reliability, hardware condition and domain registration still matter.

### Before you continue

- Back up anything important from the old laptop.
- Use a laptop you own or have permission to repurpose.
- Make sure you can access your router if you need to reserve a local IP.
- Have a second computer available for remote administration.
- Do not use a laptop that contains files you haven't backed up.

> [!CAUTION]
> **Installing Ubuntu can erase the selected drive.** Verify your backup and double-check the target disk before confirming any storage changes in the installer.

## Quick navigation

1. [Prepare the laptop](#step-1-prepare-the-laptop)
2. [Install Ubuntu Server](#step-2-install-ubuntu-server)
3. [First boot and network setup](#step-3-first-boot-and-network-setup)
4. [Connect remotely with SSH](#step-4-connect-remotely-with-ssh)
5. [Install CloudPanel](#step-5-install-cloudpanel)
6. [Create and upload your website](#step-6-create-and-upload-your-first-website)
7. [Publish it using Cloudflare Tunnel](#step-7-make-the-website-public-with-cloudflare-tunnel)
8. [Optional: private remote access with Tailscale](#step-8-optional-private-remote-access-with-tailscale)
9. [Secure and maintain the server](#step-9-security-and-maintenance)
10. [Troubleshooting](#troubleshooting)

---

# Step 1 — Prepare the laptop

First, we need to create a bootable Ubuntu USB drive.

### 1.1 Download Ubuntu Server

**Where:** your Windows PC.

1. Open the [official Ubuntu Server download page](https://ubuntu.com/download/server).
2. Download the Ubuntu Server **24.04 LTS** ISO for 64-bit PCs (AMD64).
3. Save it somewhere easy to find.

We use 24.04 LTS as the tutorial baseline so that the steps remain consistent. CloudPanel currently lists Ubuntu 24.04 as supported.

### 1.2 Verify the ISO download

This is optional but recommended. Ubuntu publishes checksums for its ISO images.

**Run in Windows PowerShell:**

~~~powershell
Get-FileHash .\ubuntu-24.04-live-server-amd64.iso -Algorithm SHA256
~~~

Change the filename if your downloaded ISO has a different name. Compare the output with the official checksum for that exact file.

### 1.3 Create a bootable USB

1. Insert an 8 GB or larger USB drive.
2. Download [Rufus](https://rufus.ie/).
3. Open Rufus.
4. Select your USB drive.
5. Select the Ubuntu Server ISO.
6. Use the recommended settings for the target laptop's firmware (UEFI or legacy BIOS).
7. Start the process and wait for it to finish.

> [!WARNING]
> Rufus will erase the selected USB drive. Make sure you select the USB — not another storage device.

### 1.4 Boot the old laptop from USB

1. Connect the laptop to power.
2. Plug in the USB installer.
3. Turn on the laptop and open its boot menu.
4. Select the USB drive.
5. Start the Ubuntu Server installer.

Common boot-menu keys include F9, F10, F12, Esc or Del, depending on the laptop manufacturer.

**Ready?** Let's install the operating system.

---

# Step 2 — Install Ubuntu Server

The exact screen design can vary slightly between Ubuntu installer updates. The important choices are described below.

### 2.1 Start the installer

1. Choose the Ubuntu Server installation entry.
2. Select your language.
3. Select your keyboard layout.
4. Continue through the installer.

Official guide: [Ubuntu Server basic installation](https://ubuntu.com/server/docs/tutorial/basic-installation/).

### 2.2 Configure networking

If you're using Ethernet and your router has DHCP enabled, Ubuntu will usually receive a network address automatically.

If you're using Wi-Fi, connect to your wireless network if the installer offers the option. You can also configure Wi-Fi after installation.

For the first setup, Ethernet is preferable because it is usually more stable.

### 2.3 Configure storage — be careful

For this project, a clean installation is the simplest route.

1. Select the intended internal laptop drive.
2. Review the proposed partition layout.
3. Make sure the selected disk is the one you intend to erase.
4. Only then confirm the storage changes.

> [!CAUTION]
> This step can delete the old operating system and all files on the selected disk. If you are unsure which drive is selected, stop and verify it before continuing.

### 2.4 Create your server account

Choose:

- **Server name:** for example, <code>home-server</code>
- **Username:** for example, <code>prince</code>
- **Password:** a strong, unique password

Remember the username. We'll use it when connecting over SSH.

Ubuntu creates a regular account that can use <code>sudo</code> for administrator tasks. You do not need to log in as root for everyday work.

### 2.5 Install OpenSSH Server

When the installer asks about additional software or OpenSSH Server, select **Install OpenSSH Server**.

This lets us control the laptop remotely from another computer.

Do not import an SSH key unless you already know which public key you want to use. We can configure one later.

### 2.6 Finish the installation

1. Review the installation summary.
2. Confirm installation.
3. Wait for it to complete.
4. Remove the USB drive when prompted.
5. Reboot the laptop.
6. Log in using the username and password you created.

You should now see a terminal prompt. That's normal — Ubuntu Server does not need a desktop environment for this project.

---

# Step 3 — First boot and network setup

We now have a working Linux server. Let's update it and find its local network address.

**Where:** run these commands on the Ubuntu server itself.

### 3.1 Update the system

~~~bash
sudo apt update
sudo apt full-upgrade
~~~

- <code>apt update</code> refreshes the package list.
- <code>apt full-upgrade</code> installs available updates and handles dependency changes.

Read the proposed changes before confirming. A system or kernel update may require a reboot.

### 3.2 Check the server

Run:

~~~bash
hostnamectl
lsb_release -a
free -h
df -h
uptime
~~~

These commands show:
- Server name and operating system.
- Available RAM.
- Disk usage.
- How long the machine has been running and its load.

### 3.3 Find the server's local IP address

Run:

~~~bash
hostname -I
~~~

You may see an address similar to:

~~~text
192.168.1.50
~~~

That is an example. Your actual address may be different.

You can also inspect network interfaces:

~~~bash
ip -brief address
ip route
~~~

Make a note of the server's LAN IP. We'll use it when connecting from Windows.

### 3.4 Keep the address stable

Home routers usually assign local IP addresses using DHCP. The address can change after a reboot or network reconnect.

A convenient solution is a **DHCP reservation**:

1. Open your router's admin page from your home network.
2. Find LAN, DHCP or Address Reservation settings.
3. Identify the laptop by its hostname or MAC address.
4. Reserve its current IP address.
5. Save the setting.

Router interfaces differ, so follow your router manufacturer's instructions. A DHCP reservation is generally easier for beginners than manually editing Linux network configuration.

### 3.5 Keep the laptop awake

The server must stay powered on while visitors use the website.

- Keep it connected to its charger.
- Keep the ventilation openings clear.
- Check that the fan works.
- Leave the lid open unless you have verified that closing it will not suspend the machine or trap heat.
- Do not disable thermal protections.

---

# Step 4 — Connect remotely with SSH

Here's where things become convenient.

We no longer need to sit in front of the old laptop to control it. We can use another computer.

SSH stands for **Secure Shell**. It provides an encrypted terminal connection to the server.

### 4.1 Make sure SSH is running

**Where:** Ubuntu Server.

Run:

~~~bash
sudo apt update
sudo apt install openssh-server
sudo systemctl enable --now ssh
sudo systemctl status ssh --no-pager
~~~

Look for an active service status.

Official reference: [Ubuntu — OpenSSH Server](https://ubuntu.com/server/docs/how-to/security/openssh-server/).

### 4.2 Connect from Windows Terminal

Open Windows Terminal or PowerShell on your main PC.

Run:

~~~powershell
ssh SERVER_USER@SERVER_IP
~~~

Replace:
- <code>SERVER_USER</code> with the username you created in Ubuntu.
- <code>SERVER_IP</code> with the local IP address you found in Step 3.

Example only:

~~~powershell
ssh prince@192.168.1.50
~~~

The first time you connect, SSH asks you to verify the server's host key. Confirm that the fingerprint belongs to your laptop before accepting it.

Enter your Ubuntu password when prompted. The password may not appear as you type; this is normal.

To disconnect:

~~~bash
exit
~~~

### 4.3 Connect using Termius (optional)

If you'd rather use a graphical interface, try [Termius](https://termius.com/).

1. Install Termius on your PC.
2. Create a new Host.
3. Enter your server's local IP address.
4. Set the port to <code>22</code>.
5. Enter your Ubuntu username.
6. Select password authentication for the initial connection, or configure an SSH key.
7. Verify the host fingerprint and connect.

Windows Terminal is completely sufficient. Termius is just a more visual alternative.

### 4.4 Optional: use an SSH key

An SSH key pair has:
- A **private key**, which stays on your own device.
- A **public key**, which can be added to the server.

**Run in Windows PowerShell:**

~~~powershell
ssh-keygen -t ed25519 -C "home-server-admin"
~~~

Press Enter to accept the default file location, and set a passphrase when prompted.

Display your public key:

~~~powershell
Get-Content "$env:USERPROFILE\.ssh\id_ed25519.pub"
~~~

Copy the entire line beginning with <code>ssh-ed25519</code>.

**Now, inside your Ubuntu SSH session:**

~~~bash
mkdir -p ~/.ssh
chmod 700 ~/.ssh
nano ~/.ssh/authorized_keys
~~~

Paste the public key as a single line, save the file, and exit Nano. Then run:

~~~bash
chmod 600 ~/.ssh/authorized_keys
~~~

Open a **second** Windows Terminal window and test key login:

~~~powershell
ssh -i "$env:USERPROFILE\.ssh\id_ed25519" SERVER_USER@SERVER_IP
~~~

Keep your original SSH session open until the new key-based login works.

> [!IMPORTANT]
> Never share or upload the private key file (<code>id_ed25519</code>). Only the <code>.pub</code> file contains the public key.

---

# Step 5 — Install CloudPanel

We could configure a web server manually, but a hosting control panel makes the first website much easier to manage.

We'll use **CloudPanel**.

- Website: https://www.cloudpanel.io/
- Documentation: https://www.cloudpanel.io/docs/v2/

### 5.1 Check the requirements

CloudPanel currently lists Ubuntu 24.04 as supported. Its published minimum requirements are:

- 1 CPU core
- 2 GB RAM
- 10 GB disk space

For a smoother experience, I recommend 4 GB RAM and at least 20 GB of available storage.

> [!CAUTION]
> CloudPanel expects an empty, dedicated server. Its installer changes system services and server configuration. Do not install it on a laptop that already hosts important services or contains a customized web stack.

### 5.2 Open an administrator shell

Connect to the server over SSH.

Run:

~~~bash
sudo -i
~~~

Your shell should now be running as root. Be careful: root commands can change the entire system.

### 5.3 Update and install prerequisites

**Where:** Ubuntu Server, root shell.

~~~bash
apt update && apt -y upgrade && apt -y install curl wget sudo
~~~

### 5.4 Download the official installer

~~~bash
curl -sS https://installer.cloudpanel.io/ce/v2/install.sh -o install.sh
~~~

### 5.5 Verify the installer checksum

CloudPanel publishes a SHA-256 checksum for its installer. The value below is the one shown in its official documentation on **28 December 2026**. Always re-check the current official installation page before running the installer.

~~~bash
echo "8146dbe0a488e7088b04071b0c34d59aa0ab1fe9dcec382d395fd155c9e6c476 install.sh" | sha256sum -c
~~~

Expected result:

~~~text
install.sh: OK
~~~

> [!CAUTION]
> If the checksum does not match, stop. Do not run the installer. Re-download it and compare the checksum with the current [official CloudPanel installation page](https://www.cloudpanel.io/docs/v2/getting-started/other/).

### 5.6 Install CloudPanel

We'll use MySQL 8.4 for this walkthrough.

**Where:** Ubuntu Server, root shell.

~~~bash
DB_ENGINE=MYSQL_8.4 bash install.sh
~~~

Wait for the installer to finish. Do not interrupt it unless it reports an error.

After a successful installation, remove the downloaded installer:

~~~bash
rm -f install.sh
~~~

### 5.7 Open CloudPanel

On a device connected to the same home network, open your browser and visit:

~~~text
https://SERVER_IP:8443
~~~

Replace <code>SERVER_IP</code> with your server's local IP address.

CloudPanel initially generates a self-signed certificate. Your browser may therefore show a certificate warning when you access the panel through its raw local IP address.

Only proceed when you have confirmed that the address is your own server on your trusted home LAN. Do not treat this as permission to ignore certificate warnings on arbitrary websites.

Create the CloudPanel administrator account with a unique, strong password.

### 5.8 Keep the administration panel private

CloudPanel's admin interface uses port <code>8443</code>.

- Do not publish it through Cloudflare Tunnel.
- Do not create router port forwarding for it.
- Access it from your home LAN or a private Tailscale connection.
- Do not blindly reset or disable the firewall after CloudPanel installation.

More information: [CloudPanel security documentation](https://www.cloudpanel.io/docs/v2/admin-area/security/).

---

# Step 6 — Create and upload your first website

Now comes the fun part: hosting an actual website.

This repository includes a small, responsive demo website inside the <code>example-website/</code> folder.

### 6.1 Create a Static HTML site

**Where:** CloudPanel dashboard.

1. Open **Sites**.
2. Select **Add Site**.
3. Choose **Create a Static HTML Site**.
4. Enter the hostname you plan to use, for example <code>home.example.com</code>.
5. Create the site.
6. Note the generated **Site User** and the site's document root.

A Site User is an SSH user that can upload the website files. CloudPanel stores the user's files under <code>/home/&lt;siteUser&gt;</code>.

Official guide: [CloudPanel — Add Site](https://www.cloudpanel.io/docs/v2/frontend-area/add-site/).

### 6.2 Understand the website folder

The standard CloudPanel site path is:

~~~text
/home/SITE_USER/htdocs/YOUR_DOMAIN/
~~~

For example:

~~~text
/home/prince/htdocs/home.example.com/
~~~

The exact username and folder depend on what CloudPanel created. Confirm the actual path in the panel before uploading.

### 6.3 Download or clone this repository on Windows

**Where:** Windows PowerShell.

If Git is installed:

~~~powershell
git clone https://github.com/nhprince/old-laptop-home-server.git
~~~

This creates a folder named <code>old-laptop-home-server</code>.

Alternatively, use GitHub's **Code → Download ZIP** option and extract the archive.

### 6.4 Upload the sample website using SCP

**Where:** Windows PowerShell, from the parent directory that contains the cloned <code>old-laptop-home-server</code> folder.

~~~powershell
scp .\old-laptop-home-server\example-website\index.html .\old-laptop-home-server\example-website\styles.css .\old-laptop-home-server\example-website\script.js SITE_USER@SERVER_IP:/home/SITE_USER/htdocs/YOUR_DOMAIN/
~~~

Replace:
- <code>SITE_USER</code> with the Site User created by CloudPanel.
- <code>SERVER_IP</code> with the laptop's local IP.
- <code>YOUR_DOMAIN</code> with the exact site folder name shown by CloudPanel.

If your Windows folder is somewhere else, adjust the local file paths.

You can also upload the files using Termius SFTP or another SFTP client.

### 6.5 Check the uploaded files

The site's document root should contain:

~~~text
YOUR_DOMAIN/
├── index.html
├── styles.css
└── script.js
~~~

Make sure the three files are directly inside the document root. Do not leave them inside an extra nested <code>example-website</code> folder.

### 6.6 Test the website locally

Open the site using the hostname you configured in CloudPanel.

The site may not be publicly reachable yet. That's expected — we'll connect it to Cloudflare next.

The demo page should display:

**"This website lives on an old laptop."**

If you see a default page or a 404 error, re-check the hostname, document root and uploaded files.

---

# Step 7 — Make the website public with Cloudflare Tunnel

This is the big reveal.

Our website currently runs on the laptop. We want people outside our home network to access it through a normal domain.

We could start dealing with router port forwarding and public IP addresses, but we'll use **Cloudflare Tunnel** instead.

Cloudflare Tunnel creates an outbound connection from the laptop to Cloudflare. Visitors connect to Cloudflare, and Cloudflare sends the request through the tunnel to our website.

No inbound router port-forwarding rule is required.

Official documentation:
- [Cloudflare Tunnel — get started](https://developers.cloudflare.com/tunnel/get-started/)
- [Cloudflare origin parameters](https://developers.cloudflare.com/tunnel/reference/origin-parameters/)
- [Troubleshoot HTTPS origins](https://developers.cloudflare.com/tunnel/troubleshooting/https-origins/)

### 7.1 What you need

- A Cloudflare account.
- A domain you control.
- The domain added to Cloudflare and active on Cloudflare nameservers.
- Your website already created in CloudPanel.

A custom domain usually costs money. Cloudflare Tunnel does not automatically give you a registered domain.

### 7.2 Create an Origin CA certificate

CloudPanel's Static HTML site redirects HTTP requests to HTTPS by default. If Cloudflare Tunnel sends requests to an HTTP origin that redirects to HTTPS, you can create an <code>ERR_TOO_MANY_REDIRECTS</code> loop.

We'll connect to the origin using HTTPS and keep certificate verification enabled.

**Where:** Cloudflare dashboard.

1. Open **SSL/TLS → Origin Server**.
2. Select **Create Certificate**.
3. Generate the key pair with Cloudflare.
4. Choose **RSA** for this guide.
5. Add the exact hostname created in CloudPanel, for example <code>home.example.com</code>.
6. Choose the validity period.
7. Create the certificate.
8. Copy or download the Origin Certificate and its Private Key.
9. Store the Private Key securely.

> [!CAUTION]
> The Origin Certificate Private Key is secret. Do not upload it to GitHub, paste it into a public issue, or show it in a screen recording. The key is not the same as the public CA root certificate.

Cloudflare Origin CA certificates are designed for the Cloudflare-to-origin connection. A visitor connecting directly to your origin may not trust that certificate without Cloudflare in the path.

### 7.3 Import the certificate into CloudPanel

**Where:** CloudPanel dashboard, accessed from your home network.

1. Open the website you created.
2. Open its **SSL/TLS** section.
3. Select **Actions → Import Certificate**.
4. Paste the Origin Certificate Private Key into the Private Key field.
5. Paste the Origin Certificate into the Certificate field.
6. If a Certificate Chain is required, use the chain material specified by Cloudflare for the certificate you created; do not substitute a private key or an unrelated certificate.
7. Select **Import and Install**.

The certificate must cover the exact public hostname visitors will use.

Official reference: [CloudPanel SSL/TLS Certificates](https://www.cloudpanel.io/docs/v2/frontend-area/tls/).

### 7.4 Install the matching Cloudflare Origin CA root

The Tunnel connector needs to trust the private CA that signed the origin certificate.

For the RSA certificate used in this guide, Cloudflare publishes this root certificate:

https://developers.cloudflare.com/ssl/static/origin_ca_rsa_root.pem

**Where:** Ubuntu Server.

~~~bash
sudo install -d -m 755 /etc/cloudflared/certs
sudo curl -fsSL https://developers.cloudflare.com/ssl/static/origin_ca_rsa_root.pem -o /etc/cloudflared/certs/cloudflare-origin-ca.pem
sudo chmod 644 /etc/cloudflared/certs/cloudflare-origin-ca.pem
~~~

If you chose an ECC Origin Certificate instead, use the matching ECC root:

https://developers.cloudflare.com/ssl/static/origin_ca_ecc_root.pem

The root certificate is public. The Origin Certificate Private Key must remain secret.

### 7.5 Create a Cloudflare Tunnel

**Where:** Cloudflare dashboard.

1. Open **Networking → Tunnels**.
2. Select **Create Tunnel**.
3. Give it a name such as <code>home-laptop</code>.
4. Select the server's operating system and architecture.
5. Cloudflare will display installation commands for <code>cloudflared</code>.
6. Copy the commands generated for your server and run them in an Ubuntu terminal.
7. Wait for the connector to connect.

The dashboard should show the Tunnel as **Healthy**.

> [!WARNING]
> The connector installation command may contain a secret Tunnel token. Run it on your server, but never commit it to GitHub or include it in screenshots, recordings or public comments.

A Healthy status only confirms that the connector is connected to Cloudflare. It does not prove that your website or origin certificate is configured correctly.

### 7.6 Add the public website route

**Where:** Cloudflare dashboard.

1. Open your Tunnel.
2. Go to **Routes**.
3. Select **Add route → Published application**.
4. Enter your public hostname, for example <code>home.example.com</code>.
5. Set the Service URL to:

~~~text
https://localhost:443
~~~

This assumes CloudPanel's web server is listening on local HTTPS port 443 on the same laptop as <code>cloudflared</code>.

Now expand **Additional application settings**.

#### HTTP settings

Set **HTTP Host Header** to the exact public hostname:

~~~text
home.example.com
~~~

This tells CloudPanel which website (virtual host) should receive the request.

#### TLS settings

Set **Origin Server Name** to the hostname covered by your Origin Certificate:

~~~text
home.example.com
~~~

Set **CA Pool** to the file we installed:

~~~text
/etc/cloudflared/certs/cloudflare-origin-ca.pem
~~~

Keep **Disable TLS certificate verification** turned **OFF**.

Save the route.

These settings are important:
- Service URL chooses the local HTTPS service.
- HTTP Host Header selects the website hosted by CloudPanel.
- Origin Server Name tells <code>cloudflared</code> which hostname to expect in the origin certificate.
- CA Pool tells <code>cloudflared</code> which private CA to trust.

See [Cloudflare's origin parameter reference](https://developers.cloudflare.com/tunnel/reference/origin-parameters/).

### 7.7 Check the local HTTPS origin

Before testing the public URL, make sure the laptop's web server responds locally.

**Where:** Ubuntu Server.

Replace <code>home.example.com</code> with your hostname:

~~~bash
curl --cacert /etc/cloudflared/certs/cloudflare-origin-ca.pem --resolve home.example.com:443:127.0.0.1 https://home.example.com/
~~~

A successful response should contain the HTML of your sample website.

You can also inspect the TLS certificate:

~~~bash
openssl s_client -connect 127.0.0.1:443 -servername home.example.com -brief </dev/null
~~~

If the local origin does not work, fix that first. A Healthy Tunnel cannot repair a broken website or invalid origin certificate.

### 7.8 Test the public website

1. Confirm that the Tunnel is Healthy.
2. Open your public hostname in a browser.
3. Test from a phone using **mobile data**, not your home Wi-Fi.
4. Confirm that the page loads over HTTPS.
5. Check that the browser shows a valid certificate.

You should now have a website hosted on your own old laptop and available through a normal public hostname.

> [!IMPORTANT]
> Only publish the website through Cloudflare Tunnel. Do not create public routes for CloudPanel administration (port 8443), SSH (port 22), databases, or other private services.

---

# Step 8 — Optional: private remote access with Tailscale

Cloudflare Tunnel makes the website public. Tailscale solves a different problem: it lets **your own devices** reach each other privately.

You do not need Tailscale to publish the website.

Official documentation: [Install Tailscale on Linux](https://tailscale.com/docs/install/linux).

### 8.1 Install Tailscale

**Where:** Ubuntu Server, through your existing SSH session.

Read the current official installation guide, then run the official installation script:

~~~bash
curl -fsSL https://tailscale.com/install.sh | sh
~~~

Join your private network:

~~~bash
sudo tailscale up
~~~

Open the authentication URL shown in the terminal and sign in to your Tailscale account.

### 8.2 Find the server's Tailscale address

Run:

~~~bash
tailscale ip -4
~~~

Note the address displayed.

### 8.3 Connect your other device

1. Install Tailscale on your Windows PC or phone.
2. Sign in to the same Tailnet.
3. Make sure both devices appear as connected.

Official downloads: https://tailscale.com/download

### 8.4 SSH privately from anywhere

**Where:** Windows PowerShell.

~~~powershell
ssh SERVER_USER@TAILSCALE_IP
~~~

Replace the placeholders with your Ubuntu username and the Tailscale IP shown on the server.

You can also add this address as another SSH host in Termius.

### 8.5 Access CloudPanel privately

If CloudPanel is listening on port 8443 and the server firewall permits access from your Tailnet, you can open:

~~~text
https://TAILSCALE_IP:8443
~~~

Use this only on your private network. Do not create a public Cloudflare Tunnel route for the CloudPanel dashboard.

---

# Step 9 — Security and maintenance

A working server is not automatically a secure server. Keep the following rules in mind.

### Keep administration private

- Do not publish CloudPanel's admin port <code>8443</code>.
- Do not expose SSH port <code>22</code> publicly.
- Do not configure router port forwarding for this project.
- Keep the CloudPanel dashboard accessible only from your LAN or private Tailscale network.
- Publish only the intended website through Cloudflare Tunnel.
- Follow CloudPanel's firewall guidance. Do not blindly reset, disable or replace its firewall rules.

### Protect credentials

- Use unique passwords for Ubuntu and CloudPanel.
- Prefer SSH keys for regular administration.
- Store private SSH keys only on your own device.
- Never publish Cloudflare Tunnel tokens.
- Never publish Cloudflare Origin Certificate private keys.
- Do not commit passwords, <code>.env</code> files or API tokens to GitHub.
- Enable multi-factor authentication on Cloudflare and Tailscale.

If a secret is accidentally published, revoke or rotate it. Deleting it in a later commit does not remove it from the Git history.

### Update Ubuntu

**Where:** Ubuntu Server.

~~~bash
sudo apt update
sudo apt full-upgrade
~~~

Read the proposed changes before confirming. Reboot during a maintenance window if necessary:

~~~bash
sudo reboot
~~~

Follow CloudPanel's separate update documentation for its own services and components.

### Monitor server resources

Run:

~~~bash
uptime
free -h
df -h
top
~~~

Watch memory, storage, CPU load, unexpected reboots, cooling and disk health.

### Keep backups

Keep a separate copy of:
- Website files.
- Database dumps (if you add a database later).
- Important configuration.
- A secure record of your domain and service setup.

Do not keep the only backup on the same laptop. A failed drive could destroy both the server and its backup.

### Understand the limitations

Your website becomes unavailable when:
- The laptop is turned off or suspended.
- Electricity goes out.
- Your internet connection or router fails.
- The web server or Tunnel connector stops.
- A certificate expires or configuration breaks.

This is an excellent way to learn Linux, networking and self-hosting. It is not a replacement for redundant production hosting.

---

# Troubleshooting

Work from the nearest failing point. Change one thing at a time.

## SSH: connection timed out

Check:
- The laptop is on.
- Both devices can reach the same network.
- You are using the current server IP.
- The server has not entered sleep mode.

On Ubuntu:

~~~bash
hostname -I
ip route
sudo systemctl status ssh --no-pager
~~~

## SSH: connection refused

On Ubuntu:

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

## SSH: permission denied

Check the username and authentication method. If using a key, confirm the public key is in the correct user's <code>~/.ssh/authorized_keys</code> and that the permissions are restrictive.

## CloudPanel dashboard does not load

- Confirm you are using <code>https://SERVER_IP:8443</code>.
- Confirm the server is online.
- Check that you are on the home LAN or private Tailscale network.
- Confirm the installation completed successfully.
- Do not expose port 8443 publicly to solve the problem.

## Website shows a default page or 404

- Confirm the correct hostname was created in CloudPanel.
- Confirm the actual document root.
- Confirm <code>index.html</code>, <code>styles.css</code> and <code>script.js</code> are directly inside that folder.
- Check that you did not upload the files into an extra nested folder.

## Website returns 403 Forbidden

Possible causes include incorrect ownership or file permissions, a missing index file or an incorrect document root.

Do not fix this using <code>chmod -R 777</code>. Inspect the Site User and follow CloudPanel's file ownership guidance.

## Cloudflare Tunnel is Healthy but the site does not load

A Healthy Tunnel only confirms that <code>cloudflared</code> is connected to Cloudflare. It does not prove the local origin works.

On Ubuntu:

~~~bash
sudo systemctl status cloudflared --no-pager
sudo journalctl -u cloudflared -n 80 --no-pager
~~~

Check:
- The correct public hostname.
- The correct Service URL (<code>https://localhost:443</code>).
- The HTTP Host Header.
- The Origin Server Name.
- The CA Pool path.
- The origin certificate's hostname.
- That TLS verification remains enabled.

## ERR_TOO_MANY_REDIRECTS

CloudPanel redirects HTTP requests to HTTPS by default. If the Tunnel sends requests to an HTTP origin that redirects to HTTPS, a redirect loop can occur.

Use an HTTPS origin and configure the Tunnel's TLS settings as described in Step 7. Do not switch Cloudflare to Flexible mode as a blind fix.

## x509 or certificate errors

- Confirm the Origin Certificate covers the public hostname.
- Confirm Origin Server Name matches the certificate hostname.
- Confirm the CA Pool points to the matching Cloudflare Origin CA root.
- Keep Disable TLS certificate verification turned off.

## The website stops working after reboot

Check whether the laptop booted and whether the relevant services are active:

~~~bash
sudo systemctl status cloudflared --no-pager
sudo journalctl -u cloudflared -b --no-pager
~~~

Also confirm the laptop has internet access and that it has not gone to sleep.

### When asking for help

Share the Ubuntu version, the step that failed, the exact non-sensitive error message and relevant diagnostic output.

Redact private IP addresses, personal domains, usernames, tokens and all credentials. Never share private keys or Cloudflare Tunnel tokens.

---

# You're done!

You have turned an old laptop into a home web server, installed Linux, connected remotely, deployed a website with CloudPanel, and published it through Cloudflare Tunnel.

Now you can experiment with:
- Hosting more static websites.
- Running PHP, Node.js or Python applications.
- Learning Docker.
- Building a private file server.
- Monitoring your home network.
- Running your own development services.

<p align="center">
  <strong>BUILD. EXPERIMENT. LEARN.</strong><br>
  <sub>Useful technology, made simple.</sub>
</p>

---

## Optional resources

The whole primary tutorial is above. These files are here for people who want additional detail — they are not required to complete the main walkthrough.

| Resource | What's inside |
|---|---|
| [Architecture diagram](assets/architecture.svg) | Public website flow and private administration route |
| [Command reference](COMMANDS.md) | Common commands collected on one page |
| [Full architecture notes](ARCHITECTURE.md) | Explanation of the network layout and ports |
| [Extra step-by-step chapters](docs/) | Deeper notes for each phase |
| [Troubleshooting guide](docs/10-troubleshooting.md) | More detailed diagnostic suggestions |
| [Diagnostic scripts](commands/) | Read-only system, web-origin and Tunnel checks |
| [Example website](example-website/) | The files uploaded in Step 6 |
| [Video recording checklist](video/recording-checklist.md) | Recording and final QA checklist |
| [Official sources and version notes](SOURCES.md) | Vendor documentation used for this guide |
| [Security policy](SECURITY.md) | Secret handling and responsible reporting |

## Technical verification status

The steps and version-specific details were reviewed against official vendor documentation on **28 December 2026**. The complete Ubuntu → CloudPanel → Cloudflare Tunnel setup has **not yet been independently tested end-to-end on a physical laptop** as part of this repository update.

Before relying on it for an important website, test the complete sequence on a clean, disposable server. In particular, verify:
- The CloudPanel installer and checksum are still current.
- The imported origin certificate matches the hostname.
- The local HTTPS origin responds correctly.
- Cloudflare Tunnel reaches the correct CloudPanel virtual host.
- The public website works from mobile data.
- SSH and CloudPanel administration are not publicly exposed.

This is a learning project, and the guide should remain honest about what has and has not been tested.

## Official documentation

- [Ubuntu Server](https://ubuntu.com/server/docs/)
- [Ubuntu Server installation](https://ubuntu.com/server/docs/tutorial/basic-installation/)
- [OpenSSH Server](https://ubuntu.com/server/docs/how-to/security/openssh-server/)
- [CloudPanel requirements](https://www.cloudpanel.io/docs/v2/requirements/)
- [CloudPanel installation](https://www.cloudpanel.io/docs/v2/getting-started/other/)
- [CloudPanel — Add Site](https://www.cloudpanel.io/docs/v2/frontend-area/add-site/)
- [CloudPanel SSL/TLS](https://www.cloudpanel.io/docs/v2/frontend-area/tls/)
- [CloudPanel security](https://www.cloudpanel.io/docs/v2/admin-area/security/)
- [Cloudflare Tunnel setup](https://developers.cloudflare.com/tunnel/get-started/)
- [Cloudflare origin parameters](https://developers.cloudflare.com/tunnel/reference/origin-parameters/)
- [Cloudflare HTTPS-origin troubleshooting](https://developers.cloudflare.com/tunnel/troubleshooting/https-origins/)
- [Tailscale Linux installation](https://tailscale.com/docs/install/linux)
- [Termius](https://termius.com/)

---

<p align="center">
  Made to help more people experiment with technology.<br>
  <strong>NH Prince Pradhan · <a href="https://nhprince.me">nhprince.me</a></strong>
</p>