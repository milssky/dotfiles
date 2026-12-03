return {
    dir = vim.fn.stdpath("config"),
    name = "quicknotes",
    main = "quicknotes",
    keys = {
        {
            "<leader>mn",
            function()
                require("quicknotes").create()
            end,
            desc = "Create Markdown note",
        },
        {
            "<leader>mf",
            function()
                require("quicknotes").find()
            end,
            desc = "Find Markdown note",
        },
    },
    opts = {
        directory = "~/Documents/Notes",
        date_format = "%Y-%m-%d_%H-%M",
    },
}
