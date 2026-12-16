{ ... }:

{
  programs.lazygit = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      os = {
        editPreset = "nvim";
      };
      gui = {
        nerdFontsVersion = "3";
        timeFormat = "2006-01-02 15:04:05 -0700";
        shortTimeFormat = "2006-01-02 15:04:05 -0700";
      };
      git = {
        allBranchesLogCmds = [
          "git log --graph --all --color=always --abbrev-commit --decorate --date=iso-local --pretty=medium"
        ];
        branchLogCmd = "git log --graph --color=always --abbrev-commit --decorate --date=iso-local --pretty=medium {{branchName}} --";
        diffRenderers = [
          {
            colorArg = "always";
            command = "delta --{{colorScheme}} --paging=never";
          }
        ];
      };
    };
  };
}
