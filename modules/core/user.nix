{
  pkgs,
  inputs,
  username,
  host,
  ...
}: let
  inherit (import ../../hosts/${host}/variables.nix) gitUsername;
in {
  imports = [inputs.home-manager.nixosModules.home-manager];
  home-manager = {
    useUserPackages = true;
    useGlobalPkgs = true;
    backupFileExtension = "backup";
    extraSpecialArgs = {inherit inputs username host;};
    users.${username} = {
      imports = [./../home];
      home = {
        username = "${username}";
        homeDirectory = "/home/${username}";
        stateVersion = "23.11";
      };
    };
  };
  programs.zsh = {
    enable = true;
    enableGlobalCompInit = false; # oh-my-zsh already runs compinit
  };

  users.mutableUsers = true;
  users.users.root = {
    shell = pkgs.bash;
    extraGroups = ["networkmanager" "wheel"];
    # Don't set a password, this will disable password login for root
    hashedPassword = null;
    initialHashedPassword = null;
  };
  users.users.${username} = {
    isNormalUser = true;
    description = "${gitUsername}";
    extraGroups = [
      "adbusers"
      "docker"
      "libvirtd"
      "lp"
      "networkmanager"
      "scanner"
      "wheel"
    ];
    shell = pkgs.zsh;
    uid = 1000;
    ignoreShellProgramCheck = true;
  };
  nix.settings.allowed-users = [ "@wheel" ];
}
