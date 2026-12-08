{ ... }:

{
  programs.nvf.settings.vim.luaConfigRC.piNvim = ''
    vim.opt.runtimepath:prepend(vim.fn.expand("~/pi.nvim"))
    require("pi_nvim").setup({
      extension_path = vim.fn.expand("~/pi.nvim/pi/extension.ts"),
      ensure_sidekick = function() require("lz.n").trigger_load("sidekick.nvim") end,
      inline = { worker_args = { "--start-mode", "write" }, timeout_ms = 300000 },
    })
    vim.keymap.set("n", "<leader>pa", "<cmd>PiChat<CR>", { desc = "Pi chat" })
    vim.keymap.set("n", "<leader>po", "<cmd>PiConnect<CR>", { desc = "Pi connect to hosted session" })
    vim.keymap.set("n", "<leader>ph", "<cmd>checkhealth pi_nvim<CR>", { desc = "Pi health check" })
    vim.keymap.set("n", "<leader>pi", "<cmd>PiInline<CR>", { desc = "Pi inline proposal" })
    vim.keymap.set("x", "<leader>pi", ":PiInline<CR>", { desc = "Pi selected-line proposal" })
    vim.keymap.set("n", "<leader>px", "<cmd>PiAsk<CR>", { desc = "Pi ask inline" })
    vim.keymap.set("x", "<leader>px", ":PiAsk<CR>", { desc = "Pi ask about selected lines" })
    vim.keymap.set("n", "<leader>ps", "<cmd>PiAskHistory<CR>", { desc = "Pi search Ask history" })
    vim.keymap.set("n", "<leader>pd", "<cmd>PiDelegate<CR>", { desc = "Pi delegate task" })
    vim.keymap.set("n", "<leader>pr", "<cmd>PiReview<CR>", { desc = "Pi review task" })
    vim.keymap.set("n", "<leader>pm", "<cmd>PiReviewMark<CR>", { desc = "Pi mark current review stop" })
    vim.keymap.set("n", "<leader>pn", "<cmd>PiReviewNext<CR>", { desc = "Pi next review stop" })
    vim.keymap.set("n", "<leader>pp", "<cmd>PiReviewPrev<CR>", { desc = "Pi previous review stop" })
    vim.keymap.set("n", "<leader>pg", "<cmd>PiGuidance toggle<CR>", { desc = "Pi toggle new-task guidance" })
    vim.keymap.set("n", "<leader>pc", "<cmd>PiCancel<CR>", { desc = "Pi cancel inline worker" })
  '';
}
