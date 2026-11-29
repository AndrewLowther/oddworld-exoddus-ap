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
            local section = object("@" .. group .. "/Mudokons")
            if section then
                section.AvailableChestCount = section.ChestCount
            end
        end
    end
end

local function on_clear(slot_data)
    counted, found, total = {}, 0, 0
    required = 0
    reset_sections()
    local saved = object("saved")
    if saved then
        saved.AcquiredCount = 0
    end
    slot_data = type(slot_data) == "table" and slot_data or {}
    required = tonumber(slot_data.mudokons_required) or 0
    show_goal()
end

local function on_item(index, item_id, item_name, player_number)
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
    local section = object("@" .. group .. "/Mudokons")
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