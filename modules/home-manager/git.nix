{ ... }:

{
  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "ryujumoto";
        email = "pinebook0911@gmail.com";
      };
      init = {
        defaultBranch = "main";
      };
      log = {
        date = "iso-local";
      };
    };
  };
}
