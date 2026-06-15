{ ... }:

{
  security = {
    pam = {
      services = {
        sudo_local = {
          touchIdAuth = true; # whether to enable Touch ID with sudo
        };
      };
    };
  };
}
