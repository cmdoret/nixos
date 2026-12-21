{
  # Git Configuration ( For Pulling Software Repos )
  gitUsername = "cmdoret";
  gitEmail = "cyril.mattheydoret@gmail.com";

  # Hyprland Settings
  # list of hl.monitor rules, ex:
  # extraMonitorSettings = [{output = "HDMI-A-1"; mode = "1920x1080@60"; position = "auto"; scale = "1";}];
  extraMonitorSettings = [
    {
      output = "HDMI-A-1";
      mode = "2560x1440@120";
      position = "auto";
      scale = "1";
    }
  ];
  
  # Program Options
  browser = "firefox"; # Set Default Browser (google-chrome-stable for google-chrome)
  terminal = "ghostty"; # Set Default System Terminal
  keyboardLayout = "us";
  consoleKeyMap = "us";

  # For Nvidia Prime support
  intelID = "PCI:1:0:0";
  nvidiaID = "PCI:0:2:0";

  # Enable Printing Support
  printEnable = false;

  # Set hyprland images
  # among files in ./modules/home/hyprland/avatar, filename only, must be .jpg
  avatarImage = "dynastes-neon.jpg";
  # among files in ./wallpapers, filename only
  lockScreenImage = "neon-buildings-down.jpg";
  # See:
  # * supported: https://github.com/tinted-theming/schemes/tree/spec-0.11/base16
  # * gallery: https://tinted-theming.github.io/tinted-gallery/
  theme = null;
  # Autogenerate theme based on this image if theme is null.
  stylixImage = ../../wallpapers/neon-buildings-down.jpg;

  # See:
  # * supported: https://github.com/NotAShelf/nvf/blob/main/modules/plugins/statusline/lualine/lualine.nix
  # * gallery: https://github.com/nvim-lualine/lualine.nvim/blob/a94fc68960665e54408fe37dcf573193c4ce82c9/THEMES.md
  vimLineTheme = "dracula";

  # Set Animation style
  animChoice = ../../modules/home/hyprland/animations-dynamic.nix;

  # Enable Thunar GUI File Manager
  thunarEnable = true;
}
