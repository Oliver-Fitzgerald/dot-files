return {
    setup = function()
        local dap = require("dap")
        local dapui = require("dapui")

        dapui.setup()

        -- Automatically open the UI (scopes/locals, watches, stack, breakpoints)
        -- when a debug session starts, and close it when it ends.
        dap.listeners.after.event_initialized["dapui_config"] = function()
            dapui.open()
        end
        dap.listeners.before.event_terminated["dapui_config"] = function()
            dapui.close()
        end
        dap.listeners.before.event_exited["dapui_config"] = function()
            dapui.close()
        end
    end,
}
