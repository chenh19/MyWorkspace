#!/bin/bash
# This script installs flathub, Discover backend, and Sober (Roblox)

# add flathub to discover (KDE app store)
sudo apt-get update && sudo apt-get install flatpak plasma-discover-backend-flatpak -y
sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

# install apps
sudo flatpak install -y --noninteractive flathub org.vinegarhq.Sober

# create shortcut
[ -f /var/lib/flatpak/exports/share/applications/org.vinegarhq.Sober.desktop ] && sudo rm -f /var/lib/flatpak/exports/share/applications/org.vinegarhq.Sober.desktop
[ ! -f /usr/share/applications/org.vinegarhq.Sober.desktop ] && sudo touch /usr/share/applications/org.vinegarhq.Sober.desktop
sudo desktop-file-edit \
    --set-name 'Roblox' --set-key 'Name[en_US]' --set-value 'Roblox' --set-key 'Name[zh_CN]' --set-value 'Roblox' \
    --set-comment 'Vinegar Sober Roblox Client' --set-key 'Comment[en_US]' --set-value 'Vinegar Sober Roblox Client' --set-key 'Comment[zh_CN]' --set-value 'Roblox客户端' \
    --set-generic-name 'Vinegar Sober Roblox Client' --set-key 'GenericName[en_US]' --set-value 'Vinegar Sober Roblox Client' --set-key 'GenericName[zh_CN]' --set-value 'Roblox客户端' \
    --set-key 'Exec' --set-value '/usr/bin/flatpak run --branch=stable --arch=x86_64 --command=sober --file-forwarding org.vinegarhq.Sober -- @@u %u @@' \
    --set-icon '/opt/icon/roblox.png' \
    --set-key 'Type' --set-value 'Application' \
    --set-key 'StartupNotify' --set-value 'false' \
    --remove-key 'Categories' --add-category 'Game;' \
/usr/share/applications/org.vinegarhq.Sober.desktop
