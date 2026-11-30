-- LSP keymaps are Neovim's defaults (:h lsp-defaults):
--   K hover, grn rename, gra code action, grr references, gri implementation,
--   grt type definition, gO document symbols, <C-s> signature help (insert),
--   ]d / [d next/prev diagnostic, <C-w>d diagnostic float,
--   <C-]> go to definition (via tagfunc), <C-t> jump back

return {
    {
        -- installs the servers (via mason) and enables them with vim.lsp.enable()
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig", -- default server configs (cmd, filetypes, root markers)
        },
        opts = {
            ensure_installed = { "clangd", "lua_ls", "pyright", "ruff" },
        },
    },
    {
        "hrsh7th/nvim-cmp",
        dependencies = { "hrsh7th/cmp-nvim-lsp" },
        config = function()
            local cmp = require("cmp")
            cmp.setup({
                sources = { { name = "nvim_lsp" } },
                mapping = cmp.mapping.preset.insert({
                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<C-e>"] = cmp.mapping.abort(),
                    ["<CR>"] = cmp.mapping.confirm({ select = false }),
                }),
            })

            vim.lsp.config("*", {
                capabilities = require("cmp_nvim_lsp").default_capabilities(),
            })
        end,
    },
}
