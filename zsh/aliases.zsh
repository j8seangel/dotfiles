alias reload!='. ~/.zshrc'
alias cls='clear' # Good 'ol Clear Screen command
alias cleanup="find . -type f -name '*.DS_Store' -ls -delete"
alias server="python3 -m http.server 8899"
alias update='sudo softwareupdate -i -a; brew update; brew upgrade; brew cleanup'
alias bye="pmset displaysleepnow"

alias auth-cli="docker run -it -v $HOME/.gfw-auth-cli.yaml:/root/.gfw-auth-cli.yaml --rm gcr.io/world-fishing-827/github.com/globalfishingwatch/auth-cli:latest"
# time 5 interactive shell startups (CI can't measure it: tools are missing there)
alias zsh-startup='for i in {1..5}; do /usr/bin/time zsh -i -c exit; done'

# YouTube to mp3 (yt-dlp was mostly run with these flags).
ytmp3() { yt-dlp -x --audio-format mp3 --audio-quality 0 --cookies-from-browser chrome -o "%(title)s [%(id)s].%(ext)s" "$@" }
