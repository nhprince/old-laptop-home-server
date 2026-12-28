# 07 — Publish the website with Cloudflare Tunnel

[← Deploy the site](06-deploy-static-site.md) · [Next: Tailscale (optional) →](08-tailscale.md)

This chapter makes the website reachable from the public internet without opening inbound ports on your home router.

Official documentation:
- [Cloudflare Tunnel — get started](https://developers.cloudflare.com/tunnel/get-started/)
- [Published application routes](https://developers.cloudflare.com/cloudflare-one/networks/connectors/cloudflare-tunnel/routing-to-tunnel/protocols/)
- [Troubleshoot HTTPS origins](https://developers.cloudflare.com/tunnel/troubleshooting/https-origins/)
- [Cloudflare Origin CA](https://developers.cloudflare.com/ssl/origin-configuration/origin-ca/)

## Important prerequisites

You need:
- A Cloudflare account.
- A domain added to Cloudflare and active on Cloudflare nameservers.
- The website already created in CloudPanel.
- The website's exact public hostname, e.g. <code>home.example.com</code>.
- Administrative access to the Cloudflare and CloudPanel dashboards.

Cloudflare's normal custom-hostname Tunnel workflow requires a domain on Cloudflare. A domain registration may cost money.

## Understand the two different connections

- **Visitor → Cloudflare:** public HTTPS connection.
- **Cloudflare → cloudflared → origin:** the tunnel and local origin connection.

Cloudflare Tunnel's connector initiates outbound connections to Cloudflare. The router does not need an inbound port-forwarding rule for the website.

A Tunnel marked **Healthy** means the connector is connected. It does not prove the local website or origin certificate works.

## 1. Create an Origin CA certificate

CloudPanel's Static HTML site redirects HTTP to HTTPS by default. If the Tunnel sends traffic to an HTTP origin that redirects to HTTPS, visitors can encounter <code>ERR_TOO_MANY_REDIRECTS</code>.

For this guide, use an HTTPS origin and keep certificate verification enabled.

**Where:** Cloudflare dashboard.

1. Open **SSL/TLS → Origin Server**.
2. Select **Create Certificate**.
3. Generate a key pair with Cloudflare.
4. Choose RSA or ECC.
5. Add the exact hostname you created in CloudPanel, e.g. <code>home.example.com</code>.
6. Choose a validity period appropriate for your project.
7. Create the certificate.
8. Copy or download the Origin Certificate and Private Key and store them securely.

> [!CAUTION]
> Cloudflare shows the private key only during creation. Store it securely. Never upload it to GitHub, paste it into a public issue, or include it in a screen recording.

An Origin CA certificate is intended for the connection between Cloudflare and your origin. It is not a browser-trusted certificate when visitors connect directly to the origin without Cloudflare.

## 2. Import the certificate into CloudPanel

**Where:** CloudPanel dashboard, on your own LAN.

1. Open the site you created.
2. Open its **SSL/TLS** section.
3. Choose **Actions → Import Certificate**.
4. Paste the private key into the Private Key field.
5. Paste the Origin Certificate into the Certificate field.
6. If the panel asks for a certificate chain, follow the current CloudPanel/Cloudflare instructions for the certificate you generated.
7. Import and install the certificate.

Check the site certificate details. The certificate must cover the exact hostname visitors will use.

## 3. Save the Cloudflare Origin CA root certificate

The Tunnel connector needs to trust the CA that issued the origin certificate.

For an RSA Origin CA certificate, Cloudflare publishes this root certificate:

https://developers.cloudflare.com/ssl/static/origin_ca_rsa_root.pem

**Where:** Ubuntu server.

~~~bash
sudo install -d -m 755 /etc/cloudflared/certs
sudo curl -fsSL https://developers.cloudflare.com/ssl/static/origin_ca_rsa_root.pem -o /etc/cloudflared/certs/cloudflare-origin-ca.pem
sudo chmod 644 /etc/cloudflared/certs/cloudflare-origin-ca.pem
~~~

If you selected ECC when generating the Origin Certificate, use Cloudflare's ECC root instead:

https://developers.cloudflare.com/ssl/static/origin_ca_ecc_root.pem

Use the matching root CA. The root certificate is public; the Origin **Private Key** is not.

## 4. Create a remotely managed Tunnel

**Where:** Cloudflare dashboard.

1. Go to **Networking → Tunnels**.
2. Select **Create Tunnel**.
3. Give it a descriptive name such as <code>home-laptop</code>.
4. Select the server operating system and CPU architecture.
5. Cloudflare will display installation commands for the connector.
6. Follow the commands shown for your machine.

The generated command can contain a sensitive Tunnel token. Run it on your server, but never commit it to the repository, record it in a tutorial, or share it in a screenshot.

Once connected, the dashboard should show the Tunnel as **Healthy**.

## 5. Add the website route

**Where:** Cloudflare dashboard.

1. Open your Tunnel.
2. Open **Routes**.
3. Choose **Add route → Published application**.
4. Set the hostname to the exact website hostname, e.g. <code>home.example.com</code>.
5. Set the Service URL to:

~~~text
https://127.0.0.1:443
~~~

This assumes CloudPanel's web server listens on local port 443 on the same laptop where <code>cloudflared</code> is installed.

6. Expand **Additional application settings → HTTP**. Set **HTTP Host Header** to the public site hostname, e.g. <code>home.example.com</code>. This tells CloudPanel which virtual host should receive the request.
7. Expand **Additional application settings → TLS**.
8. Set **Origin Server Name** to the hostname on the CloudPanel certificate, e.g. <code>home.example.com</code>.
9. Set **CA Pool** to:

~~~text
/etc/cloudflared/certs/cloudflare-origin-ca.pem
~~~

10. Keep **Disable TLS certificate verification** turned **OFF**.
11. Save the route.

The route uses HTTPS to the local origin. This avoids the common loop where an HTTP origin redirects every request to HTTPS.

## 6. Set the Cloudflare encryption mode

**Where:** Cloudflare dashboard.

If the origin uses a valid Cloudflare Origin CA certificate, set the zone's SSL/TLS encryption mode to **Full (strict)**.

The Tunnel route's origin TLS verification is a separate setting from the zone's SSL/TLS mode. Keep both correctly configured.

## 7. Test the origin locally

**Where:** Ubuntu server.

~~~bash
curl --resolve home.example.com:443:127.0.0.1 https://home.example.com/
~~~

Replace the hostname with your actual one.

If curl does not trust the Cloudflare Origin CA on your server, pass the CA file explicitly:

~~~bash
curl --cacert /etc/cloudflared/certs/cloudflare-origin-ca.pem --resolve home.example.com:443:127.0.0.1 https://home.example.com/
~~~

A successful response should contain the sample website HTML.

You can also inspect the TLS certificate:

~~~bash
openssl s_client -connect 127.0.0.1:443 -servername home.example.com -brief </dev/null
~~~

## 8. Test the public website

1. Confirm the Tunnel status is Healthy.
2. Open the hostname from a device outside the home Wi-Fi, such as a phone using mobile data.
3. Confirm the page loads over HTTPS.
4. Check that the browser certificate is valid.
5. Check that the CloudPanel admin interface is not publicly reachable through this hostname.

## Troubleshooting notes

### Tunnel Healthy, website unavailable

Healthy confirms the connector reached Cloudflare. It does not verify the route or origin. Check:
- Correct local service URL and port.
- CloudPanel site is running.
- Certificate matches the hostname.
- Origin Server Name is correct.
- CA Pool path is readable and points to the matching CA root.
- Tunnel logs for connection or x509 errors.

### ERR_TOO_MANY_REDIRECTS

CloudPanel's site may redirect HTTP to HTTPS. Use the HTTPS Service URL when the origin is listening on HTTPS. Do not route to HTTP and expect Cloudflare's zone SSL mode to fix the local redirect.

### x509 certificate error

Confirm the origin certificate includes the exact hostname and that the matching Cloudflare Origin CA root is configured in the route's CA Pool. Do not leave TLS verification disabled as a workaround.

### Tunnel disconnected after reboot

Check the connector service state and logs:

~~~bash
sudo systemctl status cloudflared --no-pager
sudo journalctl -u cloudflared -n 80 --no-pager
~~~

The Cloudflare dashboard's generated service installation steps should install the connector as a persistent service. Follow the current official instructions for your connector version.

## Security reminder

Only route the website hostname through this Tunnel. Do not create published application routes for:
- CloudPanel administration (port 8443).
- SSH (port 22).
- Database ports.
- Other private services.

[Next: optional private administration with Tailscale →](08-tailscale.md)