alias gc='git clone --recursive'
alias gb='git branch'
alias gba='git branch -a'
alias gco='git switch'
alias grs='git restore'
alias gs='git status -sb' # upgrade your git if -sb breaks for you. it's fun.
alias glog="git log --graph --pretty=format:'%Cred%h%Creset %an: %s - %Creset %C(yellow)%d%Creset %Cgreen(%cr)%Creset' --abbrev-commit --date=relative"

alias gp='git pull origin $(git branch --show-current)'
alias gpu='git push origin HEAD'
alias gplease='git push --force-with-lease origin HEAD'
alias gpal='git pull --all'
alias gftp='git fetch -p'
alias gdm='git-delete-local-merged'
alias gcp='git branch --show-current | tr -d "\\n" | pbcopy'

# Remove `+` and `-` from start of diff lines; just rely upon color.
alias gd='git diff --color | sed "s/^\([^-+ ]*\)[-+ ]/\\1/" | less -r'

alias gcom='git commit'
alias gcoa='git commit -a'
alias gcam='git add -A && git commit -av -m'
alias gcamend='git add -A && git commit --amend --reuse-message=HEAD'

alias ge='git-edit-new'
alias gho='gh browse --branch "$(git branch --show-current)"'

# Worktrees. See functions/gwt, gwtd, gwtr and gwtcd.
alias gwtl='git worktree list'

alias gbd='git branch -D'                       # squash-merged branches that gdm misses
alias gclean='gdm'                              # gdm fetches with --prune itself
alias grd='git fetch origin develop:develop && git rebase develop'  # replaces gco develop; gp; gco -; git rebase develop
alias gst='git stash -u'
alias gsp='git stash pop'
