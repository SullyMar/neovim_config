-- Debug adapter setup
return {
    "mfussenegger/nvim-dap",
    dependencies = {
        --ui for debugging
        "rcarriga/nvim-dap-ui",
        "nvim-neotest/nvim-nio"
    },
    config = function()
        local dap = require("dap")
        local dapui = require("dapui")

        dapui.setup() --- default configs

        --event listener for when debugger is ran
        dap.listeners.before.launch.dapui_config = function()
            dapui.open()
        end

        -- keymap for toggle breakpoint
        vim.keymap.set("n", "<leader>dt", dap.toggle_breakpoint, { desc = "[D]ebug [T]oggle breakpoint"})

        --start debugger (opens debug ui as well)
        vim.keymap.set("n", "<leader>db", dap.continue, { desc = "Start Debug" })

        --close debug ui
        vim.keymap.set("n", "<leader>dd", dapui.close, {desc = "Close Debugger"})
    end
}
