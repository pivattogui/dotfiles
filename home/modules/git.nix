{ pkgs, ... }:

{
  programs.git = {
    enable = true;
    userName = "Pivatto";
    userEmail = "github@pivatto.dev";

    extraConfig = {
      init.defaultBranch = "main";
      core.editor = "zeditor";
      pull.rebase = false;
      pull.ff = "only";
      push.autoSetupRemote = true;
      rebase.autoStash = true;
      merge.conflictStyle = "zdiff3";
      color.ui = "auto";
      commit.gpgsign = true;

      # 1Password SSH signing config
      user.signingkey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMTFatDlhYMwwYg+oad7tSthJi7LBho/8FF5Vwvls+bv";
      gpg.format = "ssh";
      "gpg.ssh".program = "${pkgs._1password-gui}/bin/op-ssh-sign";

      url = {
        "git@github.com:" = { insteadOf = [ "https://github.com/" "http://github.com/" ]; };
      };
    };
  };
}
