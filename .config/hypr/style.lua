local function setup(opts)
    local cursor_size = opts.cursor_size
    hl.config({
        general = {
            gaps_in = 4,
            gaps_out = 8,

            border_size = 4,

            col = {
                active_border = "rgb(e26f8f)",
                inactive_border = "rgb(4a4a4a)",
            },
        },

        decoration = {
            rounding = 2,
            shadow = { enabled = false },

            blur = {
                enabled = true,
                size = 5,
                passes = 3,
                vibrancy = 0.1696,
            },
        },

        ecosystem = {
            no_update_news = true,
            no_donation_nag = true,
        },
    })

    hl.env("XCURSOR_SIZE", cursor_size)
    hl.env("HYPRCURSOR_SIZE", cursor_size)
end

return {
    setup = setup,
}
