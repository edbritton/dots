local active_border_color = { colors = { "rgba(1e90ffaa)", "rgba(6272A4aa)"}, angle = 23 }
local inactive_border_color = "rgba(22222200)"

o.launch_on_start("hyprsunset")

hl.window_rule({
  match = { workspace = "w[1]" },
  border_color = "rgba(00000000)"
})

hl.animation({
  leaf = "workspaces",
  enabled = true,
  speed = 8,
  spring = "default",
  style = "slidefade 80%"
})

hl.config({
  general = {
    gaps_in = 3,
    gaps_out = 9,
    border_size = 4,

    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },

  decoration = {
    rounding = 16,
    rounding_power = 3.0,
    -- screen_shader = "~/Downloads/green.frag",
  },
  -- input = {
  --   touchpad = {
  --     natural_scroll = true,
  --     clickfinger_behaviour = true,
  --   }
  -- },
})

hl.bind("Ctrl_L + BACKSPACE", hl.dsp.send_shortcut({
  mods = "",
  key = "Delete",
}))


-- hl.gesture({ fingers = 4, direction = "horizontal", action = "workspace" })
--
-- hl.gesture({ fingers = 3, direction ="left", action = function() hl.dispatch(hl.dsp.send_shortcut({ window = "activewindow", mods = "ALT", key = "left" })) end })
-- hl.gesture({ fingers = 3, direction ="right", action = function() hl.dispatch(hl.dsp.send_shortcut({ window = "activewindow", mods = "ALT", key = "right" })) end })
