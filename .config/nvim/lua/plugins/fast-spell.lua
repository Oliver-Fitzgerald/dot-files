return {
	"lucaSartore/fastspell.nvim",
    -- automatically run the installation script on windows and linux)
    -- if this doesn't work for some reason, you can 
    build = function ()
        local base_path = vim.fn.stdpath("data") .. "/lazy/fastspell.nvim"
        local cmd = base_path .. "/lua/scripts/install." .. (vim.fn.has("win32") and "cmd" or "sh")
        vim.system({cmd})
    end,

	config = function()
		local fastspell = require("fastspell")

        -- call setup to initialize fastspell
        fastspell.setup({
            -- Optionally put your custom configurations here
            cspell_json_file_path = vim.fn.stdpath("config") .. "/lua/plugins/config/cspell.json"
        })
        
        -- underline the misspelled word itself, and drop the sign-column "I"
        -- (fastspell scopes its diagnostics under its own namespace, so this
        -- only affects fastspell's diagnostics, not LSP/linter ones)
        vim.diagnostic.config({
            underline = {
                severity = { min = vim.diagnostic.severity.HINT },
            },
            signs = false,
        }, vim.api.nvim_create_namespace("fastspell"))

        -- decide when to run the spell checking (see :help events for full list)
        -- image patterns hijacked by image.nvim (and other binary/special buffers)
        -- should never be spell-checked: they have no real text lines, which
        -- causes nvim_buf_get_lines to throw "Index out of bounds" inside
        -- fastspell's deferred callback.
        local image_extensions = { "png", "jpg", "jpeg", "gif", "webp", "avif" }

        vim.api.nvim_create_autocmd({"TextChanged", "TextChangedI", "BufEnter", "WinScrolled"}, {
            callback = function(_)
                -- skip special buffers (e.g. images hijacked by image.nvim, terminals,
                -- quickfix, etc.) that don't contain normal editable text
                if vim.bo.buftype ~= "" then
                    return
                end

                local ext = vim.fn.expand("%:e"):lower()
                for _, image_ext in ipairs(image_extensions) do
                    if ext == image_ext then
                        return
                    end
                end

                -- decide the area in your buffer that will be checked. This is the default configuration,
                -- and look for spelling mistakes ONLY in the lines of the bugger that are currently displayed
                -- for more advanced configurations see the section bellow
                local first_line = vim.fn.line('w0')-1
                local last_line = vim.fn.line('w$')
                fastspell.sendSpellCheckRequest(first_line, last_line)
			end,
		})
	end,
}
