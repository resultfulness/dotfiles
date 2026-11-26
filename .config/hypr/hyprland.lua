local apps = require("apps")
local settings = {
    cursor_size = 24,
}

require("monitors")
require("input")
require("style").setup({ cursor_size = settings.cursor_size })
require("rules")

local binds = require("binds").setup({ apps = apps })
require("layouts")
local animations = require("animations")

require("submaps").setup({
    apps = apps,
    super = binds.super,
    windows_out_speed = animations.windowsOut_speed_ms,
})

hl.on("hyprland.start", function()
    hl.exec_cmd(apps.terminal)
    hl.exec_cmd("quickshell & awww-daemon & sunsetr & sunshine")
    hl.exec_cmd("hyprctl setcursor Adwaita " .. settings.cursor_size)
end)
