#!/bin/bash
set -e

mapfile -t coprs < installerData/coprRepos
mapfile -t packages < installerData/packagesList
mapfile -t stows < installerData/stowRepos

for c in "${copr[@]}"; do
	[[ -z "$c" ]] && continue
	echo "enabling COPR: $c"
	sudo dnf copr enable -y "$c"
done
valid_packeges=()
for pkg in "${packages[@]}"; do
	[[ -z "$pkg" || "$pkg" =~ ^# ]] && continue
	valid_packeges+=("$pkg")
done

if [ ${#valid_packges[@]} -gt 0 ]; then
	echo "installing packages: ${valid_packages[*]}"
	sudo dnf install -y "${valid_packages[@]}"
fi

#inital stow for easyer stowing
stow -d ./dotfiles/stow -t ~
#stow everything else
for stow in "${stows[@]}"; do
	[[ -z "$stow" || "$stow" =~ ^# ]] && continue
	echo "stowing: $stow"
	stow "$stow"
done
