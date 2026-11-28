local apps = require("apps")
local settings = {
    cursor_size = 24,
}

require("monitors")
require("input")
require("style").setup({ cursor_size = settings.cursor_size })
require("rules")
require("layouts")

local animations = require("animations")
local spacekeys = require("spacekeys").setup({
    apps = apps,
    windows_out_speed = animations.windowsOut_speed_ms,
})
require("binds").setup({
    apps = apps,
    spacekeys = spacekeys,
})

hl.on("hyprland.start", function()
    hl.exec_cmd(apps.terminal)
    hl.exec_cmd("quickshell & awww-daemon & sunsetr & sunshine")
    hl.exec_cmd("hyprctl setcursor Adwaita " .. settings.cursor_size)
end)
