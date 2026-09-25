-- Workspace binds
for i = 1, 9 do
    hl.bind(
        CONFIG.keys.mainMod .. " + " .. i,
        hl.dsp.focus({ workspace = tostring(i) })
    )

    hl.bind(
        CONFIG.keys.mainMod .. " + SHIFT + " .. i,
        hl.dsp.window.move({ workspace = tostring(i) })
    )
end

-- Scratchpad toggle
hl.bind(
    CONFIG.keys.mainMod .. " + S",
    hl.dsp.workspace.toggle_special()
)

-- Move to scratchpad
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + S",
    hl.dsp.window.move({ workspace = "special" })
)

-- Terminal scratchpad
hl.bind(
    CONFIG.keys.mainMod .. " + SHIFT + RETURN",
    hl.dsp.exec_cmd("kitty --class kitty-scratchpad")
)
