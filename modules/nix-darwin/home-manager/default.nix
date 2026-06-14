{ ... }:

{
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    users."ryuju" = ../../home-manager/home.nix;
  };
}
