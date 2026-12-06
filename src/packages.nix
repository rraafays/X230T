{ pkgs, ... }:

let
  user = import ./user.nix;
  duf = pkgs.writeShellScriptBin "duf" ''
    exec ${pkgs.duf}/bin/duf --theme ansi "$@"
  '';
  lsd = pkgs.symlinkJoin {
    name = "lsd";
    paths = [ pkgs.lsd ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/lsd --set XDG_CONFIG_HOME ${pkgs.linkFarm "lsd-config" { lsd = ./.config/lsd; }}
    '';
  };
in
{
  environment.systemPackages = with pkgs; [
    btop
    duf
    dust
    fd
    lf
    lsd
    nix-search
    nix-your-shell
    p7zip
    rar
    starship
  ];

  users.users.${user.name}.packages = with pkgs; [
    amberol
    android-tools
    apostrophe
    ardour
    audio-sharing
    blanket
    bottles
    carla
    cine
    collision
    constrict
    crosspipe
    curtail
    davinci-resolve
    dialect
    eartag
    eyedropper
    ffmpeg
    firefox
    fragments
    fretboard
    gimp3
    gnome-boxes
    gnome-mahjongg
    gnome-obfuscate
    gnome-sound-recorder
    guitarix
    impression
    junction
    lilypond
    mpv
    multiplex
    paper-clip
    pika-backup
    rawtherapee
    rockbox-utility
    switcheroo
    tone3000
    tonelib-gfx
    tonelib-jam
    tor-browser
    tuxguitar
    valuta
    video-trimmer
    webcamize
    wechat
    zathura
  ];
}
