return {
    setup = function()
        local jdtls = require("jdtls")

        local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ':p:h:t')
        local workspace_dir = vim.fn.expand("~/.jdtls/workspace/") .. project_name

        local mason_registry = require("mason-registry")
        local java_debug_pkg = mason_registry.get_package("java-debug-adapter")
        local java_debug_path = java_debug_pkg:get_install_path()

        -- Bundle jars contribute extra `workspace/executeCommand` commands
        -- to jdtls (e.g. vscode.java.resolveMainClass, resolveClasspath).
        -- Without this, nvim-jdtls can't discover debug configs.
        local bundles = {
            vim.fn.glob(
                java_debug_path .. "/extension/server/com.microsoft.java.debug.plugin-*.jar",
                true
            ),
        }

        local config = {
            cmd = {
                "jdtls",
                "-data", workspace_dir,
            },
            root_dir = require("jdtls.setup").find_root({ ".git", "mvnw", "gradlew", "pom.xml" }),

            init_options = {
                bundles = bundles,
            },

            -- Called once the jdtls LSP client attaches to the buffer.
            -- This is where we wire up nvim-dap so debug configs are
            -- auto-discovered per project instead of hardcoded.
            on_attach = function(client, bufnr)
                jdtls.setup_dap({ hotcodereplace = "auto" })
                jdtls.setup_dap_main_class_configs()
            end,
        }

        jdtls.start_or_attach(config)
    end,
}
