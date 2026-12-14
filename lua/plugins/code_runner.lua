return {
  "CRAG666/code_runner.nvim",
  config = function()
    require("code_runner").setup({
      mode = "float",
      focus = true,
      startinsert = true,
      float = {
        border = "rounded",
        height = 0.8,
        width = 0.8,
      },
      -- Customize or add commands for your languages
      filetype = {
        python = "python3 -u",
        javascript = "node",
        typescript = "deno run",
        rust = "cd $dir && rustc $fileName && $dir/$fileNameWithoutExt",
        c = "cd $dir && gcc $fileName -o $fileNameWithoutExt && $dir/$fileNameWithoutExt",
      },
    })

    -- Press <leader>r to save and run
    vim.keymap.set("n", "<leader>r", ":w<CR>:RunCode<CR>", { silent = true, desc = "Run code" })
  end,
}

