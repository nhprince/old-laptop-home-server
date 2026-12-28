# Video recording checklist

Use this checklist while producing or updating the companion tutorial.

## Before recording

- [ ] Use a clean test laptop or disposable VM with Ubuntu Server 24.04 LTS.
- [ ] Confirm no personal files or real credentials are visible.
- [ ] Hide private LAN and public IP addresses.
- [ ] Use an example domain in browser and dashboard footage.
- [ ] Confirm the CloudPanel installer checksum against current official docs.
- [ ] Confirm the Cloudflare Origin Certificate covers the demo hostname.
- [ ] Confirm the matching CA Pool is configured.
- [ ] Confirm the Tunnel route uses HTTPS to the origin and TLS verification is on.
- [ ] Confirm the website works from mobile data.
- [ ] Confirm the admin dashboard and SSH are not publicly routed.

## Screen recordings

- [ ] Ubuntu Server boot and login.
- [ ] System update and basic diagnostics.
- [ ] SSH from Windows Terminal.
- [ ] Termius connection.
- [ ] CloudPanel installation (no tokens or credentials visible).
- [ ] Creating a Static HTML site.
- [ ] Uploading the sample website.
- [ ] Cloudflare Origin CA creation and import (hide private key).
- [ ] Tunnel creation (hide connector token).
- [ ] Published application route and HTTPS origin settings.
- [ ] Final website on mobile data.

## Teaching checks

- [ ] Explain where each command is run.
- [ ] Explain each placeholder before using it.
- [ ] Pause long enough for viewers to read commands.
- [ ] Explain Ubuntu disk erasure warning.
- [ ] Explain that the domain may cost money.
- [ ] Explain that electricity and internet remain required.
- [ ] Explain that Tunnel Healthy does not prove the origin works.
- [ ] Explain why the CloudPanel HTTPS redirect requires an HTTPS Tunnel origin.
- [ ] Keep SSH and CloudPanel administration private.

## Final QA

- [ ] Test the exact command sequence from a fresh install.
- [ ] Watch the final render from start to finish.
- [ ] Verify captions match narration.
- [ ] Check all browser URLs and dashboard values.
- [ ] Check no token, private key or password appears in footage.
- [ ] Add final chapter timestamps after editing.