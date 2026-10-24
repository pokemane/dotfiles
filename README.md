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

## Desktop (CachyOS + niri)

No dms/quickshell. niri, waybar, mako, fuzzel, kitty and tmux are plain
config files in this repo (`niri/`, `waybar/`, `mako/`, `fuzzel/`, `kitty/`,
`tmux/`), linked into `~/.config` by `hosts/desktop.nix` with out-of-store
symlinks, so editing a file takes effect without a rebuild (niri reloads on
save; `Ctrl+Shift+F5` in kitty). Colors are carbonfox everywhere.

Programs come from **pacman**, not nix:

```
sudo pacman -S --needed niri waybar mako fuzzel swaylock awww \
    brightnessctl cliphist playerctl wl-clipboard wireplumber
```

Iosevka Nerd Font is installed by hand in `~/.local/share/fonts`
(or `ttf-iosevka-nerd` from pacman).

Wallpapers: `bin/wallpaper-rotate` picks a random image from
`~/Pictures/Wallpapers` every 10 minutes and fades with awww. niri starts it.
If the screen is black after login, awww is probably not installed.

### Applying changes (desktop)

`home-manager` is not on PATH here, and its own `switch` script fails because
nix-command is not enabled globally. Build the generation and run its
`activate` directly:

```
G=$(nix --extra-experimental-features 'nix-command flakes' \
    build .#homeConfigurations.desktop.activationPackage --no-link --print-out-paths)
$G/activate
```

Only needed when `home.nix` or `hosts/desktop.nix` change. Config file edits
do not need it. If activation stops with "would be clobbered", move the
existing file aside or run `HOME_MANAGER_BACKUP_EXT=backup $G/activate`.

### Fish and tide

Kitty and tmux start the home-manager fish (`~/.nix-profile/bin/fish`), not
pacman's. The login shell stays pacman's `/bin/fish` on purpose, so a broken
nix profile can never lock you out of a tty. Update it with `nix flake update`,
then build and `activate` as above. That bumps every nix package on both hosts,
and the deck picks it up on its next switch.

Tide is a nix plugin, so fisher's install hook never runs. `hosts/desktop.nix`
has an activation hook (`tideSettings`) that fires the install event, then
loads `fish/tide_settings.fish` and `fish/carbonfox_tide.fish`. Those two files
are the source of truth: `fish_variables` is untracked runtime state, and
re-running `tide configure` gets overwritten on the next activation.

### Gotchas

- niri's socket changes every login. tmux keeps the old one unless it is
  refreshed on attach (done in `tmux/tmux.conf`), so `niri msg` in an old
  tmux pane says "error connecting to niri socket".
- After a pacman upgrade that touches the kernel or nvidia, reboot before
  judging anything odd. Kernel module and userspace versions must match.
- Nested niri (`niri -c file`) uses Alt as Mod and did not pass key combos on
  this machine. Not useful for testing binds; use the real session.
- Rollback to the old dms setup: put `~/.config/niri/config.kdl.dms` back as
  `config.kdl` and `systemctl --user enable dms` (while those files still exist).
- Tide prints the vi arrow (`❮` instead of `❯`) if `fish_key_bindings` is unset
  in its background child fish. `fish/tide_settings.fish` sets it universal to
  fix that. Same fix applies on any machine with tide.
