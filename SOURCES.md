# Sources and version notes

This project favors vendor documentation over random copy-pasted commands.

**Documentation review date:** 28 December 2026  
**Primary OS baseline:** Ubuntu Server 24.04 LTS  
**CloudPanel line:** CloudPanel v2 manual installation flow  
**Tunnel mode:** remotely managed Cloudflare Tunnel with an HTTPS origin

## Official references

### Ubuntu

- [Ubuntu Server download](https://ubuntu.com/download/server)
- [Ubuntu Server documentation](https://ubuntu.com/server/docs/)
- [Basic installation](https://ubuntu.com/server/docs/tutorial/basic-installation/)
- [OpenSSH Server](https://ubuntu.com/server/docs/how-to/security/openssh-server/)
- [Networking](https://ubuntu.com/server/docs/how-to/networking/)
- [Firewall](https://ubuntu.com/server/docs/how-to/security/firewalls/)

### CloudPanel

- [Requirements](https://www.cloudpanel.io/docs/v2/requirements/)
- [Manual installation](https://www.cloudpanel.io/docs/v2/getting-started/other/)
- [Add a site](https://www.cloudpanel.io/docs/v2/frontend-area/add-site/)
- [SSL/TLS certificates](https://www.cloudpanel.io/docs/v2/frontend-area/tls/)
- [Admin security](https://www.cloudpanel.io/docs/v2/admin-area/security/)
- [Root user commands](https://www.cloudpanel.io/docs/v2/cloudpanel-cli/root-user-commands/)

The CloudPanel installer checksum in <code>docs/05-install-cloudpanel.md</code> was copied from the official manual installation page on the review date. It may change. Re-check the official page immediately before downloading and executing the installer.

### Cloudflare

- [Tunnel overview](https://developers.cloudflare.com/cloudflare-one/networks/connectors/cloudflare-tunnel/)
- [Get started](https://developers.cloudflare.com/tunnel/get-started/)
- [Published application protocols](https://developers.cloudflare.com/cloudflare-one/networks/connectors/cloudflare-tunnel/routing-to-tunnel/protocols/)
- [Tunnel origin parameters (HTTP Host Header, Origin Server Name, CA Pool)](https://developers.cloudflare.com/tunnel/reference/origin-parameters/)
- [Troubleshoot HTTPS origins](https://developers.cloudflare.com/tunnel/troubleshooting/https-origins/)
- [Tunnel common errors](https://developers.cloudflare.com/cloudflare-one/networks/connectors/cloudflare-tunnel/troubleshoot-tunnels/common-errors/)
- [Origin CA](https://developers.cloudflare.com/ssl/origin-configuration/origin-ca/)
- [Cloudflare Origin RSA root certificate](https://developers.cloudflare.com/ssl/static/origin_ca_rsa_root.pem)
- [Cloudflare Origin ECC root certificate](https://developers.cloudflare.com/ssl/static/origin_ca_ecc_root.pem)

### Tailscale and Termius

- [Tailscale Linux installation](https://tailscale.com/docs/install/linux)
- [Tailscale downloads](https://tailscale.com/download)
- [Termius](https://termius.com/)

## Why the guide uses an HTTPS origin

CloudPanel's Static HTML site documentation states that HTTP requests are redirected to HTTPS by default. Cloudflare documents that an HTTP Tunnel Service URL can cause <code>ERR_TOO_MANY_REDIRECTS</code> when the origin redirects HTTP to HTTPS.

The recommended walkthrough therefore uses:
- A Cloudflare Origin CA certificate installed on the CloudPanel site.
- An HTTPS local Tunnel Service URL (<code>https://127.0.0.1:443</code>).
- Origin Server Name set to the hostname covered by the certificate.
- A CA Pool containing the matching Cloudflare Origin CA root.
- TLS certificate verification enabled.

Do not use <code>noTLSVerify</code> as a permanent workaround.

## Verification statement

The sources and command syntax were reviewed on the date above. The complete flow was **not** installed and tested on a physical laptop as part of creating this repository. CloudPanel installation, certificate import, NGINX origin behavior and the exact Tunnel route must be tested on a clean disposable server before calling the walkthrough fully validated.

When a provider changes a dashboard label or command, follow its current official documentation and update this repository.