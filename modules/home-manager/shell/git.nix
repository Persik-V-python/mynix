{
  programs = {
    git = {
      enable = true;
      userName = "nidarin";
      userEmail = "nidarin@example.com";
      extraConfig = {
        init.defaultBranch = "main";
        push.autoSetupRemote = true;
      };
    };
    diff-so-fancy = {
      enable = true;
      enableGitIntegration = true;
    };
  };
}
