{ pkgs, ... }: {
  programs.zsh = {
    enable = true;
    oh-my-zsh = {
      enable = true;
      plugins = [ "git" "python" "man" ];
      theme = "agnoster";
    };
    shellAliases = {
      ll = "ls -alF";
      code = "zeditor";
      nix-config = "sudo zeditor ~/Code/dotfiles";
      rb = "sudo nixos-rebuild switch --flake ~/Code/dotfiles#$(hostname) && home-manager switch --flake ~/Code/dotfiles#pivatto";
    };
  };
}
