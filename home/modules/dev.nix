{ pkgs, ... }:

{
  home.packages = with pkgs; [
    zed-editor
    nodejs_24
    cargo
    docker
    docker-compose

    firefox
    discord
    spotify
    neovim
    kitty
    gh
    btop
    nh
    nix-output-monitor
  ];
  programs.direnv.enable = true;
  programs.direnv.nix-direnv.enable = true;
}
