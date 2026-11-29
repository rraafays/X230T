{ pkgs, ... }:

{
  services = {
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;
    gnome.sushi.enable = true;
    xserver.xkb = {
      layout = "us";
      variant = "";
    };
  };

  environment.gnome.excludePackages = with pkgs; [
    gnome-tour
    gnome-user-docs
    gnome-music
    showtime
    epiphany
    gnome-console
  ];

  qt = {
    enable = true;
    style = "adwaita";
  };

  environment.variables.QT_QPA_PLATFORMTHEME = "adwaita";
  environment.systemPackages = with pkgs; [
    qadwaitadecorations
    qadwaitadecorations-qt6
  ];
}
