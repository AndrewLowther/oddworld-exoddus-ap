local required = 0

local counted = {}
local found = 0
local total = 0

local MUDOKON_ITEM = "Mudokon"

local function truthy(value)
    return value == true or (type(value) == "number" and value ~= 0)
end

local function object(code)
    return Tracker:FindObjectForCode(code)
end

local function set_active(code, active)
    local o = object(code)
    if o then
        o.Active = active
    end
end

local function show_goal()
    local saved = object("saved")
    local goal = object("goal")
    if required then
        if goal then
            goal:SetOverlay((saved and saved.AcquiredCount or 0) .. "/" .. required)
        end
    end
end

local function reset_sections()
    local seen = {}
    for _, group in pairs(LOC) do
        if not seen[group] then
            seen[group] = true
            local section = object("@" .. group)
            if section then
                section.AvailableChestCount = section.ChestCount
            end
        end
    end
end

function enough_mudokons()
    local saved = object("saved")
    return (saved and saved.AcquiredCount or 0) >= required
end

local function on_clear(slot_data)
    counted, found, total = {}, 0, 0
    required = 0
    reset_sections()
    for _, code in pairs(KEY_CODES) do set_active(code, false) end
    local saved = object("saved")
    if saved then
        saved.AcquiredCount = 0
    end
    slot_data = type(slot_data) == "table" and slot_data or {}
    required = tonumber(slot_data.mudokons_required) or 0
    if slot_data.possession_checks ~= nil then
        set_active("opt_possessions", truthy(slot_data.possession_checks))
    end
    local secrets = true
    if slot_data and slot_data["secret_mudokons"] ~= nil then
        secrets = truthy(slot_data["secret_mudokons"])
    end
    local level_keys = true
    if slot_data and slot_data["level_keys"] ~= nil then
        level_keys = truthy(slot_data["level_keys"])
    end
    set_active("opt_secrets", secrets)
    set_active("opt_no_level_keys", not level_keys)
    show_goal()
end

local function on_item(index, item_id, item_name, player_number)
    local key = KEY_CODES[item_name]
        if key then set_active(key, true) end
    if item_name == MUDOKON_ITEM then
        local saved = object("saved")
        if saved then
            saved.AcquiredCount = (saved.AcquiredCount or 0) + 1
        end
        show_goal()
    end
end

local function on_location(location_id, location_name)
    if counted[location_id] then
        return
    end
    local group = LOC[location_id]
    if not group then
        print("unknown location", location_id, location_name)
        return
    end
    local section = object("@" .. group)
    if not section then
        print("no section for", group)
        return
    end
    counted[location_id] = true
    if section.AvailableChestCount > 0 then
        section.AvailableChestCount = section.AvailableChestCount - 1
    end
end

Archipelago:AddClearHandler("oddworld exoddus clear", on_clear)
Archipelago:AddItemHandler("oddworld exoddus item", on_item)
Archipelago:AddLocationHandler("oddworld exoddus location", on_location)