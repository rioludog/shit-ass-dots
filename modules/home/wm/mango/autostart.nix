{ config, pkgs, inputs, ... }:
{
  wayland.windowManager.mango.settings = {
    exec-once = [
      #### remove these two lines when mangowm fixes wayland.windowManager.mango.systemd.enable
      "systemctl --user start mango-session.target"
      "soteria"


      "swaybg -i $(find $HOME/nixos/wallpapers/gruvbox/. -type f | shuf -n1) -m fill &"
      "waybar"
      #"swayosd-server"
      #"soteria"
      #"noctalia-shell"
    ];
  };
}
