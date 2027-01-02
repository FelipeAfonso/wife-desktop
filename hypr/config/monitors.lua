-- Monitor wiki https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Outputs are named in variables.lua. Logical size at scale 1.5 is 2560x1440,
-- so the second monitor starts at x=2560.

hl.monitor({ output = MONITOR1, mode = "3840x2160@60", position = "0x0",    scale = 1.5 })
hl.monitor({ output = MONITOR2, mode = "3840x2160@60", position = "2560x0", scale = 1.5 })

-- Anything else that gets plugged in (TV, test cable) goes to the right.
hl.monitor({ output = "", mode = "preferred", position = "auto-right", scale = "auto" })

-- X11 games (everything under Proton) can't see the layout above. They take
-- the monitor on the first port as the main one and keep the mouse on it, so
-- with the cables swapped PoE2 drew on the Dell but got no clicks. Name the
-- primary for them. Changing it freezes a running game; repeating it is harmless.
local function setX11Primary()
    local m = hl.get_monitor(PRIMARY_MONITOR)
    if m then
        hl.exec_cmd("sh -c 'for i in 1 2 3 4 5; do xrandr --output " .. m.name .. " --primary && break; sleep 1; done'")
    end
end
hl.on("hyprland.start", setX11Primary)
hl.on("monitor.added", setX11Primary)
hl.on("config.reloaded", setX11Primary)
