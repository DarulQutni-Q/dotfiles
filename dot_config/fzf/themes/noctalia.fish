set -l fzf_theme_opts "\
--color=bg+:#564339
--color=bg:#1b110c
--color=spinner:#f2dfd6
--color=hl:#ffb4ab
--color=fg:#f2dfd6
--color=header:#ffb4ab
--color=info:#ffb68e
--color=pointer:#f2dfd6
--color=marker:#ddc1b3
--color=fg+:#f2dfd6
--color=prompt:#ffb68e
--color=hl+:#ffb4ab
--color=selected-bg:#564339
--color=border:#564339
--color=label:#f2dfd6"

if set -q FZF_DEFAULT_OPTS[1]; and test -n "$FZF_DEFAULT_OPTS"
    set -Ux FZF_DEFAULT_OPTS "$FZF_DEFAULT_OPTS
$fzf_theme_opts"
else
    set -Ux FZF_DEFAULT_OPTS "$fzf_theme_opts"
end
