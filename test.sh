#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export HOME=$tmp PATH="$tmp:$PATH"
mkdir "$tmp/.ssh"
touch "$tmp/.ssh/letscript_ed25519" "$tmp/my key"
printf '%s\n' '#!/bin/sh' 'printf "%s\\n" "$@" > "$HOME/args"' 'exit "${EXIT_SSH:-0}"' > "$tmp/ssh"
printf '%s\n' '#!/bin/sh' 'test "$4" = localhost && test "$5" != 9999' > "$tmp/nc"
chmod +x "$tmp/ssh" "$tmp/nc"
reject() {
    if ./letscript "$@" </dev/null >/dev/null 2>&1; then echo 'Expected refusal' >&2; exit 1; fi
    test ! -f "$tmp/args"
}
./letscript ssh acme pi >/dev/null
test ! -f "$tmp/args"
reject ssh 31demo pi
./letscript ssh a1-demo pi | grep -F 'tunnel@a1-demo.con.let-script.com:443'
reject ssh -demo pi
reject ssh acme pi-
reject ssh acme a--b
reject ssh acme '-oProxyCommand'
reject ssh 'acme.net' pi
reject ssh acme pi 65536
reject ssh acme pi 0
reject ssh acme pi 22 relative
reject --start ssh acme pi 9999
reject --start ssh acme pi 22 "$tmp/missing"
reject --start orca acme demo
./letscript --start ssh acme pi 2222 "$tmp/my key" >/dev/null
grep -Fx "$tmp/my key" "$tmp/args"
grep -Fx 'pi.acme.con.let-script.com:22:localhost:2222' "$tmp/args"
grep -Fx 'ExitOnForwardFailure=yes' "$tmp/args"
grep -Fx 'ServerAliveInterval=30' "$tmp/args"
grep -Fx 'tunnel@acme.con.let-script.com' "$tmp/args"
status=0
EXIT_SSH=23 ./letscript --start ssh acme pi >/dev/null || status=$?
test "$status" = 23
echo 'PASS preview, input checks, closed port, unsupported mode, key paths, SSH forwarding, exit status'
