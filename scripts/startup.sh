#!/bin/bash -e
source /opt/gow/bash-lib/utils.sh

ARCH_CONTAINER="arch-wolf"

# export DESKTOP_SESSION=hyprland
# export XDG_CURRENT_DESKTOP=hyprland
export XDG_SESSION_TYPE="wayland, xcb"
export XDG_DATA_HOME="$HOME/.local/share"
export _JAVA_AWT_WM_NONREPARENTING=1
export GDK_BACKEND=wayland
export MOZ_ENABLE_WAYLAND=1
export QT_QPA_PLATFORM=wayland
export QT_AUTO_SCREEN_SCALE_FACTOR=1
export QT_ENABLE_HIGHDPI_SCALING=1
export DISPLAY=:0
export $(dbus-launch)
export REAL_WAYLAND_DISPLAY=$WAYLAND_DISPLAY

export GAMESCOPE_WIDTH=${GAMESCOPE_WIDTH:-1919}
export GAMESCOPE_HEIGHT=${GAMESCOPE_HEIGHT:-1079}
export GAMESCOPE_REFRESH=${GAMESCOPE_REFRESH:-60}



# export XDG_RUNTIME_DIR=/run/host/run/user/wolf/
# export PULSE_SERVER="unix:$XDG_RUNTIME_DIR/pulse-socket"



if [ ! -d "$HOME/init" ]; then
    set default config
    touch $HOME/init
    cp -r /opt/gow/install.sh $HOME/install.sh
    
    # Create commun folders
    mkdir ~/Desktop ~/Documents ~/Downloads ~/Music ~/Pictures ~/Public ~/Templates ~/Videos
    chmod 755 ~/Desktop ~/Documents ~/Downloads ~/Music ~/Pictures ~/Public ~/Templates ~/Videos

    # start kitty and install distrobox
    gamescope -w $GAMESCOPE_WIDTH -h $GAMESCOPE_HEIGHT -r $GAMESCOPE_REFRESH -f -- kitty --start-as=fullscreen --hold $HOME/install.sh
  fi


# if ! distrobox list | grep -q "$ARCH_CONTAINER"; then
#     echo "Creating persistent Arch environment..."
# 
#     distrobox create --name "$ARCH_CONTAINER" \
#                      --image archlinux:latest \
#                      --home /home/retro \
#                      --yes \
#                      --absolutely-disable-root-password-i-am-really-positively-sure
# 
#     distrobox enter "$ARCH_CONTAINER" -- sudo pacman -Syu --noconfirm hyprland quickshell kitty fastfetch rofi xorg-xwayland
#   fi
# 
# 
# /usr/local/bin/distrobox enter arch-wolf -- bash -l -c "export XDG_RUNTIME_DIR=/run/host/run/user/wolf/ && export PULSE_SERVER=unix:/run/host/run/user/wolf/pulse-socket && export PULSE_COOKIE=/run/host/home/retro/.config/pulse/cookie && exec start-hyprland"
