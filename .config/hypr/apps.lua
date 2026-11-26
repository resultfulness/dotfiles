local terminal = "alacritty"
local floaty_terminal = terminal .. " --class float"

local function terminal_execute(term, cmd)
    if cmd == nil then
        return terminal
    end
    return term .. " -e " .. cmd
end

local function terminal_run(cmd)
    return terminal_execute(terminal, cmd)
end
local function floaty_terminal_run(cmd)
    return terminal_execute(floaty_terminal, cmd)
end

return {
    terminal = terminal,
    floaty_terminal = floaty_terminal,
    terminal_run = terminal_run,
    floaty_terminal_run = floaty_terminal_run,
    file_manager = terminal_run("yazi"),
    menu = "fuzzel",
    music = "strawberry",
    browser = "zen-browser",
}
