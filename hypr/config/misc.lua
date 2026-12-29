hl.config({
    general = {
        -- Games opt in per window via the `immediate` rule in windowrules.lua.
        allow_tearing = true,
    },
    dwindle = {
        preserve_split = true,
    },
    ecosystem = {
        no_update_news = true,
        no_donation_nag = true,
    },
    misc = {
        col = {
            splash = CACHYLGREEN,
        },
        middle_click_paste = false,
        enable_swallow = true,
        swallow_regex = "(kitty|ghostty|[Kk]onsole|Alacritty|gnome-terminal|xfce[0-9]?-terminal)",
        vrr = 3,
    },
    render = {
        -- Preset has 2 (on for games). With PoE2 it sent Hyprland 0.57.2 into a
        -- modeset on every frame ("Cannot commit when a page-flip is awaiting"
        -- in `hyprctl rollinglog`), locking the game at 30 fps. 0 gives ~137.
        direct_scanout = 0,
        -- Use the option below if you find games constantly black screening for a couple seconds whenever direct scanout enables/disables
        -- non_shader_cm = 0,
    },
    xwayland = {
        force_zero_scaling = true
    },
})
