#!/usr/bin/env fish
#
# tide layout + icon settings, captured from a working prompt.
# colors live in carbonfox_tide.fish. apply these with:
#     fish ~/.config/fish/tide_settings.fish
#
# these are fish UNIVERSAL variables. they live only in fish_variables,
# which is runtime state and is NOT tracked by git. that is why the
# prompt vanished once already. this file is the real backup.

# tide draws the prompt in a background child fish, where fish_key_bindings is
# unset (fish only sets it lazily in the interactive process). tide then thinks
# vi mode is on and prints the vi "default" arrow (<) instead of the normal one.
# a universal var is visible to that child.
set -U fish_key_bindings fish_default_key_bindings

set -U tide_aws_icon 
set -U tide_bun_icon 󰳓
set -U tide_character_icon ❯
set -U tide_character_vi_icon_default ❮
set -U tide_character_vi_icon_replace ▶
set -U tide_character_vi_icon_visual V
set -U tide_cmd_duration_decimals 0
set -U tide_cmd_duration_icon 
set -U tide_cmd_duration_threshold 3000
set -U tide_context_always_display false
set -U tide_context_hostname_parts 1
set -U tide_crystal_icon 
set -U tide_direnv_icon ▼
set -U tide_distrobox_icon 󰆧
set -U tide_docker_default_contexts default colima
set -U tide_docker_icon 
set -U tide_elixir_icon 
set -U tide_gcloud_icon 󰊭
set -U tide_git_icon 
set -U tide_git_truncation_length 24

set -U tide_go_icon 
set -U tide_java_icon 
set -U tide_jobs_icon 
set -U tide_jobs_number_threshold 1000
set -U tide_kubectl_icon 󱃾
set -U tide_left_prompt_frame_enabled true
set -U tide_left_prompt_items os pwd newline character
set -U tide_left_prompt_prefix ''
set -U tide_left_prompt_suffix 
set -U tide_nix_shell_icon 
set -U tide_node_icon 
set -U tide_os_icon 
set -U tide_php_icon 
set -U tide_private_mode_icon 󰗹
set -U tide_prompt_add_newline_before true
set -U tide_prompt_icon_connection ·
set -U tide_prompt_min_cols 34
set -U tide_prompt_pad_items true
set -U tide_prompt_transient_enabled true
set -U tide_pulumi_icon 
set -U tide_pwd_icon 
set -U tide_pwd_icon_home 
set -U tide_pwd_icon_unwritable 
set -U tide_pwd_markers .bzr .citc .git .hg .node-version .python-version .ruby-version .shorten_folder_marker .svn .terraform bun.lockb Cargo.toml composer.json CVS go.mod package.json build.zig
set -U tide_python_icon 󰌠
set -U tide_right_prompt_frame_enabled false
set -U tide_right_prompt_items git status cmd_duration context jobs direnv bun node python rustc java php pulumi ruby go gcloud kubectl distrobox toolbox terraform aws nix_shell crystal elixir zig time
set -U tide_right_prompt_prefix 
set -U tide_right_prompt_suffix ''
set -U tide_ruby_icon 
set -U tide_rustc_icon 
set -U tide_shlvl_icon 
set -U tide_shlvl_threshold 1
set -U tide_status_icon ✔
set -U tide_status_icon_failure ✘
set -U tide_terraform_icon 󱁢
set -U tide_time_format '%T'
set -U tide_toolbox_icon 
set -U tide_vi_mode_icon_default D
set -U tide_vi_mode_icon_insert I
set -U tide_vi_mode_icon_replace R
set -U tide_vi_mode_icon_visual V
set -U tide_zig_icon 

# tide caches the built prompt in _tide_prompt_<pid> universal vars.
# must clear them or changes do nothing.
for stale in (set -U --names | string match '_tide_prompt_*')
    set -e $stale
end

status is-interactive; and tide reload
echo "tide layout settings applied. run 'exec fish' if prompt unchanged."
