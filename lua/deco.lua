local ns = vim.api.nvim_create_namespace("my.dir.classify")
local devicons = require("nvim-web-devicons")

local function update_icons(buf)
    vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)

    local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)

    for row, name in ipairs(lines) do
        if name ~= "" then
            local icon, hl

            if name:sub(-1) == "/" then
                icon, hl = "󰉋", "Directory"
            else
                icon, hl = devicons.get_icon(
                    name,
                    vim.fn.fnamemodify(name, ":e"),
                    { default = true }
                )
            end

            if icon then
                vim.api.nvim_buf_set_extmark(buf, ns, row - 1, 0, {
                    sign_text = icon,
                    sign_hl_group = hl or "Normal",
                })
            end
        end
    end
end

vim.api.nvim_create_autocmd("FileType", {
    pattern = "directory",
    callback = function(args)
        vim.wo.signcolumn = "yes:1"
        update_icons(args.buf)

        vim.api.nvim_create_autocmd("TextChanged", {
            buffer = args.buf,
            callback = function()
                update_icons(args.buf)
            end,
        })
    end,
})
