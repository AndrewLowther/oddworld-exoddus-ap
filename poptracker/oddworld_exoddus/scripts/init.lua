Tracker:AddItems("items/items.json")
Tracker:AddLayouts("layouts/layouts.json")
Tracker:AddLocations("locations/locations.json")
Tracker:AddMaps("maps/maps.json")

if Archipelago then
    ScriptHost:LoadScript("scripts/data.lua")
    ScriptHost:LoadScript("scripts/autotracking.lua")
end