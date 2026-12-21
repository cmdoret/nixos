_: let
  tag = name: match: {
    inherit match;
    tag = "+${name}";
  };
in {
  wayland.windowManager.hyprland.settings.window_rule = [
    (tag "file-manager" {class = "^([Tt]hunar|org.gnome.Nautilus|[Pp]cmanfm-qt)$";})
    (tag "terminal" {class = "^(com.mitchellh.ghostty|org.wezfurlong.wezterm|Alacritty|kitty|kitty-dropterm)$";})
    (tag "browser" {class = "^(Brave-browser(-beta|-dev|-unstable)?)$";})
    (tag "browser" {class = "^([Ff]irefox|org.mozilla.firefox|[Ff]irefox-esr)$";})
    (tag "browser" {class = "^([Gg]oogle-chrome(-beta|-dev|-unstable)?)$";})
    (tag "browser" {class = "^([Tt]horium-browser|[Cc]achy-browser)$";})
    (tag "projects" {class = "^(codium|codium-url-handler|VSCodium)$";})
    (tag "projects" {class = "^(VSCode|code-url-handler)$";})
    (tag "im" {class = "^([Dd]iscord|[Ww]ebCord|[Vv]esktop)$";})
    (tag "im" {class = "^([Ff]erdium)$";})
    (tag "im" {class = "^([Ww]hatsapp-for-linux)$";})
    (tag "im" {class = "^(org.telegram.desktop|io.github.tdesktop_x64.TDesktop)$";})
    (tag "im" {class = "^(teams-for-linux)$";})
    (tag "games" {class = "^(gamescope)$";})
    (tag "games" {class = ''^(steam_app_\d+)$'';})
    (tag "gamestore" {class = "^([Ss]team)$";})
    (tag "gamestore" {title = "^([Ll]utris)$";})
    (tag "gamestore" {class = "^(com.heroicgameslauncher.hgl)$";})
    (tag "settings" {class = "^(gnome-disks|wihotspot(-gui)?)$";})
    (tag "settings" {class = "^(file-roller|org.gnome.FileRoller)$";})
    (tag "settings" {class = "^(nm-applet|nm-connection-editor|blueman-manager)$";})
    (tag "settings" {class = "^(pavucontrol|org.pulseaudio.pavucontrol|com.saivert.pwvucontrol)$";})
    (tag "settings" {class = "^(nwg-look|qt5ct|qt6ct|[Yy]ad)$";})
    (tag "settings" {class = "(xdg-desktop-portal-gtk)";})
    (tag "settings" {class = "(.blueman-manager-wrapped)";})
    (tag "settings" {class = "(nwg-displays)";})
    {
      match.title = "^(Picture-in-Picture)$";
      move = "monitor_w*0.72 monitor_h*0.07";
    }
    {
      match.class = "^([Ff]erdium)$";
      center = true;
    }
    {
      match.class = "^([Ww]aypaper)$";
      float = true;
    }
    {
      match.class = "^(pavucontrol|org.pulseaudio.pavucontrol|com.saivert.pwvucontrol)$";
      center = true;
    }
    {
      match = {
        class = "([Tt]hunar)";
        title = "negative:(.*[Tt]hunar.*)";
      };
      center = true;
    }
    {
      match.title = "^(Authentication Required)$";
      center = true;
    }
    {
      match.class = "^(.*)$";
      idle_inhibit = "fullscreen";
    }
    {
      match.title = "^(.*)$";
      idle_inhibit = "fullscreen";
    }
    {
      match.fullscreen = 1;
      idle_inhibit = "fullscreen";
    }
    {
      match.tag = "settings";
      float = true;
    }
    {
      match.class = "^([Ff]erdium)$";
      float = true;
    }
    {
      match.title = "^(Picture-in-Picture)$";
      float = true;
    }
    {
      match.class = "^(mpv|com.github.rafostar.Clapper)$";
      float = true;
    }
    {
      match.title = "^(Authentication Required)$";
      float = true;
    }
    {
      match = {
        class = "(codium|codium-url-handler|VSCodium)";
        title = "negative:(.*codium.*|.*VSCodium.*)";
      };
      float = true;
    }
    {
      match = {
        class = "^(com.heroicgameslauncher.hgl)$";
        title = "negative:(Heroic Games Launcher)";
      };
      float = true;
    }
    {
      match = {
        class = "^([Ss]team)$";
        title = "negative:^([Ss]team)$";
      };
      float = true;
    }
    {
      match = {
        class = "([Tt]hunar)";
        title = "negative:(.*[Tt]hunar.*)";
      };
      float = true;
    }
    {
      match.initial_title = "(Add Folder to Workspace)";
      float = true;
    }
    {
      match.initial_title = "(Open Files)";
      float = true;
    }
    {
      match.initial_title = "(wants to save)";
      float = true;
    }
    {
      match.initial_title = "(Open Files)";
      size = "monitor_w*0.7 monitor_h*0.6";
    }
    {
      match.initial_title = "(Add Folder to Workspace)";
      size = "monitor_w*0.7 monitor_h*0.6";
    }
    {
      match.tag = "settings";
      size = "monitor_w*0.7 monitor_h*0.7";
    }
    {
      match.class = "^([Ff]erdium)$";
      size = "monitor_w*0.6 monitor_h*0.7";
    }
    {
      match.tag = "browser";
      opacity = "1.0 1.0";
    }
    {
      match.tag = "projects";
      opacity = "0.9 0.8";
    }
    {
      match.tag = "im";
      opacity = "0.94 0.86";
    }
    {
      match.tag = "file-manager";
      opacity = "0.9 0.8";
    }
    {
      match.tag = "terminal";
      opacity = "0.8 0.7";
    }
    {
      match.tag = "settings";
      opacity = "0.8 0.7";
    }
    {
      match.class = "^(gedit|org.gnome.TextEditor|mousepad)$";
      opacity = "0.8 0.7";
    }
    {
      match.class = "^(seahorse)$";
      opacity = "0.9 0.8";
    }
    {
      match.title = "^(Picture-in-Picture)$";
      opacity = "0.95 0.75";
    }
    {
      match.title = "^(Picture-in-Picture)$";
      pin = true;
    }
    {
      match.title = "^(Picture-in-Picture)$";
      keep_aspect_ratio = true;
    }
    {
      match.tag = "games";
      no_blur = true;
    }
    {
      match.tag = "games";
      fullscreen = true;
    }
    {
      match.class = "^(.*)$";
      persistent_size = true;
    }
  ];
}
