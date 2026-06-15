{ ... }:

{
  system = {
    defaults = {
      NSGlobalDomain = {
        "com.apple.springing.delay" = 0.0; # set the spring loading delay for directories
        "com.apple.springing.enabled" = true; # whether to enable spring loading (expose) for directories
      };
    };
  };
}
