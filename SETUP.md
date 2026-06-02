# Linux terminal setup (fish + starship + kitty + modern CLI)

## Ubuntu / Debian
sudo apt update
sudo apt install -y fish fzf bat zoxide kitty git
curl -sS https://starship.rs/install.sh | sh
# eza (needs repo):
sudo mkdir -p /etc/apt/keyrings
wget -qO- https://raw.githubusercontent.com/eza-community/eza/main/deb.asc | sudo gpg --dearmor -o /etc/apt/keyrings/gierens.gpg
echo "deb [signed-by=/etc/apt/keyrings/gierens.gpg] http://deb.gierens.de stable main" | sudo tee /etc/apt/sources.list.d/gierens.list
sudo apt update && sudo apt install -y eza

## Void
sudo xbps-install -S fish-shell starship fzf eza bat zoxide kitty git

## Nerd Font (both)
mkdir -p ~/.local/share/fonts && cd /tmp
wget https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip
unzip -o JetBrainsMono.zip -d ~/.local/share/fonts/JetBrainsMono && fc-cache -fv

## Set fish default (both)
echo $(which fish) | sudo tee -a /etc/shells
chsh -s $(which fish)

## Then copy configs into place:
cp -r .config/fish ~/.config/
cp -r .config/kitty ~/.config/
cp .config/starship.toml ~/.config/
