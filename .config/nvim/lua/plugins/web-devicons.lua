return {
    "nvim-tree/nvim-web-devicons",
    opts = {},
    config = function(_, opts)
        local devicons = require("nvim-web-devicons")
        devicons.setup(opts)

        -- Treat any filename containing "Dockerfile" (e.g. Dockerfile,
        -- Dockerfile.dev, api.Dockerfile) as a dockerfile icon.
        local dockerfile_icon, dockerfile_hl = devicons.get_icon("Dockerfile", "", { default = true })

        local original_get_icon = devicons.get_icon
        devicons.get_icon = function(name, ext, dopts)
            if name and name:match("Dockerfile") then
                return dockerfile_icon, dockerfile_hl
            end
            return original_get_icon(name, ext, dopts)
        end
    end,
}
