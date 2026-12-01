-- hyprland config in lua
hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        mouse_move_enables_dpms = true,
        key_press_enables_dpms = true,
        animate_mouse_windowdragging = false,
        initial_workspace_tracking = 2,
        focus_on_activate = false,

    },
    input = {
        accel_profile = "flat",
        sensitivity = 0,
        follow_mouse = 2,
    },
    render = {
        direct_scanout = true,
    },
    debug = {
        vfr = false;
    },
    general = {
        gaps_in = 5,
        gaps_out = 10,
        allow_tearing = true,
    },
    decoration = {
        rounding = 20,
        rounding_power = 2,
        blur = {
            enabled = true,
            size = 3,
            passes = 2,
            vibrancy = 0.1696,
        },
        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
        },
    },
})
--Monitors

hl.monitor({
    output = "DP-3",
    mode = "2560x1440@180",
    position = "0x0",
    scale = 1.0,
    vrr = 2
})
hl.monitor({
    output = "HDMI-A-1",
    mode = "1920x1080@60",
    position = "2560x0",
    scale = 1.0,
    transform = 3,
    vrr = 0
})

--Workspaces setup
hl.workspace_rule({workspace = "1", monitor = "DP-3", default = true})
hl.workspace_rule({workspace = "2", monitor = "DP-3"})
hl.workspace_rule({workspace = "3", monitor = "DP-3"})
hl.workspace_rule({workspace = "4", monitor = "DP-3"})
hl.workspace_rule({workspace = "5", monitor = "DP-3"})
hl.workspace_rule({workspace = "6", monitor = "HDMI-A-1", default = true})
hl.workspace_rule({workspace = "7", monitor = "HDMI-A-1"})
hl.workspace_rule({workspace = "8", monitor = "HDMI-A-1"})
hl.workspace_rule({workspace = "9", monitor = "HDMI-A-1"})
hl.workspace_rule({workspace = "10", monitor = "HDMI-A-1"})

--Window Rules
hl.window_rule({ match = { content = "game"}, render_unfocused = true, no_blur = true, no_anim = true, immediate = true })
hl.window_rule({ match = { class = "^steam_app_.*$" }, render_unfocused = true, no_blur = true, no_anim = true, immediate = true })
hl.window_rule({ match = { class = "ffxiv_dx11.exe" }, render_unfocused = true, fullscreen = true, no_blur = true, no_anim = true, immediate = true })
hl.window_rule({ match = { modal = true }, float = true })
hl.window_rule({ match = { class = ".*dialog.*" }, float = true })
hl.window_rule({ match = { class = "Unity", title = "" }, no_focus = true })
hl.window_rule({ name = "unity-float-subwindows",match = { class = "^(Unity)$" }, float = true })
hl.window_rule({ name = "unity-tooltip-nofocus", match = { class = "^(Unity)$", title = "^(UnityTooltipWindow)$", }, no_focus = true})

-- Binds
local Mod = "SUPER" -- Sets "Windows" key as main modifier

hl.bind(Mod .. " + W", hl.dsp.window.swap({direction = "u"}))
hl.bind(Mod .. " + S", hl.dsp.window.swap({direction = "d"}))
hl.bind(Mod .. " + A", hl.dsp.window.swap({direction = "l"}))
hl.bind(Mod .. " + D", hl.dsp.window.swap({direction = "r"}))
hl.bind(Mod .. " + Q", hl.dsp.window.close())
hl.bind(Mod .. " + T", hl.dsp.exec_cmd("kitty"))
hl.bind(Mod .. " + Z", hl.dsp.exec_cmd("gsr-ui"))
hl.bind(Mod .. " + R", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))
hl.bind (Mod .. " + E", hl.dsp.exec_cmd("dolphin"))
hl.bind(Mod .. " + F", hl.dsp.window.fullscreen())
hl.bind(Mod .. " + B", hl.dsp.window.float({ action = "toggle" }))
hl.bind(Mod .. " + L", hl.dsp.exec_cmd("noctalia msg session lock"))
hl.bind("F12", hl.dsp.exec_cmd("grimblast copy area -f"))
hl.bind(Mod .. " + K", hl.dsp.exec_cmd("noctalia msg media playPause"))
hl.bind(Mod .. " + H", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"))
hl.bind("ALT + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_next())    -- Change focus to another window
    hl.dispatch(hl.dsp.window.bring_to_top()) -- Bring it to the top
end)

-- loop that allows you to swithc worspaces with SUPER + 1-0 and move windows to workspaces with SUPER + SHIFT + 1-0
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(Mod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(Mod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end
--mouse binds
hl.bind(Mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(Mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

--Autostart
hl.on("hyprland.start", function () 
  hl.exec_cmd("vesktop")
  hl.exec_cmd("udiskie &")
  hl.exec_cmd("easyeffects --gapplication-service")
  hl.exec_cmd("wl-clip-persist --clipboard regular ")
end)
