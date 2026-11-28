local terminal = "alacritty"
local floaty_terminal = terminal .. " --class float"

local function terminal_execute(term, cmd)
    if cmd == nil then return terminal end
    return term .. " -e " .. cmd
end

local function terminal_run(cmd) return terminal_execute(terminal, cmd) end
local function floaty_terminal_run(cmd)
    return terminal_execute(floaty_terminal, cmd)
end

local satty = [[satty -f - \
    --initial-tool=arrow \
    --copy-command=wl-copy \
    --actions-on-escape="save-to-clipboard,exit" \
    --brush-smooth-history-size=5
]]

local screenshot = {
    region = [[grim -t ppm -g "$(slurp -d)" - | ]] .. satty,
    screen = "grim -t ppm - | " .. satty,
    window = [[
    hyprctl activewindow -j |
    jq -r '. | "\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1])"' |
    grim -t ppm -g - - |
]] .. satty,
}

local volume = {
    up = "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+",
    down = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-",
    mute = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle",
    mute_mic = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle",
}

local function get_backlight_exists()
    local handle = io.popen("ls /sys/class/backlight")
    if handle == nil then return false end
    local line = handle:read()
    handle:close()

    if line == nil then return false end

    return true
end

local brightness = {}
if get_backlight_exists() then
    brightness.up = "brightnessctl --class=backlight set 5%+"
    brightness.down = "brightnessctl --class=backlight set 5%-"
    brightness.set = function(amt)
        return "brightnessctl --class=backlight set " .. amt .. "%"
    end
else
    -- on ddcutil, up and down are annoying so let's just not
    local help =
        "notify-send brightness 'using ddcutil: set brightness directly'"
    brightness.up = help
    brightness.down = help
    brightness.set = function(amt)
        return string.format("ddcutil setvcp 10 " .. amt)
    end
end

return {
    terminal = terminal,
    floaty_terminal = floaty_terminal,
    terminal_run = terminal_run,
    floaty_terminal_run = floaty_terminal_run,
    file_manager = terminal_run("yazi"),
    volume_manager = floaty_terminal_run("wiremix -v output -s extracompat"),
    menu = terminal .. " --class otter -e otter-launcher",
    music = "strawberry",
    browser = "zen-browser",
    lock = "hyprlock",
    color_picker = "hyprpicker --autocopy",
    screenshot = screenshot,
    volume = volume,
    brightness = brightness,
}
