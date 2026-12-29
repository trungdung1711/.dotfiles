------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/configuring/core/monitors/
hl.monitor({
    output = "eDP-1",
    mode = "1920x1080@60.01",
    position = "0x0",
    scale = 0.83,
    vrr = 1,
})

-- Faillback rules
hl.monitor({
  output = "",
  mode = "preferred",
  position = "auto",
  scale = 1
})
