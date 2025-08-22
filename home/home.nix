{ config, pkgs, ... }:

{
  imports = [
    ./modules/zsh.nix
    ./modules/git.nix
    ./modules/gnome.nix
    ./modules/dev.nix
    ./modules/ghostty.nix
    ./modules/gh.nix
    ./modules/ssh.nix
  ];

  programs.home-manager.enable = true;

  home.stateVersion = "25.05";

  home.username = "pivatto";
  home.homeDirectory = "/home/pivatto";

  home.sessionVariables = { EDITOR = "zeditor"; };
  home.sessionVariables.TERMINAL = "ghostty";

  home.sessionVariables.SSH_AUTH_SOCK = "${config.home.homeDirectory}/.1password/agent.sock";

  home.file.".XCompose".text = ''
    include "%L"
    <dead_acute> <c> : "ç" U00E7
    <dead_acute> <C> : "Ç" U00C7
  '';
  home.sessionVariables.XCOMPOSEFILE = "${config.home.homeDirectory}/.XCompose";
}
