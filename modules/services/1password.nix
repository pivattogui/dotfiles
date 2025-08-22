{ config, pkgs, lib, ... }:
{
  programs._1password.enable = true;
  programs._1password-gui = {
    enable = true;
    polkitPolicyOwners = [ "pivatto" ];
  };

  environment.systemPackages = with pkgs; [
    _1password-cli
  ];

  programs.ssh.startAgent = false;

  environment.sessionVariables.SSH_AUTH_SOCK = "${config.users.users.pivatto.home}/.1password/agent.sock";
}
