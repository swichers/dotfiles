function prompt_segment -d "Show a colored prompt segment"
  set -l bg $argv[1]
  set -l fg $argv[2]

  set_color -b $bg
  set_color $fg

  if test -n "$argv[3]"
    echo -n -s $argv[3]
  end
end

function show_status -d "Show exit status and SSH indicators"
  if test $RETVAL -ne 0
    prompt_segment normal normal " 💔 "
  end

  if test -n "$SSH_TTY"
    prompt_segment normal normal " 🔐 "
  end
end

function show_pwd -d "Show the current directory"
  set -l pwd (prompt_pwd)
  prompt_segment normal cyan "$pwd "
end

function show_prompt -d "Show prompt with privilege cue"
  if fish_is_root_user
    prompt_segment red white " ! "
  else
    echo -n (set_color red)'❯'(set_color yellow)'❯'(set_color green)'❯'
  end

  set_color normal
  echo -n -s " "
end

function fish_prompt
  set -g RETVAL $status
  show_status
  show_pwd
  show_prompt
end

function fish_right_prompt
  if test -n "$CMD_DURATION"; and test "$CMD_DURATION" -gt 2000
    set -l secs (math -s1 "$CMD_DURATION / 1000")
    set_color brblack
    echo -n -s "$secs"s
  end
  set_color normal
end
