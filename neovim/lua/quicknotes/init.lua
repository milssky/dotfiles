local M = {}

local config = {
    directory = "~/Documents/Notes",
    date_format = "%Y-%m-%d_%H-%M",
}

function M.setup(opts)
    config = vim.tbl_deep_extend("force", config, opts or {})
end

function M.create()
    vim.ui.input({
        prompt = "Note name (without .md): ",
        default = os.date(config.date_format),
    }, function(name)
        if not name or name == "" then
            return
        end

        if not vim.endswith(name, ".md") then
            name = name .. ".md"
        end

        local directory = vim.fn.expand(config.directory)

        vim.fn.mkdir(directory, "p")

        local path = vim.fs.joinpath(directory, name)

        local exists = vim.uv.fs_stat(path) ~= nil

        vim.cmd.edit(vim.fn.fnameescape(path))

        if not exists then
            vim.cmd.write()
        end
    end)
end

function M.find()
    require("telescope.builtin").find_files({
        cwd = vim.fn.expand(config.directory),
        prompt_title = "Notes",
        find_command = {
            "rg", "--files", "--glob", "*.md",
        },
    })
end
return M
