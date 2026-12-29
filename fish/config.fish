fnm env | source
zoxide init fish | source
starship init fish | source

alias v='hx'
alias c='bat'
alias t='bumpp'
alias r='trash'
alias l='ls -lah'

alias b="bun"
alias bi="bun install"
alias ba="bun add"
alias bd="bun run dev"
alias bdp="bun run dev --port"
alias bb="bun run build"

alias br="brew"
alias bri="brew install -f"
alias brui="brew uninstall -f"
alias brl="brew list"
alias brf="brew info"
alias brs="brew search"
alias bru="brew upgrade -g"
alias brc="brew cleanup --prune=all"

alias ghc='gh repo clone'

function qrc
    curl qrenco.de/$argv
end

function ghbot --argument owner
    test -n "$owner"; or set owner fzf404
    gh search prs --owner $owner is:open archived:false label:dependencies --json url --jq ".[].url" | xargs -I URL bash -c 'echo "Approving & Merging: URL" && gh pr review --approve URL && gh pr merge --squash --auto URL'
end

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :

# Added by LM Studio CLI (lms)
set -gx PATH $PATH /Users/fzf404/.lmstudio/bin
# End of LM Studio CLI section
