{ config, pkgs, inputs, ... }:
{
  wayland.windowManager.mango = {
    settings = {
      gap_inner_horizontal = 6;
      gap_inner_vertical = 6;
      gap_outer_horizontal = 12;
      gap_outer_vertical = 12;
      border_px = 4;
      #border_color = "0x282828ff";
      #focus_color = "0xa9b665ff";
      border_radius = 6;
      shadows = 1;
      layer_shadows = 1;

      #cursor_theme = "Capitaine Cursors (Gruvbox) - White";
      cursor_size = 24;
    };
  };
}
