{ pkgs, ... }:

{
  home.packages = with pkgs.gnomeExtensions; [
    dash-to-dock
    blur-my-shell
  ];

  dconf.enable = true;
  dconf.settings = {
    "org/gnome/shell" = {
      disable-user-extensions = false;

      enabled-extensions = with pkgs.gnomeExtensions; [
        blur-my-shell.extensionUuid
        dash-to-dock.extensionUuid
      ];

      favorite-apps = [
        "org.gnome.Nautilus.desktop"
        "discord.desktop"
        "firefox.desktop"
        "com.mitchellh.ghostty.desktop"
        "dev.zed.Zed.desktop"
        "spotify.desktop"
      ];
    };

    "org/gnome/shell/extensions/blur-my-shell" = {
      brightness = 0.75;
      noise-amount = 0;
    };
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      clock-format = "24h";
      enable-animations = true;
    };

    "org/gnome/mutter" = {
      edge-tiling = true;
      dynamic-workspaces = true;
    };

    "org/gnome/desktop/wm/preferences" = {
      button-layout = ":minimize,maximize,close";
    };

    "org/gnome/desktop/interface" = {
          gtk-decoration-layout = ":minimize,maximize,close";
    };

    "org/gnome/shell/extensions/dash-to-dock" = {
      dock-position = "BOTTOM";
      click-action = "preview";
      middle-click-action = "launch";
      intellihide = true;
      autohide-in-fullscreen = false;
      show-apps-at-top = false;
      hide-delay = 0;
      show-delay = 0;
      show-trash = false;
      dash-max-icon-size = 32;
      hot-keys = false;
    };

    "org/gnome/desktop/session" = {
      idle-delay = 1800;
    };
  };
}
