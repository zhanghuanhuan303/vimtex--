return {

  {
    "lervag/vimtex",
    lazy = false,
    init = function()
      vim.g.vimtex_compiler_method = "latexmk"
      vim.g.vimtex_view_method = "zathura"

      -- 正确的 latexmk 配置（关键修改）
      vim.g.vimtex_compiler_latexmk = {
        -- 指定使用 xelatex 引擎
        engine = "xelatex", -- 或者 "lualatex"

        -- 编译选项
        options = {
          "-verbose",
          "-file-line-error",
          "-synctex=1",
          "-interaction=nonstopmode",
          "-shell-escape",
        },
      }

      -- 调试信息：可以在编译时看到实际执行的命令
      vim.g.vimtex_compiler_latexmk_engines = {
        _ = "-xelatex", -- 设置默认引擎为 xelatex
      }
    end,
    ft = { "tex", "latex" },
  },
}
