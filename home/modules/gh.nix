{ ... }:

{
  programs.gh = {
    enable = true;
    settings = {
      git_protocol = "ssh";
      browser = "system";
    };
  };
}

