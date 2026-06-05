{ config, ... }:

{
  services.xserver.xkb = {
    layout = "us,ru";
    variant = ",";
    options = "grp:caps_toggle,grp_led:caps";
  };

  console.keyMap = "us";
}
