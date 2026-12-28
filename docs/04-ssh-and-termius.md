# 04 — Connect with SSH and Termius

[← First boot & network](03-first-boot-network.md) · [Next: CloudPanel →](05-install-cloudpanel.md)

SSH lets you operate the laptop from another device without leaving a keyboard and monitor connected.

## 1. Confirm that OpenSSH Server is installed

**Where:** Ubuntu server terminal.

~~~bash
sudo apt update
sudo apt install openssh-server
sudo systemctl enable --now ssh
sudo systemctl status ssh --no-pager
~~~

Expected result: the SSH service should show as active. Press <code>q</code> if you enter a pager.

Official reference: [Ubuntu — OpenSSH Server](https://ubuntu.com/server/docs/how-to/security/openssh-server/).

## 2. Connect from Windows Terminal

**Where:** Windows PowerShell or Windows Terminal on your administrator PC.

~~~powershell
ssh SERVER_USER@SERVER_IP
~~~

Replace both placeholders. Example only:

~~~powershell
ssh prince@192.168.1.50
~~~

On first connection, SSH asks whether to trust the server's host key. Verify that the fingerprint belongs to your server (compare it with the server console) before accepting. Type <code>yes</code> only when you trust the host.

Enter the Ubuntu user's password. The password may not appear while you type; that is normal.

To leave the remote session:

~~~bash
exit
~~~

## 3. Connect with Termius (optional)

Termius is a graphical SSH client. Windows Terminal is already enough; Termius is simply an alternative.

1. Install Termius from [termius.com](https://termius.com/).
2. Create a new Host.
3. Address: your server's LAN IP.
4. Port: <code>22</code>.
5. Username: your Ubuntu username.
6. Authentication: use your password for the first connection, or configure a key.
7. Verify the host fingerprint and connect.

Do not save an important server password in a shared or public computer profile.

## 4. Set up an SSH key from Windows

An SSH key pair contains:
- A **private key** that stays on your administrator device.
- A **public key** that can be added to the server.

**Where:** Windows PowerShell.

~~~powershell
ssh-keygen -t ed25519 -C "home-server-admin"
~~~

Press Enter to use the default path, and set a passphrase when prompted.

Show the public key:

~~~powershell
Get-Content "$env:USERPROFILE\.ssh\id_ed25519.pub"
~~~

Copy the entire line beginning with <code>ssh-ed25519</code>.

**Where:** your Ubuntu SSH session.

~~~bash
mkdir -p ~/.ssh
chmod 700 ~/.ssh
nano ~/.ssh/authorized_keys
~~~

Paste the public key as one line, save and exit Nano. Then:

~~~bash
chmod 600 ~/.ssh/authorized_keys
~~~

Open a **second** PowerShell window and test key login:

~~~powershell
ssh -i "$env:USERPROFILE\.ssh\id_ed25519" SERVER_USER@SERVER_IP
~~~

Do not delete your working password session yet. Keep it open until you have proven that key authentication works.

## 5. Important safety rule

Do not disable password authentication or change SSH configuration as part of this beginner walkthrough. Key-only authentication can be a useful hardening step, but it should be done only after confirming key login, validating the SSH config with <code>sudo sshd -t</code>, and ensuring you have console access in case of a mistake.

Never share the private key file. The file without <code>.pub</code> is private.

## Troubleshooting

- **Connection timed out:** check that both devices are on a reachable network and verify the server IP.
- **Connection refused:** check <code>sudo systemctl status ssh</code> on the server.
- **Permission denied:** verify the username and authentication method.
- **Host identification has changed:** do not blindly delete the warning. Confirm that the server was reinstalled or its host key legitimately changed before updating your known-host entry.

[Next: install CloudPanel →](05-install-cloudpanel.md)