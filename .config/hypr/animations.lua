hl.config({ animations = { enabled = true } })

hl.curve(
    "easeOutQuint",
    { type = "bezier", points = { { 0.22, 1 }, { 0.36, 1 } } }
)

local wos = 1.5
local windowsOut_speed_ms = wos * 100

hl.animation({ leaf = "border", enabled = false })
hl.animation({ leaf = "fade", enabled = false })

-- stylua: ignore
local animations = {
    { "windows"      , 2.5, "easeOutQuint", "popin 60%" },
    { "windowsOut"   , wos, "linear"      , "popin 60%" },
    { "fadeOut"      , 1.5, "linear"      , }            ,
    { "layers"       , 2.5, "easeOutQuint", }            ,
    { "layersOut"    , 1.5, "linear"      , "fade" }     ,
    { "fadeLayersIn" , 3.5, "easeOutQuint", }            ,
    { "fadeLayersOut", 1.5, "linear"      , }            ,
    { "workspaces"   , 3.5, "easeOutQuint", "slidevert" },
}

for _, args in ipairs(animations) do
    hl.animation({
        enabled = true,
        leaf = args[1],
        speed = args[2],
        bezier = args[3],
        style = args[4],
    })
end

return {
    windowsOut_speed_ms = windowsOut_speed_ms,
}
