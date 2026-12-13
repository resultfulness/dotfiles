vim.pack.add({
    "https://github.com/jesseleite/noirbuddy.nvim",
    "https://github.com/tjdevries/colorbuddy.nvim",
})

require("noirbuddy").setup({
    colors = {
        background = "#171717",
        primary = "#e26f8f",
    },
})
