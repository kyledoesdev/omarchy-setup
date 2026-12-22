-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
-- omarchy_default_bindings = false
--
-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- omarchy_preinstalled_bindings = false

-- Load Omarchy defaults.
require("default.hypr.omarchy")

-- Put your personal overrides in these files. They're loaded after Omarchy's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })

-- Open Steam's main window maximized instead of Omarchy's small floating Steam window.
o.window({ class = "steam", title = "Steam" }, { tile = true, maximize = true })

-- Blue Prince is a streaming game: open it on the streaming mode's middle
-- screen (workspace 13, DP-1) instead of wherever focus happens to be.
-- workspace-mode also keeps it there when switching to Home.
o.window("steam_app_1569580", { workspace = "13" })

-- Enshrouded runs inside gamescope, so match its window by title. It lives on
-- Streaming's middle screen (workspace 13, DP-1); workspace-mode keeps it there too.
o.window({ class = "gamescope", title = "Enshrouded" }, { workspace = "13" })

-- YouTube Studio's chat, opened from the merged Twitch chat window for replies
-- and mod tools. Float it so it isn't tiled behind the streaming panels.
o.window("^brave-studio\\.youtube\\.com__.*-Default$", { float = true, center = true, size = { 480, 760 } })
