# gh on a new machine

Use `gh auth login` to sign in and set up the SSH key in one step, instead of running `ssh-keygen` and pasting the key into GitHub by hand.
Pick one path: doing both leaves a stray key on the account.

## Server

- **GitHub:** `gh auth login -h github.com -p ssh -w`.
  Generate a **new** SSH key with an empty passphrase, title it after the machine, and approve with the device code at github.com/login/device on another device.
  The token is stored in plain text in `~/.config/gh/hosts.yml`, readable only by `<user>`, which is normal for a server.
- Result: `gh auth status` shows the account.
