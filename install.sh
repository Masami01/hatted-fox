#!/bin/bash
set -e

mapfile -t coprs < installerData/coprRepos
mapfile -t packages < installerData/packagesList
mapfile -t stows < installerData/stowRepos

for c in "${coprs[@]}"; do
	[[ -z "$c" ]] && continue
	echo "enabling COPR: $c"
	sudo dnf copr enable -y "$c"
done
valid_packages=()
for pkg in "${packages[@]}"; do
	[[ -z "$pkg" || "$pkg" =~ ^# ]] && continue
	valid_packages+=("$pkg")
done

if [ ${#valid_packages[@]} -gt 0 ]; then
	echo "installing packages: ${valid_packages[*]}"
	sudo dnf install -y "${valid_packages[@]}"
fi

#inital stow for easyer stowing
stow -d ./dotfiles -t ~ stow
#stow everything else
for stow in "${stows[@]}"; do
	[[ -z "$stow" || "$stow" =~ ^# ]] && continue
	echo "stowing: $stow"
	stow "$stow"
done

sudo systemctl enable lightdm
sudo systemctl set-default graphical.target
sudo reboot
