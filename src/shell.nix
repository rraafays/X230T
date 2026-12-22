{ pkgs, lib, ... }:

let
  user = import ./user.nix;
  starship = import ./.config/starship { inherit pkgs lib; };
  gitGhShort = import ./.config/git-gh-fish.nix { inherit pkgs lib; };
  fishConfD = pkgs.runCommand "fish-conf.d" { } ''
    mkdir -p $out/share/fish/vendor_conf.d
    cp ${./.config/fish}/*.fish ${pkgs.writeTextDir "50-git-gh-short.fish" gitGhShort.loader}/*.fish $out/share/fish/vendor_conf.d/
  '';
in
{
  users.users.${user.name}.shell = pkgs.fish;
  users.users.root.shell = pkgs.fish;
  programs.command-not-found.enable = false;

  environment.systemPackages = [ fishConfD ];
  environment.etc = {
    "starship/user.toml".source = starship.user;
    "starship/root.toml".source = starship.root;
  };
  programs.fish = {
    enable = true;
    shellInit = ''
      if fish_is_root_user
        set -gx STARSHIP_CONFIG /etc/starship/root.toml
      else
        set -gx STARSHIP_CONFIG /etc/starship/user.toml
      end
    '';
    interactiveShellInit = ''
      if test "$TERM" != dumb
        starship init fish | source
      end
      nix-your-shell fish | source
      fish_vi_key_bindings
      set fish_greeting
    '';
    shellAliases = {
      ls = "lsd";
      l = "lsd";
      la = "lsd -a";
      ll = "lsd -l";
      lr = "lsd -l --sort=time";
      lt = "lsd -l --total-size";
      lla = "lsd -la";
      dir = "lsd";
      vdir = "lsd -l";
      tree = "lsd --tree";
    };
  };

  programs.zoxide = {
    enable = true;
    enableBashIntegration = false;
    enableFishIntegration = true;
  };

  programs.direnv = {
    enable = true;
    enableBashIntegration = false;
    enableFishIntegration = true;
    nix-direnv.enable = true;
    settings.global.warn_timeout = "0s";
  };
}
