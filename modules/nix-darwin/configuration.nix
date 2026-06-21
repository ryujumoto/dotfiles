{ self, ... }:

{
  nixpkgs = {
    hostPlatform = "aarch64-darwin";
    config = {
      allowUnfree = true;
    };
  };
  system = {
    stateVersion = 7;
    primaryUser = "ryuju";
    configurationRevision = self.rev or self.dirtyRev or null;
  };
  nix.enable = false;
  users.users."ryuju".home = "/Users/ryuju";

  imports = [
    ./home-manager
    ./homebrew
    ./security
    ./system
  ];
}
