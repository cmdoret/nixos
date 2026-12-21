{host, ...}: let
  inherit
    (import ../../../hosts/${host}/variables.nix)
    browser
    terminal
    ;
    terminalCmd = {
        ghostty = "${terminal} +new-window";
    }.${terminal} or terminal;
in {
  wayland.windowManager.hyprland.extraConfig = ''
    local mod = "SUPER"
    local function exec(keys, cmd, opts) hl.bind(keys, hl.dsp.exec_cmd(cmd), opts) end
    local function zoom(f)
      return function()
        hl.config({ cursor = { zoom_factor = math.max(1, f(hl.get_config("cursor:zoom_factor"))) } })
      end
    end

    exec(mod .. " + Return", "${terminalCmd}")
    exec(mod .. " + SHIFT + B", "web-search")
    exec(mod .. " + B", "${browser}")
    exec(mod .. " + Y", "${terminalCmd} -e yazi")
    exec(mod .. " + S", "screenshootin")
    exec(mod .. " + C", "hyprpicker -a")
    exec(mod .. " + T", "pypr toggle term")
    exec(mod .. " + M", "pavucontrol")
    exec(mod .. " + F", "thunar")
    exec(mod .. " + SHIFT + R", "hypr-reload")
    hl.bind(mod .. " + Q", hl.dsp.window.close())
    hl.bind(mod .. " + P", hl.dsp.window.pseudo())
    hl.bind(mod .. " + SHIFT + I", hl.dsp.layout("togglesplit"))
    hl.bind(mod .. " + SHIFT + F", hl.dsp.window.fullscreen())
    hl.bind(mod .. " + SHIFT + SPACE", hl.dsp.window.float({ action = "toggle" }))

    for key, dir in pairs({ left = "left", right = "right", up = "up", down = "down", h = "left", l = "right", k = "up", j = "down" }) do
      hl.bind(mod .. " + " .. key, hl.dsp.focus({ direction = dir }))
      hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = dir }))
      hl.bind(mod .. " + ALT + " .. key, hl.dsp.window.swap({ direction = dir }))
    end

    for i = 1, 10 do
      local key = i % 10
      hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
      hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
    end
    hl.bind(mod .. " + minus", hl.dsp.workspace.toggle_special("special"))
    hl.bind(mod .. " + SHIFT + minus", hl.dsp.window.move({ workspace = "special:special" }))
    hl.bind(mod .. " + CONTROL + right", hl.dsp.focus({ workspace = "e+1" }))
    hl.bind(mod .. " + CONTROL + left", hl.dsp.focus({ workspace = "e-1" }))
    hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
    hl.bind(mod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

    hl.bind(mod .. " + CONTROL + mouse_down", zoom(function(z) return z + 0.5 end))
    hl.bind(mod .. " + CONTROL + mouse_up", zoom(function(z) return z - 0.5 end))
    hl.bind(mod .. " + SHIFT + mouse_up", zoom(function() return 1 end))

    hl.bind("ALT + Tab", function()
      hl.dispatch(hl.dsp.window.cycle_next())
      hl.dispatch(hl.dsp.window.bring_to_top())
    end)

    exec("XF86AudioRaiseVolume", "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+")
    exec("XF86AudioLowerVolume", "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-")
    exec("XF86AudioMute", "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")
    exec("XF86AudioPlay", "playerctl play-pause")
    exec("XF86AudioPause", "playerctl play-pause")
    exec("XF86AudioNext", "playerctl next")
    exec("XF86AudioPrev", "playerctl previous")
    exec("XF86MonBrightnessDown", "brightnessctl set 5%-")
    exec("XF86MonBrightnessUp", "brightnessctl set +5%")

    -- noctalia
    exec(mod .. " + escape", "noctalia msg session lock")
    exec(mod .. " + D", "noctalia msg panel-toggle launcher")
    exec(mod .. " + SHIFT + S", "noctalia msg panel-toggle session")
    exec(mod .. " + E", "noctalia msg panel-toggle launcher /emo")

    exec("switch:on:Lid Switch", "hypr-lid-close", { locked = true })
    -- reload re-applies the host's eDP-1 rule (resolution, position, scale)
    exec("switch:off:Lid Switch", "hyprctl reload", { locked = true })

    hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
    hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
  '';
}
