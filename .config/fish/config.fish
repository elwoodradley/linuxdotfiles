starship init fish | source
fzf --fish | source
zoxide init fish | source
alias ls "eza --icons --git"
alias ll "eza --icons --git -la"
if type -q batcat
    alias cat batcat
else if type -q bat
    alias cat bat
end

function fish_title
    echo "Stone Toad"
end
