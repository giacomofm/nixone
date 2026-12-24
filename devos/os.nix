{ pkgs, ... }: {
  imports = [
    ../locale/base.nix
#    ../desktop/hyprland.nix
    ../desktop/gnome.nix
    ./user.nix
  ];
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Boot
  boot.loader.timeout = 3;
  boot.loader.efi.canTouchEfiVariables = false; # UTM: NVRAM non affidabile, usa il path EFI di fallback
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.editor = false;

  # Network
  networking.hostName = "devsnix";

  # UTM (QEMU guest)
  services.qemuGuest.enable = true;
  services.spice-vdagentd.enable = true; # clipboard condivisa e risoluzione dinamica

  # Docker
  virtualisation.docker.enable = true;

  # VirtualBox
  # virtualisation.virtualbox.host.enable = true;

  # App
  # programs.appimage.enable = true;
  # programs.firefox.enable = true;
  environment.systemPackages = with pkgs; [
    git
    vim
    ghostty
    fastfetch
    tldr
    btop
    htop
    ripgrep
    httpie
    ffmpeg
    loupe
    gparted
  ];
}
