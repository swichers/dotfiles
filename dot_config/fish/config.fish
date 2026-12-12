if type -P 'code' > /dev/null
  set -gx EDITOR 'code'
else
  set -gx EDITOR 'nano'
end

set -gx LANG en_US.UTF-8
set -gx LC_CTYPE "en_US.UTF-8"
set -gx LC_MESSAGES "en_US.UTF-8"
set -gx LC_COLLATE C

set -gx GIT_MERGE_AUTOEDIT no
set -gx LESS "-RF"

# User paths (only added if the directory exists)
for p in $HOME/.local/bin $HOME/.composer/vendor/bin $HOME/.lando/bin $HOME/scripts/bin
  if test -d $p
    fish_add_path $p
  end
end

# Homebrew (runs after user/system paths so brew binaries take precedence over /usr/local/bin)
for brew_bin in /home/linuxbrew/.linuxbrew/bin/brew /opt/homebrew/bin/brew /usr/local/bin/brew
  if test -x $brew_bin
    eval ($brew_bin shellenv fish)
    break
  end
end

if test -e $HOME/.config/fish/config.local.fish
  . $HOME/.config/fish/config.local.fish
end

if status is-interactive
  set fish_greeting

  if type -q fnm
    fnm env --use-on-cd --shell fish | source
  end

  if type -q zoxide
    zoxide init fish | source
    abbr -a cd z
  end

  if type -q direnv
    direnv hook fish | source
  end

  if type -q fzf
    fzf --fish | source
  end

  if type -q lazygit
    abbr -a lg lazygit
  end

  if type -q lazydocker
    abbr -a ld lazydocker
  end

  if type -q kubectl
    abbr -a k kubectl
  end

  if type -q eza
    alias ls='eza --group-directories-first'
  end

  if type -q bat
    alias cat='bat'
  else if type -q batcat
    alias cat='batcat'
  end

  if type -q tldr
    abbr -a help tldr
  end

  if type -q prettyping
    abbr -a ping 'prettyping --nolegend'
  end

  if type -q fd
    abbr -a find fd
  end

  if type -q yq
    abbr -a jq yq
  end

  if type -q xh
    abbr -a http xh
  end
end
