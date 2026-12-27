# Let Script CGNAT SSH companion

Open a single reverse tunnel from a machine you control. The host needs outbound SSH on port 443, a POSIX shell, OpenSSH and netcat with the OpenBSD-style port check. The relay is hosted by Let Script. This script does not host a relay or install a background service.

## Before you connect

1. Read the script and run `./test.sh` to check its behavior with fake SSH and netcat. No account is needed for the tests.
2. [Create an account](https://admin.let-script.com/login?signup=1&ref=gh-companion) and register the public part of a [Server key](https://www.let-script.com/docs/#dedicated-key). The matching private key stays on your computer. The default file is `~/.ssh/letscript_ed25519`.
3. Check the [relay fingerprint](https://www.let-script.com/trust/) before trusting a new host key. Replace `acme` with the account ID assigned at signup (shown on your dashboard) and `office` with your tunnel name. The public ID starts with a lowercase letter.

## SSH into a machine behind CGNAT

Preview the route on the host. Preview mode never opens a connection.

```sh
./letscript ssh acme office
```

**Adding `--start` gives consent to open the SSH tunnel immediately.** SSH mode has no separate confirmation prompt. Press Ctrl+C to stop the tunnel. This example uses a local SSH server on port 22. Supply the actual port if yours differs.

```sh
./letscript --start ssh acme office 22 "$HOME/.ssh/letscript_ed25519"
```

On your laptop, open [Keys → Set up this computer](https://admin.let-script.com/keys?setup=client). Run the setup command and register the public key it prints. After Tunnel ready, use the displayed jump command on your laptop. If you manage a separate Client key manually, use the connect command from your Dashboard. Replace YOUR_USER with the login on the destination. The laptop must offer a registered Client key to the relay and satisfy the destination’s usual SSH login. Check both host identities. See the [Pi guide](https://www.let-script.com/docs/guides/raspberry-pi-cgnat/).

## Stop and remove

Ctrl+C stops only this foreground connection. Revoke dedicated test keys in the portal when done. To remove the launcher, delete its directory. No service or scheduled task is installed.

Free includes one SSH tunnel. Sessions last 30 minutes. See [current limits](https://www.let-script.com/pricing/). The host must stay awake and online.

## Orca

For Orca, use [Share → Orca](https://admin.let-script.com/share?kind=orca) in the portal. It gives you the command and the new invite together. Keep both invites private.

This project is not affiliated with Orca or stablyai.

## Guides

- [Raspberry Pi behind CGNAT](https://www.let-script.com/docs/guides/raspberry-pi-cgnat/?ref=gh-companion)
- [Proxmox behind CGNAT](https://www.let-script.com/docs/guides/proxmox-cgnat/?ref=gh-companion)
- [Starlink and 5G CGNAT](https://www.let-script.com/docs/guides/starlink-5g-cgnat-ssh/?ref=gh-companion)
- [VS Code Remote SSH behind CGNAT](https://www.let-script.com/docs/guides/vscode-remote-ssh-cgnat/?ref=gh-companion)
- [Reconnect a reverse SSH tunnel](https://www.let-script.com/docs/guides/reverse-ssh-reconnect/?ref=gh-companion)
- [Error codes](https://www.let-script.com/docs/errors/?ref=gh-companion)
