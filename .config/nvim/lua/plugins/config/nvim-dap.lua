return {
    setup = function()
        local dap = require("dap")

        local keymap = vim.keymap.set
        local opts = { silent = true }

        keymap("n", "<F5>", dap.continue, opts)
        keymap("n", "<F10>", dap.step_over, opts)
        keymap("n", "<F11>", dap.step_into, opts)
        keymap("n", "<F12>", dap.step_out, opts)
        keymap("n", "<Leader>db", dap.toggle_breakpoint, opts)
        keymap("n", "<Leader>dB", function()
            dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
        end, opts)
        keymap("n", "<Leader>dr", dap.repl.open, opts)
        keymap("n", "<Leader>dl", dap.run_last, opts)
        keymap("n", "<Leader>dt", dap.terminate, opts)

        -- Hover to inspect the value of the variable under the cursor.
        keymap("n", "<Leader>dh", function()
            require("dapui").eval(nil, { enter = true })
        end, opts)
    end,
}
