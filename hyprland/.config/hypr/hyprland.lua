-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/Start/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")


------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    transform = 0, -- 0=normal, 1=90, 2=180, 3=270, 4=flipped, 5=flip+90, 6=flip+180,7=flip+270
    scale    = "auto",
    vrr = 1, -- 2 for fullscreen only, 3 for fullscreen/video-games
    cm = "auto", -- color management
    icc = "/usr/share/color/icc/colord/Rec709.icc"
})


---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal    = "kitty"
local fileManager = "nautilus"
local menu        = "hyprlauncher"
--local browser        = "flatpak run app.zen_browser.zen"
local browser        = "firefox"


-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function () 
	hl.exec_cmd("ulauncher --hide-window") -- Autostart the Ulauncher background daemon
	hl.exec_cmd("kdeconnect-cli") -- Autostart the Ulauncher background daemon
	hl.exec_cmd("swayosd-server & ")
	hl.exec_cmd("gnome-clocks", { workspace = "2 silent" })
	hl.exec_cmd("hypridle")
	hl.exec_cmd("awww-daemon")
	hl.exec_cmd("nm-applet & blueman-applet &")
	hl.exec_cmd("waybar & dropbox &")
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_THEME", "Cartoonish-Bold")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("GTK_THEME", "Adwaita-dark")


-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")


-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
    general = {
        gaps_in  = 2,
        gaps_out = 0,

        border_size = 0,

        col = {
            active_border   = { colors = {"rgba(11aaddcc)", "rgba(00ff99ee)"}, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 8,
        rounding_power = 2,
	   dim_inactive = true,
	   dim_strength = 0.2,  -- Value between 0.0 and 1.0 (how much to dim the inactive windows)

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.00,
        inactive_opacity = 0.95,

        shadow = {
            enabled      = false,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled   = true,
            size      = 6,
            passes    = 2,
            vibrancy  = 0.1696,
	    xray = false              -- Prevents rendering blur beneath floating windows
        },
    },

    animations = {
        enabled = true,
    },
    xwayland = {
        force_zero_scaling = true
    }
})

-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })
hl.curve( "overshoot",     { type = "bezier", points = { {0.5, 0.9}, {0.1, 1.1} } } )

-- Default springs
--hl.curve("easy",           { type = "spring", mass = 2.500, stiffness = 71.2633, dampening = 15.8273644 })
hl.curve("easy",          { type = "spring", mass = 1.0900, stiffness = 170.2633, dampening = 18.8273644 })
hl.curve( "rubber",        { type = "spring", mass = 1.000, stiffness = 70.0000, dampening = 10.0000000 } )
hl.curve("easy2",          { type = "spring", mass = 0.670, stiffness = 170.2633, dampening = 15.8273644 })

hl.animation({ leaf = "global"         , enabled = true,  speed = 10    , bezier = "default" })
hl.animation({ leaf = "border"         , enabled = true,  speed = 5.39  , bezier = "easeOutQuint" })
hl.animation({ leaf = "windows"        , enabled = true,  speed = 4.79  , bezier = "overshoot" })
hl.animation({ leaf = "windowsIn"      , enabled = true,  speed = 4.10  , spring = "easy",         style = "popin 50%" })
hl.animation({ leaf = "windowsOut"     , enabled = true,  speed = 4.49  , spring = "easy",       style = "popin 50%" })
hl.animation({ leaf = "fadeIn"         , enabled = true,  speed = 1.73  , bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut"        , enabled = true,  speed = 1.46  , bezier = "almostLinear" })
hl.animation({ leaf = "fade"           , enabled = true,  speed = 3.03  , bezier = "quick" })
hl.animation({ leaf = "layers"         , enabled = true,  speed = 3.81  , bezier = "easeOutQuint", style = "slidefade 50%" })
hl.animation({ leaf = "layersIn"       , enabled = true,  speed = 4.00  , bezier = "easeOutQuint", style = "slidefade 50%" })
hl.animation({ leaf = "layersOut"      , enabled = true,  speed = 1.50  , bezier = "linear",       style = "slidefade 50%" })
hl.animation({ leaf = "fadeLayersIn"   , enabled = true,  speed = 1.79  , bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut"  , enabled = true,  speed = 1.39  , bezier = "almostLinear" })
hl.animation({ leaf = "workspaces"     , enabled = true,  speed = 5.00  , spring = "easy2", style = "slidefade 100%" })
hl.animation({ leaf = "workspacesIn"   , enabled = true,  speed = 2.00  , spring = "easy2", style = "slidefade 100%" })
hl.animation({ leaf = "workspacesOut"  , enabled = true,  speed = 2.00  , spring = "easy2", style = "slidefade 100%" })
hl.animation({ leaf = "zoomFactor"     , enabled = true,  speed = 7.00  , bezier = "quick" }) --Thala for reason

-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
    master = {
        new_status = "master",
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        focus_on_activate = true,
        force_default_wallpaper = 0,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = false, -- If true disables the random hyprland logo / anime girl background. :(
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",
        numlock_by_default = true,
        follow_mouse = 1,

        sensitivity = -0.1, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = true,
	    tap_to_click = false,
            disable_while_typing = false,
	    clickfinger_behavior = true,
            scroll_factor = 0.7 --Thala For reason
        },
    },

})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})


hl.device({
    name        = "etps/2-elantech-touchpad",
    enabled = true;
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Custom

hl.bind(mainMod .. " + SHIFT + Delete", hl.dsp.exec_cmd("wlogout"), { locked = true })
hl.bind(mainMod .. " + SHIFT + Space", hl.dsp.exec_cmd("catfish"), { locked = true })
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser), { locked = true })
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("swaync-client -t -s"), { locked = true })
    --Screenshots
    hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd("hyprshot -m window -o ~/Pictures/Screenshots"), { locked = true })
    hl.bind("CONTROL + SHIFT + Print", hl.dsp.exec_cmd("hyprshot -m output -o ~/Pictures/Screenshots"), { locked = true })
    hl.bind(" Print", hl.dsp.exec_cmd("hyprshot -m region -o ~/Pictures/Screenshots"), { locked = true })
hl.bind("XF86PowerOff",  hl.dsp.exec_cmd("wlogout"))
hl.bind("switch:off:Lid Switch",  hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + CONTROL + W", 
   --Wallpaper
   hl.dsp.exec_cmd([[img=$(find ~/Pictures/wallpapers/ -type f | shuf -n 1) && echo "$img" && wal -i "$img" && awww img "$img" --transition-type=random]]), 
    { locked = true }
)
hl.bind(mainMod .. "+ SHIFT + w", hl.dsp.exec_cmd("~/.config/hypr/scripts/wallpaper.sh"), { locked = true })


-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more

-- closeWindowBind:set_enabled(false)
-- hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
local closeWindowBind = hl.bind(mainMod .. " + Escape", hl.dsp.window.close())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd("ulauncher-toggle"))
hl.bind("ALT + SPACE", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + ALT + SPACE", hl.dsp.exec_cmd("wofi --show drun --allow-images"))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({mode=0}))
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("swayosd-client --output-volume +5"), { locked = true, repeating = true })
hl.bind("SHIFT + XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("swayosd-client --output-volume -5"),      { locked = true, repeating = true })
hl.bind("SHIFT + XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })

hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("swayosd-client --brightness +5"),                  { locked = true, repeating = true })
hl.bind("SHIFT + XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 1%+"),                  { locked = true, repeating = true })

hl.bind("SHIFT + XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 1%-"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("swayosd-client --brightness -5"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true, release = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true})
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true})
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true, release = true })


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
hl.layer_rule({
    match = { namespace = "selection" },
    no_anim = true
})
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
match = {class = "catfish"},
float = true
})

hl.window_rule({
match = {class = "org.pulseaudio.pavucontrol"},
float = true,
size = {750,500}
})

hl.window_rule({
match = {class = "ulauncher"},
no_shadow = true,
border_size = 0;
float = true
})

hl.window_rule({
match = {class = "org.gnome.clocks"},
float = true,
size = {360,380};
})
