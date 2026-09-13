#!/usr/bin/env bash
# One-time, per-machine system setup that home-manager cannot do itself
# (it runs as your user, with no root and no system-activation phase).
# Not part of `home-manager switch` — run manually once after a fresh
# install/reset, and only if the step it covers isn't already done.
set -euo pipefail

# 1Password CLI <-> desktop app integration.
# On NixOS this is handled by the programs._1password-gui module
# (creates the `onepassword` group + a setgid wrapper). Standalone
# home-manager has no equivalent, so it's done here instead.
# Without it, `op signin` fails with:
#   "connecting to desktop app: connection reset"
#
# NOTE: this group is necessary but NOT sufficient. The desktop app's
# peer-credential check appears to be broken outside NixOS regardless of
# group membership (see README.md). Don't rely on desktop-app integration
# here — turn it off in the app (Settings > Developer) and use
# `op account add` / `op signin` directly instead.
if ! getent group onepassword >/dev/null; then
  echo "Creating onepassword group..."
  sudo groupadd onepassword
else
  echo "onepassword group already exists, skipping."
fi

if ! id -nG "$USER" | grep -qw onepassword; then
  echo "Adding $USER to onepassword group..."
  sudo usermod -aG onepassword "$USER"
  echo "Log out and back in (or reboot) for the new group membership to take effect."
else
  echo "$USER already in onepassword group."
fi
