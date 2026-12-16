return {
  "prjctimg/p5.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  build = "./scripts/install-p5d.sh",
  config = function()
    require("p5").setup({})

    -- WORKAROUND: p5.nvim's setup() unconditionally schedules a background
    -- `p5d --version` check ~100ms after startup, with no config flag to
    -- disable it. The installed `p5d` binary doesn't handle `--version`
    -- properly: instead of printing a version and exiting, it falls through
    -- to starting a full live-reload dev server bound to the current
    -- directory, which then scaffolds that directory into a p5.js project
    -- and leaves an orphaned server running. Neutralize the check itself
    -- (not the binary) so every plain `nvim` launch doesn't spawn a stray
    -- server in whatever directory you happen to be in.
    -- Upstream bug, revisit/remove once p5d's --version flag is fixed:
    -- https://github.com/prjctimg/p5d
    require("p5.server").check_update = function(_, cb)
      if type(cb) ~= "function" and type(_) == "function" then
        cb = _
      end
      if cb then
        cb(true)
      end
    end
  end
};
