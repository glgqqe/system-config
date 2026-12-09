{ config, pkgs, lib, inputs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ./happ-nixos/happ-module.nix
    ];

  # Bootloader.
  boot = {
  	kernelPackages = pkgs.linuxPackages_zen;
  	loader = {
  		efi.canTouchEfiVariables = true;
  		timeout = 1;
  		grub = {
  			enable = true;
  			device = "nodev";
  			efiSupport = true;
  			gfxmodeEfi = "1600x900";
  			gfxmodeBios = "1600x900";
  			splashImage = null;
  		}; 
    };
    plymouth = {
    	enable = true;
    	theme = "blahaj";
    	themePackages = with pkgs; [
    		plymouth-blahaj-theme
    	];
    };
    consoleLogLevel = 3;
    initrd.kernelModules = [ "i915" ];
    kernelParams = [
    	"quiet"
    	"rd.udev.log_level=3"
    	"rd..systemd.show_status=auto"
    	"i915.fastboot=1"
    ];
  };
  
  networking.hostName = "thinkpad"; # Define your hostname.
  networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Yekaterinburg";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  users.users."glg" = {
    isNormalUser = true;
    description = "glg";
    extraGroups = [ "networkmanager" "wheel" "audio" "video" "adbusers" ];
    packages = with pkgs; [];
  };
  
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.auto-optimise-store = true;
  nix.settings = {
    extra-substituters = [
      "https://noctalia.cachix.org"
    ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  environment.systemPackages = with pkgs; [
	home-manager
	dnsutils
	wget
	vim
	vimPlugins.LazyVim
	micro
	yazi
	brightnessctl
	curl
	btop
	git
	wev
	fastfetch
	zsh
	lsd
	fuzzel
	apple-cursor
	noctalia
	material-cursors
	gruvbox-dark-gtk
	gruvbox-plus-icons
	loupe
	zip
	unzip
	xwayland
	xwayland-satellite
	plymouth
	grub2
	grub2_efi
	android-tools
	wayland-utils
	power-profiles-daemon
	ffmpeg
  mpv
  vlc
  wlsunset
  cava
  zenity
  inputs.nixgl.packages.${pkgs.system}.nixGLIntel
  tmux
  zellij
  ];

  fonts.packages = with pkgs; [
  	jetbrains-mono
  	roboto-flex
  	google-fonts
  	googlesans-code
  	noto-fonts
  	roboto-flex
  	roboto
  	roboto-mono
  	nerd-fonts.jetbrains-mono
  	noto-fonts-color-emoji 
    monocraft
  ];
  systemd.tmpfiles.rules = [ "L+ /var/lib/dbus/machine-id - - - - /etc/machine-id" ];
  services.happ.enable = true;
  services.happ.forceXwayland = true;
  services.displayManager.gdm = {
    enable = true;
  };
  services.flatpak.enable = true;
  services.power-profiles-daemon.enable = true;
  services.openssh.enable = true;
  programs.umbriel.enable = true;
  programs.git.enable = true;
  programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;
  programs.xwayland.enable = true;
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  hardware.graphics = {
  	enable = true;
  	enable32Bit = true;
  };
  services.upower.enable = true;
  security.polkit.enable = true;

  security.doas.enable = true;
  security.sudo.enable = false;
  security.doas.extraRules = [{
    users = ["glg"];
    keepEnv = true;
    persist = true;
  }];

  services.dbus.enable = true;
  security.rtkit.enable = true;
  services.xserver.enable = true;
  services.gvfs.enable = true;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };
  xdg.portal = {
  	enable = true;
  	extraPortals = with pkgs; [
  		xdg-desktop-portal-gnome
  		xdg-desktop-portal-gtk
  	];
  	config.common.default = [ "gtk" "gnome" ];
  };
  programs.steam = {
  	enable = true;
  	dedicatedServer.openFirewall = true;
  	remotePlay.openFirewall = true;
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

}
