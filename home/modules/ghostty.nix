{ pkgs, ... }:
{
  programs.ghostty = {
    enable = true;
    package = pkgs.ghostty;

    settings = {
      font-family = "JetBrainsMono Nerd Font";
      font-size = 12.5;
      theme = "mellow";
      window-decoration = "auto";
      gtk-titlebar = true;

      copy-on-select = true;
      cursor-style = "bar";
      scrollback-limit = 100000;

      background-opacity = 0.90;
      background-blur = true;

      keybind = [
        "ctrl+shift+c=copy_to_clipboard"
        "ctrl+shift+v=paste_from_clipboard"
        "ctrl+shift+t=new_tab"
        "ctrl+shift+w=close_tab"
      ];
    };

    enableZshIntegration = true;
    enableBashIntegration = true;
    enableFishIntegration = false;
    installVimSyntax = true;
    installBatSyntax = true;
  };
}
