local function make_task(target)
  return function()
    local overseer = require("overseer")
    local task = overseer.new_task({
      name = "make " .. target,
      cmd = { "make", target },
      components = {
        { "on_output_quickfix", open = true },
        "default",
      },
    })
    task:start()
  end
end

return {
  {
    "stevearc/overseer.nvim",
    cmd = { "OverseerRun", "OverseerToggle" },
    keys = {
      { "<leader>mm", "<cmd>OverseerRun<CR>", desc = "Make picker" },
      { "<leader>mo", "<cmd>OverseerToggle<CR>", desc = "Make output" },
      { "<leader>mh", make_task("help"), desc = "Make help" },
      { "<leader>mb", make_task("build"), desc = "Make build" },
      { "<leader>mbr", make_task("build-release"), desc = "Make build-release" },
      { "<leader>mr", make_task("run"), desc = "Make run" },
      { "<leader>mt", make_task("test"), desc = "Make test" },
      { "<leader>mta", make_task("test-all"), desc = "Make test-all" },
      { "<leader>ml", make_task("lint"), desc = "Make lint" },
      { "<leader>mf", make_task("format"), desc = "Make format" },
      { "<leader>mc", make_task("clean"), desc = "Make clean" },
      { "<leader>mz", make_task("compress"), desc = "Make compress" },
      { "<leader>ma", make_task("check-arch"), desc = "Make check-arch" },
    },
    opts = {
      task_list = {
        direction = "bottom",
      },
    },
  },
}
