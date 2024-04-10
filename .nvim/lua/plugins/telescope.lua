return {

    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    dependencies = {"nvim-lua/plenary.nvim", {
        "nvim-telescope/telescope-live-grep-args.nvim",
        version = "^1.0.0"
    }, {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make"
    }, "nvim-tree/nvim-web-devicons", "folke/todo-comments.nvim"},
    config = function()
        local telescope = require("telescope")
        local actions = require("telescope.actions")

        telescope.setup({
            defaults = {
                path_display = {"smart"},
                mappings = {
                    i = {
                        ["<C-k>"] = actions.move_selection_previous, -- move to prev result
                        ["<C-j>"] = actions.move_selection_next, -- move to next result
                        ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist
                    }
                }
            },
            pickers = {
                find_files = {
                    follow = true,
                    hidden = true,
                    file_ignore_patterns = {".git/", "node_modules/", "vendor/"}
                },
                live_grep = {
                    follow = true,
                    hidden = true
                }
            },
            extensions = {}
        })

        telescope.load_extension("fzf")
        telescope.load_extension("live_grep_args")

    end
}
