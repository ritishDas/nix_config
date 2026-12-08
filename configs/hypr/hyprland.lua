------------------
---- MONITORS ----
------------------

hl.monitor({
  output   = "eDP-1",
  mode     = "preferred",
  position = "auto",
  scale    = 1.0,
})


---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "wezterm"
local fileManager = "thunar"
local editor      = "nvim"
local menu        = "tofi-drun -c ~/.config/tofi/configA --drun-launch=true"


-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
  hl.exec_cmd("awww-daemon")
  hl.exec_cmd("keymouse")
  -- hl.exec_cmd("wayvnc 0.0.0.0 5900")
  hl.exec_cmd("waybar")
  hl.exec_cmd("emote")
  hl.exec_cmd("eww daemon")
  hl.exec_cmd("eww open desktop_widget")

  hl.exec_cmd("batNotify")


  hl.exec_cmd("dunst")
  hl.exec_cmd("hyprpolkitagent")
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")
  hl.exec_cmd("nm-applet")
  hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
  hl.exec_cmd("hypridle")
  -- hl.exec_cmd('hyprctl plugin load "$HYPR_PLUGIN_DIR/lib/libHyprspace.so"')
  hl.exec_cmd("google-chrome file:///home/ritish/diary/index.md")

  -- Wallpaper alternatives (commented out)
  -- hl.exec_cmd([[mpvpaper -o "loop no-audio" '*' ~/Downloads/.wallpaper/got.mp4]])
  -- hl.exec_cmd([[bash -c 'WALLPAPER_DIR="$HOME/Downloads/images"; while true; do IMG=$(find "$WALLPAPER_DIR" -type f | shuf -n 1); awww img "$IMG" --transition-type grow --transition-duration 3 --resize fit; sleep 10; done' &]])
  -- hl.exec_cmd([[bash -c 'WALLPAPER_DIR="$HOME/Videos/lauma"; while true; do for video in "$WALLPAPER_DIR"/*.{mp4,mkv,webm,gif}; do [ -e "$video" ] || continue; pkill -x mpvpaper 2>/dev/null; mpvpaper -o "no-audio" "*" "$video"; done; done' &]])
end)


-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
  general = {
    gaps_in          = 4,
    gaps_out         = 4,
    border_size      = 2,
    col              = {
      active_border   = "rgba(dddddddd)",
      inactive_border = "rgba(595959aa)",
    },
    resize_on_border = true,
    layout           = "dwindle",
  },

  decoration = {
    rounding = 10,
    -- active_opacity   = 0.9,
    -- inactive_opacity = 0.8,
    blur = {
      enabled = false,
      -- brightness = 2,
    },
    shadow = {
      enabled = false,
      -- range = 20,
      -- color = 0x2211ff11,
    },
  },

  animations = {
    enabled = true,
  },

  dwindle = {
    preserve_split = true,
    force_split    = 0,
  },

  misc = {
    force_default_wallpaper  = 0,
    disable_hyprland_logo    = true,
    disable_splash_rendering = true,
    vrr                      = 0,
  },

  -- plugin = {
  --   overview = {
  --     gapsIn           = 5,
  --     gapsOut          = 20,
  --     borderSize       = 2,
  --     showNewWorkspace = true,
  --   },
  -- },
})

-- Curves & Animations
hl.curve("myBezier", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })

hl.animation({ leaf = "windows", enabled = true, speed = 4, bezier = "myBezier" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 4, bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border", enabled = true, speed = 3, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3, bezier = "default" })


---------------
---- INPUT ----
---------------

hl.config({
  input = {
    kb_layout    = "us",
    follow_mouse = 1,
    sensitivity  = 0.75,
    repeat_delay = 250,

    touchpad     = {
      disable_while_typing    = false,
      natural_scroll          = false,
      middle_button_emulation = false,
    },
  },
})

hl.gesture({
  fingers   = 3,
  direction = "horizontal",
  action    = "workspace",
})

hl.device({
  name        = "epic-mouse-v1",
  sensitivity = -0.5,
})

hl.device({
  name        = "tpps/2-ibm-trackpoint",
  sensitivity = 0,
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"

-- Applications & System
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("google-chrome"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("emote"))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + Q",
  hl.dsp.exec_cmd(
    [[bash -c 'ws=$(hyprctl activeworkspace -j | jq ".id"); hyprctl clients -j | jq -r ".[] | select(.workspace.id == $ws) | .address" | xargs -I {} hyprctl dispatch closewindow address:{}']]))
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + ESCAPE", hl.dsp.exec_cmd("wlogout"))
hl.bind("CTRL + ESCAPE", hl.dsp.exec_cmd("killall -r waybar || waybar"))

-- Layout & Window Management
hl.bind(mainMod .. " + S", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + W", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + ALT + P", hl.dsp.window.pin())

-- Focus (Vim keys)
hl.bind(mainMod .. " + ALT + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + ALT + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + ALT + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + ALT + J", hl.dsp.focus({ direction = "down" }))

-- Move Windows (Vim keys)
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))

-- Resize Windows (bindle -> locked + repeating)
hl.bind(mainMod .. " + CTRL + H", hl.dsp.window.resize({ x = -200, y = 0 }), { locked = true, repeating = true })
hl.bind(mainMod .. " + CTRL + L", hl.dsp.window.resize({ x = 200, y = 0 }), { locked = true, repeating = true })
hl.bind(mainMod .. " + CTRL + K", hl.dsp.window.resize({ x = 0, y = -200 }), { locked = true, repeating = true })
hl.bind(mainMod .. " + CTRL + J", hl.dsp.window.resize({ x = 0, y = 200 }), { locked = true, repeating = true })

-- Utilities (Clipboard, Colorpicker, Screenshots, Recording, Stopwatch)
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("hyprpicker -a"))
hl.bind(mainMod .. " + C",
  hl.dsp.exec_cmd("cliphist list | tofi --config ~/.config/tofi/configV | cliphist decode | wl-copy"))
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("cliphist wipe"))
hl.bind("Print", hl.dsp.exec_cmd("grimblast --notify copysave"))
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd("grimblast --notify copysave area"))
hl.bind(mainMod .. " + R",
  hl.dsp.exec_cmd(
    "wf-recorder --audio -p scale=1280:720 --audio-codec libopus -f ~/recording/recording_$(date +%F_%H-%M-%S).mp4"))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("pkill wf-recorder"))
hl.bind(mainMod .. " + Y", hl.dsp.exec_cmd("stopwatch toggle"))
hl.bind(mainMod .. " + SHIFT + Y", hl.dsp.exec_cmd("stopwatch reset"))

-- Workspaces [1-9]
for i = 1, 9 do
  hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

-- Workspace Navigation
hl.bind(mainMod .. " + Tab", hl.dsp.focus({ workspace = "previous" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + H", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + N", hl.dsp.focus({ workspace = "+1" }))
hl.bind(mainMod .. " + P", hl.dsp.focus({ workspace = "-1" }))
hl.bind(mainMod .. " + ALT + SHIFT + L", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mainMod .. " + ALT + SHIFT + H", hl.dsp.window.move({ workspace = "e-1" }))
hl.bind(mainMod .. " + ALT + SHIFT + N", hl.dsp.window.move({ workspace = "+1" }))

-- Special Workspace & Overview
-- hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd("hyprctl dispatch overview:toggle"))
hl.bind(mainMod .. " + X", hl.dsp.workspace.toggle_special("browser"))
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.window.move({ workspace = "special:browser", silent = true }))

-- Mouse Binds
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind("mouse:274", hl.dsp.exec_cmd(""))

-- Hardware Media & Brightness Keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pamixer -i 5 --allow-boost"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pamixer -d 5"))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("pamixer --default-source -m"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pamixer -t"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s +5%"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 5%-"))


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
  name  = "thunar-file-progress",
  match = { class = "thunar", title = "^(File Operation Progress)$" },
  float = true,
})

hl.window_rule({
  name  = "thunar-replace-confirm",
  match = { class = "thunar", title = "^(Confirm to replace files)$" },
  float = true,
})

hl.window_rule({
  name  = "float-pavucontrol",
  match = { class = "pavucontrol" },
  float = true,
})

hl.window_rule({
  name  = "float-nm-connection-editor",
  match = { class = "nm-connection-editor" },
  float = true,
})

hl.window_rule({
  name  = "float-hyprpicker",
  match = { class = "hyprpicker" },
  float = true,
})

hl.window_rule({
  name         = "idle-inhibit-fullscreen",
  match        = { class = ".*" },
  idle_inhibit = "fullscreen",
})

-- hl.workspace_rule({ workspace = "special:browser", on_created_empty = "google-chrome" })
