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

### 1Password CLI: desktop integration doesn't actually work here

The `onepassword` group above is necessary but not sufficient. Even with the
group created and your user in it, `op signin` fails with:

```
connecting to desktop app: read: connection reset
```

The 1Password app logs show `peer was not in the correct application group,
rejecting remote` / `PipeAuthError(NoCreds)` even though both `op` and the
app process demonstrably have the `onepassword` gid at runtime. This looks
like the app's peer-credential check (reading the connecting process's
supplementary groups via `/proc/<pid>`, since `SO_PEERCRED` only carries the
primary gid) simply doesn't work outside the extra wiring the NixOS
`programs._1password-gui` module sets up. Not Deck-specific — this should
reproduce on any non-NixOS Linux install using standalone home-manager.

**Fix**: don't use desktop-app integration at all.

1. In the 1Password app: Settings → Developer → turn **off** "Integrate with
   1Password CLI". (While it's on, `op account add` just refuses and tells
   you to add the account through the app instead — it defers to the broken
   bridge rather than falling back.)
2. `op account add` — sign in with your account's sign-in address, email,
   Secret Key, and master password directly.
3. `op signin` (or `eval $(op signin)`) per shell session from then on.
