{ ... }:

{
  system = {
    defaults = {
      NSGlobalDomain = {
        "com.apple.keyboard.fnState" = true; # use F1, F2, etc. keys as standard function keys
        InitialKeyRepeat = 15; # set how long the key must be held down before it starts repeating
        KeyRepeat = 2; # set how fast the key's character repeats once it starts
      };
    };
  };
}
