{...}: {
  # name "moving"
  # credit https://github.com/mylinuxforwork/dotfiles
  wayland.windowManager.hyprland.extraConfig = ''
    hl.config({ animations = { enabled = true } })

    local function bezier(name, x1, y1, x2, y2) hl.curve(name, { type = "bezier", points = { { x1, y1 }, { x2, y2 } } }) end
    bezier("overshot", 0.05, 0.9, 0.1, 1.05)
    bezier("smoothOut", 0.5, 0, 0.99, 0.99)
    bezier("smoothIn", 0.5, -0.5, 0.68, 1.5)

    hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "overshot", style = "slide" })
    hl.animation({ leaf = "windowsOut", enabled = true, speed = 3, bezier = "smoothOut" })
    hl.animation({ leaf = "windowsIn", enabled = true, speed = 3, bezier = "smoothOut" })
    hl.animation({ leaf = "windowsMove", enabled = true, speed = 4, bezier = "smoothIn", style = "slide" })
    hl.animation({ leaf = "border", enabled = true, speed = 5, bezier = "default" })
    hl.animation({ leaf = "fade", enabled = true, speed = 5, bezier = "smoothIn" })
    hl.animation({ leaf = "fadeDim", enabled = true, speed = 5, bezier = "smoothIn" })
    hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "default" })
  '';
}
