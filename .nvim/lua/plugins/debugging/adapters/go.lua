return {
    repository = "leoluz/nvim-dap-go",
    setup = function()
        local adapter = require("dap-go")
        adapter.setup()
    end
}
