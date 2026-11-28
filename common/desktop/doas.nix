{ user, ... }:

{
  security = {
    sudo.enable = false;
    doas = {
      enable = true;
      extraRules = [
        {
          users = [ user.name ];
          keepEnv = true;
          persist = true;
        }
      ];
    };
  };
}
