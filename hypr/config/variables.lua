-- Hyprland default apps

TERMINAL     = "ghostty"
FILE_MANAGER = "dolphin"
BROWSER      = "firefox"
EDITOR       = "gnome-text-editor --new-window"
CALCULATOR   = "gnome-calculator"

-- Monitors (names from `hyprctl monitors`). Both are 4K at 60 Hz, scale 1.5.
-- MONITOR1 is the primary: workspace 1, the gaming workspace and launchers
-- land there. DP-1 is the Dell on the left. The LG on the right goes by its
-- description, because its port name has changed before (DP-3, then DP-2). If
-- the mouse crosses the wrong edge, swap the two values here and nothing else.
MONITOR1 = "DP-1"
MONITOR2 = "desc:LG Electronics LG HDR 4K"
MONITOR3 = ""
PRIMARY_MONITOR = MONITOR1

-- Workspaces per monitor (max 5). 1-2 live on MONITOR1, 3-4 on MONITOR2.
-- The gaming workspace is separate (Super+G, windowrules.lua).
NUM_WPM = 2
