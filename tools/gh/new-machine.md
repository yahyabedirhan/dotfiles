# gh on a new machine

Sign in and set up the SSH key in one step with `gh auth login`, instead of running `ssh-keygen` and pasting the key into GitHub by hand.
Pick one path: doing both leaves a stray key on the account.

## Remote machine

1. Run `gh auth login -h github.com -p ssh -w`.
2. Generate a new SSH key with an empty passphrase, and title it after the machine.
3. Approve with the device code at `github.com/login/device`, from another device.

- Result: `gh auth status` shows the account.

The token is stored in plain text in `~/.config/gh/hosts.yml`, readable only by its user, which is normal for a server.
