# Command helpers

These scripts are intentionally small and mostly read-only. They help collect basic diagnostic information without changing server configuration.

## Run them

**Where:** Ubuntu Server, from the cloned repository folder.

Make the scripts executable once:

~~~bash
chmod +x commands/*.sh
~~~

Run a script:

~~~bash
./commands/inspect-server.sh
~~~

Some commands may show local IP addresses, hostnames, kernel versions or service names. Redact private information before sharing output publicly.

## Included scripts

| Script | Purpose | Changes system? |
|---|---|---|
| <code>inspect-server.sh</code> | OS, resources, interfaces, SSH status | No |
| <code>check-web-origin.sh</code> | Test local HTTP/HTTPS response and certificate validation | No |
| <code>check-tunnel.sh</code> | Check Tunnel service state and recent logs | No |

## Important

- Scripts do not install CloudPanel.
- Scripts do not configure the firewall.
- Scripts do not open router ports.
- Scripts do not store credentials.
- Review each script before running it.

The Cloudflare dashboard generates a unique Tunnel connector command containing a secret token. That command is deliberately not stored here.