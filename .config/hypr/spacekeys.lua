local function setup(opts)
    local apps = opts.apps
    local main = "main"

    local function reset() hl.dispatch(hl.dsp.submap("reset")) end

    local function bind_exec(key, exec, desc)
        hl.bind(key, hl.dsp.exec_cmd(exec), { description = desc or exec })
    end

    local function bind_exec_resetting(key, exec, desc)
        hl.bind(key, function()
            hl.dispatch(hl.dsp.exec_cmd(exec))
            reset()
        end, { description = desc or exec })
    end

    local function bind_exec_after_windows_out(key, exec, desc)
        hl.bind(key, function()
            hl.timer(function() hl.dispatch(hl.dsp.exec_cmd(exec)) end, {
                type = "oneshot",
                timeout = opts.windows_out_speed,
            })
            reset()
        end, { description = desc or exec })
    end

    local function bind_switch_submap(key, submap)
        hl.bind(key, hl.dsp.submap(submap), { description = "+" .. submap })
    end

    local function define_submap_wrapped(name, reset_or_fn, fn)
        local add_reset = fn ~= nil
        local the_fn = add_reset and fn or reset_or_fn
        local wrapped_fn = function()
            the_fn()

            hl.bind("backspace", hl.dsp.submap(main))
            hl.bind("escape", reset)
        end

        hl.define_submap(
            name,
            add_reset and reset_or_fn or wrapped_fn,
            add_reset and wrapped_fn or nil
        )
    end

    define_submap_wrapped(main, function()
        bind_switch_submap("d", "exec")
        bind_switch_submap("p", "power")
        bind_switch_submap("s", "screenshot")
        bind_switch_submap("b", "brightness")
        bind_switch_submap("n", "notifications")

        bind_exec_after_windows_out("c", apps.color_picker, "color picker")
        bind_exec_resetting("v", apps.volume_manager, "wiremix")
    end)

    define_submap_wrapped("exec", "reset", function()
        bind_exec("w", apps.browser)
        bind_exec("p", "prismlauncher")
        bind_exec("s", "steam")
        bind_exec("d", "discord & discover-overlay", "discord")
        bind_exec("k", "keepassxc")
        bind_exec("m", apps.music)
        bind_exec("c", apps.floaty_terminal_run("python"), "python repl")
    end)

    define_submap_wrapped("power", "reset", function()
        bind_exec("s", "systemctl suspend", "sleep")
        bind_exec("r", "reboot")
        bind_exec("o", "poweroff")
    end)

    define_submap_wrapped("screenshot", "reset", function()
        local screenshot = apps.screenshot
        bind_exec_after_windows_out("r", screenshot.region, "capture region")
        bind_exec_after_windows_out("s", screenshot.screen, "capture screen")
        bind_exec_after_windows_out("w", screenshot.window, "capture window")
    end)

    define_submap_wrapped("brightness", "reset", function()
        bind_exec("x", apps.brightness.set("100"), "max (100)")
        bind_exec("e", apps.brightness.set("44"), "eco (44)")
        bind_exec("m", apps.brightness.set("0"), "min (0)")
    end)

    define_submap_wrapped("notifications", "reset", function()
        bind_exec("a", "makoctl dismiss -a", "dismiss all")
        bind_exec("d", "makoctl dismiss", "dismiss last")
        bind_exec("r", "makoctl restore", "restore last")
    end)

    return { main = main }
end

return { setup = setup }
