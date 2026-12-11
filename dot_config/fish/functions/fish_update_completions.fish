function fish_update_completions -d "Regenerate static Fish completions for installed CLI tools"
  set -l comp_dir "$HOME/.config/fish/completions"
  mkdir -p "$comp_dir"

  set -l specs \
    "gh:gh completion -s fish" \
    "uv:uv generate-shell-completion fish" \
    "kubectl:kubectl completion fish" \
    "eksctl:eksctl completion fish" \
    "helm:helm completion fish" \
    "k9s:k9s completion fish" \
    "fnm:fnm completions --shell fish" \
    "ruff:ruff generate-shell-completion fish" \
    "yq:yq shell-completion fish"

  if type -q bat
    set -a specs "bat:bat --completion fish"
  else if type -q batcat
    set -a specs "bat:batcat --completion fish"
  end

  for spec in $specs
    set -l parts (string split -m 1 ":" -- $spec)
    set -l name $parts[1]
    set -l cmd (string split " " -- $parts[2])

    if not type -q $cmd[1]
      continue
    end

    set -l tmp (mktemp)
    if $cmd > $tmp 2>/dev/null; and test -s $tmp
      mv $tmp "$comp_dir/$name.fish"
      echo "Updated $name.fish"
    else
      rm -f $tmp
    end
  end
end
