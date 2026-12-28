# 06 — Deploy the sample website

[← Install CloudPanel](05-install-cloudpanel.md) · [Next: Cloudflare Tunnel →](07-cloudflare-tunnel.md)

Now we will host the sample site included in this repository.

## 1. Create a Static HTML site in CloudPanel

**Where:** CloudPanel browser dashboard, reachable from your LAN.

1. Open **Sites**.
2. Choose **Add Site**.
3. Select **Create a Static HTML Site**.
4. Enter the domain name you plan to use, such as <code>home.example.com</code>.
5. Create the site.
6. Note the generated **Site User** and the site's file location.

CloudPanel's documentation says the Site User is an SSH user and is used to upload HTML files. Static HTML sites also redirect HTTP to HTTPS by default. See [CloudPanel — Add Site](https://www.cloudpanel.io/docs/v2/frontend-area/add-site/).

For this step, the domain does not need to be publicly reachable yet. It must be a domain/hostname you control for the later Tunnel setup.

## 2. Find the site's document root

The document root is the folder from which the web server serves the website files.

CloudPanel's standard site directory layout is under:

~~~text
/home/SITE_USER/htdocs/YOUR_DOMAIN/
~~~

Confirm the exact path in CloudPanel or by logging in as the site user. Do not assume every site uses an identical root if you changed the defaults.

**Where:** SSH from Windows to the site user.

~~~powershell
ssh SITE_USER@SERVER_IP
~~~

Then on the server:

~~~bash
pwd
ls -la
ls -la ~/htdocs
~~~

If the site directory shown by CloudPanel is not the path above, use the actual path from the panel.

## 3. Upload this repository's sample website

### Option A — SCP from Windows

First clone or download this public repository on your Windows PC.

**Where:** Windows PowerShell, from the parent directory that contains the cloned repository folder named `old-laptop-home-server`.

~~~powershell
scp .\old-laptop-home-server\example-website\index.html .\old-laptop-home-server\example-website\styles.css .\old-laptop-home-server\example-website\script.js SITE_USER@SERVER_IP:/home/SITE_USER/htdocs/YOUR_DOMAIN/
~~~

Replace the placeholders and adjust the local path if your repository folder has a different name. The final remote directory must be the site's actual document root from CloudPanel.

If you prefer a graphical interface, use Termius SFTP or WinSCP.

### Option B — Termius SFTP

1. Connect to the server using the CloudPanel Site User.
2. Open the SFTP file browser.
3. Navigate to the site's actual document root.
4. Upload <code>index.html</code>, <code>styles.css</code> and <code>script.js</code>.
5. Confirm that the three files are in the document root, not inside an extra nested <code>example-website</code> folder.

## 4. Check the file layout

The document root should contain:

~~~text
YOUR_DOMAIN/
├── index.html
├── styles.css
└── script.js
~~~

If you uploaded the files into a nested folder, move them into the actual document root using the site user or the panel's file manager.

## 5. Test the site on the local network

Open the site through the hostname you configured in CloudPanel. Depending on your DNS state and local network, you may need to use the CloudPanel preview or local host resolution method recommended by CloudPanel.

Do not test the website by publishing the admin panel.

If the domain already points at Cloudflare Tunnel, complete the certificate and Tunnel steps in the next guide before expecting public access.

## 6. What does the site contain?

The example website is a small responsive landing page that says the server is hosted on an old laptop. It has no database, no backend and no build step.

This keeps the first deployment focused on the web server rather than application complexity.

[Next: publish with Cloudflare Tunnel →](07-cloudflare-tunnel.md)