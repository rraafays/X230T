{ pkgs, ... }:

let
  user = import ./user.nix;
  ghCredentialHelper = "${pkgs.gh}/bin/gh auth git-credential";
in
{
  environment.systemPackages = [ pkgs.gh ];
  programs.git = {
    enable = true;
    config = {
      user = {
        inherit (user) name email;
      };
      credential = {
        "https://github.com".helper = ghCredentialHelper;
        "https://gist.github.com".helper = ghCredentialHelper;
      };
    };
  };
}
