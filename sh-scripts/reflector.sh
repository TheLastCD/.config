sudo reflector --country "United Kingdom" --protocol https --latest 15 --sort rate --save /etc/pacman.d/mirrorlist
sudo pacman -Syu
