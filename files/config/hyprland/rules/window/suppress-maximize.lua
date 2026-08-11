hl.window_rule({
  match = {
    class = ".*",
  },
  name = "suppress-maximize-events",
  suppress_event = "maximize",
})
