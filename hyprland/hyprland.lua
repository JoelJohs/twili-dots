require("core.variables")
require("core.monitors.laptop")
require("core.input")
require("core.startup")
require("ui.appearance")
require("ui.animations")
require("ui.decorations")
require("ui.layer_rules")
require("ui.group")
require("ui.gestures")
require("binds.apps")
require("binds.workspaces")
require("binds.windows")
require("binds.mouse")
require("binds.navigation")
require("binds.media")
require("binds.resize")
require("binds.system")
require("rules.window_rules")
require("rules.workspaces")

-- Load persisted visual overrides from ~/.local/state/twili/hypr_overrides.conf (if present)
local function load_visual_overrides()
    local state_home = os.getenv("XDG_STATE_HOME")
    if not state_home or state_home == "" then
        local home = os.getenv("HOME")
        if not home or home == "" then return end
        state_home = home .. "/.local/state"
    end

    local f = io.open(state_home .. "/twili/hypr_overrides.conf", "r")
    if not f then return end

    local cfg = {}
    local monitor_rules = {}
    for line in f:lines() do
        local trimmed = line:match("^%s*(.-)%s*$")
        if trimmed ~= "" and trimmed:sub(1, 1) ~= "#" then
            local key_path, raw_val = trimmed:match("^([%w_:]+)%s*=%s*(.+)$")
            if key_path == "monitor" and raw_val then
                table.insert(monitor_rules, raw_val)
            elseif key_path and raw_val then
                local val
                if raw_val == "true" then
                    val = true
                elseif raw_val == "false" then
                    val = false
                else
                    val = tonumber(raw_val) or raw_val
                end

                local parts = {}
                for part in key_path:gmatch("[^:]+") do
                    table.insert(parts, part)
                end

                if #parts >= 2 then
                    local cursor = cfg
                    for i = 1, #parts - 1 do
                        local k = parts[i]
                        if type(cursor[k]) ~= "table" then
                            cursor[k] = {}
                        end
                        cursor = cursor[k]
                    end
                    cursor[parts[#parts]] = val
                end
            end
        end
    end
    f:close()

    if next(cfg) ~= nil and hl and hl.config then
        hl.config(cfg)
    end
    if hl and hl.monitor then
        for _, rule in ipairs(monitor_rules) do
            local parts = {}
            for p in rule:gmatch("[^,]+") do
                parts[#parts + 1] = p:match("^%s*(.-)%s*$")
            end
            if parts[1] then
                if parts[2] == "disable" then
                    if not parts[1]:match("^eDP") then
                        hl.monitor({ output = parts[1], disabled = true, mirror = "" })
                    end
                else
                    local mirror_val = (parts[5] == "mirror" and parts[6]) and parts[6] or ""
                    hl.monitor({
                        output = parts[1],
                        disabled = false,
                        mode = parts[2] or "preferred",
                        position = parts[3] or "auto",
                        scale = tonumber(parts[4]) or 1,
                        mirror = mirror_val,
                    })
                end
            end
        end
    end
end

pcall(load_visual_overrides)
