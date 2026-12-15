{ config, pkgs, inputs, ... }:
{
  wayland.windowManager.mango = {
    systemd.enable = true;
    settings = {
      tag_rule = [
        "id:1,layout_name:tile"
        "id:2,layout_name:tile"
        "id:3,layout_name:tile"
        "id:4,layout_name:tile"
        "id:5,layout_name:tile"
        "id:6,layout_name:tile"
        "id:7,layout_name:tile"
        "id:8,layout_name:tile"
        "id:9,layout_name:tile"
      ];

      enable_hotarea = "0";

      layer_rule = [
        "no_shadow:1,layer_name:rofi"
        "no_shadow:1,layer_name:mako"
      ];
      window_rule = [
          "is_floating:1,is_global:1,is_overlay:1,no_border:1,width:768,height:432,title:Picture-in-Picture"
          "is_floating:1,is_overlay:1,width:1152,height:540,app_id:pavucontrol"
        ];
    };
  };
}
