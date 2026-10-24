#!/usr/bin/env fish
#
# carbonfox colors for the tide prompt.
#
#   fish ~/.config/fish/carbonfox_tide.fish            # classic (flat dark bars)
#   fish ~/.config/fish/carbonfox_tide.fish rainbow    # rainbow (colored bars)
#
# NOTE: tide_{left,right}_prompt_separator_{same,diff}_color are GLYPHS, not
# colors. never put a hex value in them.

set -l style classic
test -n "$argv[1]" && set style $argv[1]

if not contains $style classic rainbow
    echo "usage: carbonfox_tide.fish [classic|rainbow]"
    exit 1
end

# ---- carbonfox palette ----
set -l bg0 161616
set -l bg2 252525
set -l bg3 353535
set -l bg4 535353
set -l fg1 f2f4f8
set -l fg2 b6b8bb
set -l fg3 7b7c7e
set -l red ee5396
set -l green 25be6a
set -l teal 08bdba
set -l blue 78a9ff
set -l magenta be95ff
set -l cyan 33b1ff
set -l orange 3ddbd9
set -l pink ff7eb6
set -l white dfdfe0

set -l langs \
    "python $teal" "node $green" "rustc $orange" "go $cyan" "java $red" \
    "ruby $red" "php $magenta" "elixir $magenta" "crystal $white" "zig $orange" \
    "bun $pink" "nix_shell $blue" "docker $cyan" "kubectl $blue" \
    "terraform $magenta" "aws $orange" "gcloud $blue" "pulumi $magenta" \
    "distrobox $magenta" "toolbox $magenta"

# ---- powerline separator glyphs (identical for classic and rainbow) ----
set -U tide_left_prompt_separator_diff_color \ue0b0
set -U tide_left_prompt_separator_same_color \ue0b1
set -U tide_left_prompt_suffix \ue0b0
set -U tide_right_prompt_separator_diff_color \ue0b2
set -U tide_right_prompt_separator_same_color \ue0b3
set -U tide_right_prompt_prefix \ue0b2

set -U tide_prompt_color_frame_and_connection $fg3
set -U tide_prompt_color_separator_same_color $bg4
set -U tide_character_color $green
set -U tide_character_color_failure $red

if test $style = classic
    # every segment same dark bar, color lives in the text
    set -U tide_os_bg_color $bg3
    set -U tide_os_color $fg1

    set -U tide_pwd_bg_color $bg2
    set -U tide_pwd_color_dirs $blue
    set -U tide_pwd_color_anchors $cyan
    set -U tide_pwd_color_truncated_dirs $fg3

    set -U tide_git_bg_color $bg2
    set -U tide_git_bg_color_unstable $bg2
    set -U tide_git_bg_color_urgent $bg2
    set -U tide_git_color_branch $magenta
    set -U tide_git_color_upstream $cyan
    set -U tide_git_color_staged $green
    set -U tide_git_color_dirty $pink
    set -U tide_git_color_conflicted $red
    set -U tide_git_color_operation $red
    set -U tide_git_color_stash $teal
    set -U tide_git_color_untracked $blue

    set -U tide_status_bg_color $bg2
    set -U tide_status_color $green
    set -U tide_status_bg_color_failure $bg2
    set -U tide_status_color_failure $red

    set -U tide_cmd_duration_bg_color $bg2
    set -U tide_cmd_duration_color $fg2

    set -U tide_time_bg_color $bg3
    set -U tide_time_color $fg1

    set -U tide_context_bg_color $bg2
    set -U tide_context_color_default $fg2
    set -U tide_context_color_root $orange
    set -U tide_context_color_ssh $teal

    set -U tide_jobs_bg_color $bg2
    set -U tide_jobs_color $green

    set -U tide_shlvl_bg_color $bg2
    set -U tide_shlvl_color $orange

    set -U tide_private_mode_bg_color $bg2
    set -U tide_private_mode_color $fg1

    set -U tide_direnv_bg_color $bg2
    set -U tide_direnv_color $teal
    set -U tide_direnv_bg_color_denied $bg2
    set -U tide_direnv_color_denied $red

    set -U tide_vi_mode_bg_color_default $bg3
    set -U tide_vi_mode_color_default $fg1
    set -U tide_vi_mode_bg_color_insert $bg3
    set -U tide_vi_mode_color_insert $blue
    set -U tide_vi_mode_bg_color_replace $bg3
    set -U tide_vi_mode_color_replace $red
    set -U tide_vi_mode_bg_color_visual $bg3
    set -U tide_vi_mode_color_visual $magenta

    for pair in $langs
        set -l parts (string split ' ' $pair)
        set -U tide_$parts[1]_bg_color $bg2
        set -U tide_$parts[1]_color $parts[2]
    end
else
    # colored bars, dark text on top
    set -U tide_os_bg_color $bg3
    set -U tide_os_color $fg1

    set -U tide_pwd_bg_color $blue
    set -U tide_pwd_color_dirs $bg0
    set -U tide_pwd_color_anchors $bg0
    set -U tide_pwd_color_truncated_dirs $bg2

    set -U tide_git_bg_color $green
    set -U tide_git_bg_color_unstable $orange
    set -U tide_git_bg_color_urgent $red
    for item in branch upstream staged dirty conflicted operation stash untracked
        set -U tide_git_color_$item $bg0
    end

    set -U tide_status_bg_color $bg2
    set -U tide_status_color $green
    set -U tide_status_bg_color_failure $red
    set -U tide_status_color_failure $bg0

    set -U tide_cmd_duration_bg_color $magenta
    set -U tide_cmd_duration_color $bg0

    set -U tide_time_bg_color $fg2
    set -U tide_time_color $bg0

    set -U tide_context_bg_color $bg2
    set -U tide_context_color_default $fg2
    set -U tide_context_color_root $orange
    set -U tide_context_color_ssh $teal

    set -U tide_jobs_bg_color $bg2
    set -U tide_jobs_color $green

    set -U tide_shlvl_bg_color $pink
    set -U tide_shlvl_color $bg0

    set -U tide_private_mode_bg_color $magenta
    set -U tide_private_mode_color $bg0

    set -U tide_direnv_bg_color $teal
    set -U tide_direnv_color $bg0
    set -U tide_direnv_bg_color_denied $red
    set -U tide_direnv_color_denied $bg0

    set -U tide_vi_mode_bg_color_default $fg2
    set -U tide_vi_mode_color_default $bg0
    set -U tide_vi_mode_bg_color_insert $blue
    set -U tide_vi_mode_color_insert $bg0
    set -U tide_vi_mode_bg_color_replace $red
    set -U tide_vi_mode_color_replace $bg0
    set -U tide_vi_mode_bg_color_visual $magenta
    set -U tide_vi_mode_color_visual $bg0

    for pair in $langs
        set -l parts (string split ' ' $pair)
        set -U tide_$parts[1]_bg_color $parts[2]
        set -U tide_$parts[1]_color $bg0
    end
end

# tide caches the built prompt in universal vars named _tide_prompt_<pid>.
# must clear them and reload, or color changes do nothing.
for stale in (set -U --names | string match '_tide_prompt_*')
    set -e $stale
end

if status is-interactive
    tide reload
    echo "carbonfox $style applied to tide."
else
    echo "carbonfox $style applied to tide. run 'exec fish' to see it."
end
