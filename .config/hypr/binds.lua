local function super(key) return "SUPER + " .. key end
local function shift(key) return "SHIFT + " .. key end
local function alt(key) return "ALT + " .. key end

local function setup(opts)
    local apps = opts.apps

    hl.bind(super("q"), hl.dsp.exec_cmd(apps.terminal))
    hl.bind(super("c"), hl.dsp.window.close())
    hl.bind(super("m"), hl.dsp.exit())

    hl.bind(super("e"), hl.dsp.exec_cmd(apps.file_manager))
    hl.bind(super("comma"), hl.dsp.exec_cmd(apps.menu))
    hl.bind(super("space"), hl.dsp.submap(opts.spacekeys.main))

    hl.bind(super("return"), hl.dsp.exec_cmd(apps.terminal))
    hl.bind(super(shift("s")), hl.dsp.exec_cmd(apps.screenshot.region))
    hl.bind(super(alt("l")), hl.dsp.exec_cmd(apps.lock))

    hl.bind(super("v"), hl.dsp.window.float({ action = "toggle" }))
    hl.bind(
        super(shift("v")),
        hl.dsp.window.cycle_next({
            floating = true,
            tiled = true,
        })
    )
    hl.bind(super("t"), hl.dsp.layout("togglesplit"))
    hl.bind(super("p"), hl.dsp.window.pseudo())
    hl.bind(super(shift("p")), function()
        hl.dispatch(hl.dsp.window.pseudo())
        hl.dispatch(hl.dsp.window.resize({
            y = 9999,
            x = 1280,
        }))
    end)
    hl.bind(super("equal"), hl.dsp.layout("splitratio 1.0 exact"))
    hl.bind(super("f"), hl.dsp.window.fullscreen({ mode = "maximized" }))
    hl.bind(
        super(shift("f")),
        hl.dsp.window.fullscreen({ mode = "fullscreen" })
    )

    hl.bind(super("h"), hl.dsp.focus({ direction = "left" }))
    hl.bind(super("l"), hl.dsp.focus({ direction = "right" }))
    hl.bind(super("k"), hl.dsp.focus({ direction = "up" }))
    hl.bind(super("j"), hl.dsp.focus({ direction = "down" }))

    hl.bind(super(shift("h")), hl.dsp.window.move({ direction = "left" }))
    hl.bind(super(shift("l")), hl.dsp.window.move({ direction = "right" }))
    hl.bind(super(shift("k")), hl.dsp.window.move({ direction = "up" }))
    hl.bind(super(shift("j")), hl.dsp.window.move({ direction = "down" }))

    hl.bind(
        super("f2"),
        hl.dsp.exec_cmd("kill $(pgrep quickshell) && quickshell")
    )

    local workspace_names = { "term", "web", "dev", "game", "music" }

    for i = 1, 10 do
        local key = i % 10 -- 10 maps to key 0
        hl.bind(super(key), hl.dsp.focus({ workspace = i }))
        hl.bind(super(shift(key)), hl.dsp.window.move({ workspace = i }))

        if workspace_names[i] ~= nil then
            hl.workspace_rule({
                workspace = tostring(i),
                default_name = workspace_names[i],
                persistent = true,
            })
        end
    end

    hl.bind(super("mouse_down"), hl.dsp.focus({ workspace = "e+1" }))
    hl.bind(super("mouse_up"), hl.dsp.focus({ workspace = "e-1" }))

    hl.bind(super("mouse:272"), hl.dsp.window.drag(), { mouse = true })
    hl.bind(super("mouse:273"), hl.dsp.window.resize(), { mouse = true })

    local function bind_media(key, exec, repeating)
        hl.bind(
            key,
            hl.dsp.exec_cmd(exec),
            { locked = true, repeating = repeating }
        )
    end

    bind_media("XF86AudioRaiseVolume", apps.volume.up, true)
    bind_media("XF86AudioLowerVolume", apps.volume.down, true)
    bind_media("XF86AudioMute", apps.volume.mute)
    bind_media("XF86AudioMicMute", apps.volume.mute_mic)

    bind_media("XF86MonBrightnessUp", apps.brightness.up, true)
    bind_media("XF86MonBrightnessDown", apps.brightness.down, true)

    bind_media("XF86AudioNext", "playerctl next")
    bind_media("XF86AudioPause", "playerctl play-pause")
    bind_media("XF86AudioPlay", "playerctl play-pause")
    bind_media("XF86AudioPrev", "playerctl previous")
end

return { setup = setup }
