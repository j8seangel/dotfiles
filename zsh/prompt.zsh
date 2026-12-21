autoload colors && colors
# cheers, @ehrenmurdick
# http://github.com/ehrenmurdick/config/blob/master/zsh/prompt.zsh

if (( $+commands[git] ))
then
  git="$commands[git]"
else
  git="/usr/bin/git"
fi

# One `git status` call per prompt gives the branch, the commits ahead of the
# upstream and whether the tree is dirty. Prints nothing outside a repo.
git_info() {
  local line branch ahead=0 color=green
  local -a lines
  lines=("${(@f)$($git status --porcelain=v2 --branch 2>/dev/null)}") || return
  for line in $lines; do
    case $line in
      '# branch.head '*) branch=${line#\# branch.head } ;;
      '# branch.ab +'*) ahead=${${line#\# branch.ab +}%% *} ;;
      ''|'#'*) ;;
      *) color=red ;;
    esac
  done
  echo -n "on %{$fg_bold[$color]%}$branch%{$reset_color%}"
  if (( ahead ))
  then
    echo " with %{$fg_bold[magenta]%}$ahead unpushed%{$reset_color%}"
  else
    echo " "
  fi
}

directory_name() {
  echo "%{$fg_bold[cyan]%}%1/%\/%{$reset_color%}"
}

export PROMPT=$'\n$(directory_name) $(git_info)\n› '
precmd() {
  title "zsh" "%m" "%55<...<%~"
}
