-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Catppuccin handles backgrounds now — no transparent override needed

-- 42 School Orthodox Canonical Class Form Generator
vim.api.nvim_create_user_command("Canonical", function(opts)
    local class_name = opts.args
    if class_name == "" then
        vim.notify("Please provide a class name", vim.log.levels.ERROR)
        return
    end

    local hpp_name = class_name .. ".hpp"
    local cpp_name = class_name .. ".cpp"
    local upper_name = class_name:upper() .. "_HPP"

    local hpp_content = {
        "#ifndef " .. upper_name,
        "#define " .. upper_name,
        "",
        "#include <iostream>",
        "#include <string>",
        "",
        "class " .. class_name .. " {",
        "private:",
        "  ",
        "public:",
        "  " .. class_name .. "();",
        "  " .. class_name .. "(const " .. class_name .. " &other);",
        "  " .. class_name .. " &operator=(const " .. class_name .. " &other);",
        "  ~" .. class_name .. "();",
        "};",
        "",
        "#endif // " .. upper_name,
    }

    local cpp_content = {
        '#include "' .. hpp_name .. '"',
        "",
        class_name .. "::" .. class_name .. "() {",
        "}",
        "",
        class_name .. "::" .. class_name .. "(const " .. class_name .. " &other) {",
        "  *this = other;",
        "}",
        "",
        class_name .. " &" .. class_name .. "::operator=(const " .. class_name .. " &other) {",
        "  if (this != &other) {",
        "    // TODO: copy members",
        "  }",
        "  return (*this);",
        "}",
        "",
        class_name .. "::~" .. class_name .. "() {",
        "}",
    }

    local write_file = function(file_name, content)
        local f = io.open(file_name, "w")
        if f then
            for _, line in ipairs(content) do
                f:write(line .. "\n")
            end
            f:close()
            vim.notify("Created " .. file_name, vim.log.levels.INFO)
        else
            vim.notify("Failed to create " .. file_name, vim.log.levels.ERROR)
        end
    end

    write_file(hpp_name, hpp_content)
    write_file(cpp_name, cpp_content)

    vim.cmd("edit " .. hpp_name)
    vim.cmd("vsplit " .. cpp_name)
end, { nargs = 1, desc = "Generate Orthodox Canonical Class Form" })
