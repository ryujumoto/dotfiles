{ config, pkgs, ... }:

let
  pnpmHome = "${config.home.homeDirectory}/Library/pnpm";
in
{
  home = {
    packages = with pkgs; [ pnpm ];

    sessionVariables = {
      PNPM_HOME = pnpmHome;
    };

    sessionPath = [ "${pnpmHome}/bin" ];
  };
}
