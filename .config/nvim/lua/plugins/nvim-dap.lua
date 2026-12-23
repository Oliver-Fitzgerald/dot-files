return {
    "mfussenegger/nvim-dap",
    url = "https://codeberg.org/mfussenegger/nvim-dap",
    config = function()
        require("plugins.config.nvim-dap").setup()
    end,
}
