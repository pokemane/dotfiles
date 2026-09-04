# dotfiles

Home-manager config, applied standalone (no NixOS) via:

```
home-manager switch --flake .#deck      # or .#desktop
```

## One-time system setup

Some things home-manager can't do itself, since it runs as your user with no
root and no system-activation phase (that's a NixOS-module-only feature).
These live in `bootstrap-system.sh` instead of `home.nix`, and only need to
be run once per machine (e.g. after a fresh SteamOS install/reset) — not on
every switch:

```
./bootstrap-system.sh
```

Currently covers: the `onepassword` group needed for `op` CLI <-> 1Password
desktop app integration.
