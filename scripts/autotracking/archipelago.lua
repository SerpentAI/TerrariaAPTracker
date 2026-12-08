ScriptHost:LoadScript("scripts/autotracking/item_mapping.lua")
ScriptHost:LoadScript("scripts/autotracking/location_mapping.lua")


CURRENT_INDEX = -1

-- Goal location name (as sent in slot data) -> goal setting code
GOAL_MAPPING = {
    ["The Twins"] = "goal_mechanical_bosses",
    ["The Destroyer"] = "goal_mechanical_bosses",
    ["Skeletron Prime"] = "goal_mechanical_bosses",
    ["Plantera"] = "goal_plantera",
    ["Golem"] = "goal_golem",
    ["Empress of Light"] = "goal_empress_of_light",
    ["Lunatic Cultist"] = "goal_lunatic_cultist",
    ["Moon Lord"] = "goal_moon_lord",
    ["Infinity +1 Sword"] = "goal_zenith"
}

-- Slot data option name -> achievement setting code
ACHIEVEMENT_MAPPING = {
    ["early_achievements"] = "achievements_early",
    ["normal_achievements"] = "achievements_normal",
    ["grindy_achievements"] = "achievements_grindy",
    ["fishing_achievements"] = "achievements_fishing"
}


function onClear(slotData)
    CURRENT_INDEX = -1

    -- Reset Locations
    for _, layoutLocationPath in pairs(LOCATION_MAPPING) do
        if layoutLocationPath[1] then
            local layoutLocationObject = Tracker:FindObjectForCode(layoutLocationPath[1])

            if layoutLocationObject then
                if layoutLocationPath[1]:sub(1, 1) == "@" then
                    layoutLocationObject.AvailableChestCount = layoutLocationObject.ChestCount
                else
                    layoutLocationObject.Active = false
                end
            end
        end
    end

    -- Reset Items
    for _, layoutItemData in pairs(ITEM_MAPPING) do
        if layoutItemData[1] and layoutItemData[2] then
            local layoutItemObject = Tracker:FindObjectForCode(layoutItemData[1])

            if layoutItemObject then
                if layoutItemData[2] == "toggle" then
                    layoutItemObject.Active = false
                elseif layoutItemData[2] == "progressive" then
                    layoutItemObject.CurrentStage = 0
                    layoutItemObject.Active = false
                elseif layoutItemData[2] == "consumable" then
                    layoutItemObject.AcquiredCount = 0
                elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
                    print(string.format("onClear: Unknown item type %s for code %s", layoutItemData[2], layoutItemData[1]))
                end
            elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
                print(string.format("onClear: Could not find object for code %s", layoutItemData[1]))
            end
        end
    end

    -- Reset Settings
    for _, goalTrackerKey in pairs(GOAL_MAPPING) do
        Tracker:FindObjectForCode(goalTrackerKey).Active = false
    end

    if slotData['goal'] then
        for _, goalValue in pairs(slotData['goal']) do
            local goalTrackerKey = GOAL_MAPPING[goalValue]

            if goalTrackerKey then
                Tracker:FindObjectForCode(goalTrackerKey).Active = true
            elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
                print(string.format("onClear: Unsupported goal %s", goalValue))
            end
        end
    end

    for slotDataKey, achievementTrackerKey in pairs(ACHIEVEMENT_MAPPING) do
        local achievementValue = slotData[slotDataKey]
        Tracker:FindObjectForCode(achievementTrackerKey).Active = achievementValue == 1 or achievementValue == true
    end

    Tracker:FindObjectForCode("deathlink").Active = false

    if slotData['deathlink'] == true then
        Tracker:FindObjectForCode("deathlink").Active = true
    end
end


function onItem(index, itemId, itemName, playerNumber)
    if index <= CURRENT_INDEX then
        return
    end

    CURRENT_INDEX = index

    local itemObject = ITEM_MAPPING[itemId]
    
    if not itemObject or not itemObject[1] then
        return
    end

    local trackerItemObject = Tracker:FindObjectForCode(itemObject[1])

    if trackerItemObject then
        if itemObject[2] == "toggle" then
            trackerItemObject.Active = true
        elseif itemObject[2] == "progressive" then
            if trackerItemObject.Active then
                trackerItemObject.CurrentStage = trackerItemObject.CurrentStage + 1
            else
                trackerItemObject.Active = true
            end
        elseif itemObject[2] == "consumable" then
            trackerItemObject.AcquiredCount = trackerItemObject.AcquiredCount + trackerItemObject.Increment
        elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
            print(string.format("onItem: Unknown item type %s for code %s", itemObject[2], itemObject[1]))
        end
    else
        print(string.format("onItem: Could not find object for code %s", itemObject[1]))
    end
end


function onLocation(locationId, locationName)
    local locationObject = LOCATION_MAPPING[locationId]

    if not locationObject or not locationObject[1] then
        return
    end

    local trackerLocationObject = Tracker:FindObjectForCode(locationObject[1])

    if trackerLocationObject then
        if locationObject[1]:sub(1, 1) == "@" then
            trackerLocationObject.AvailableChestCount = trackerLocationObject.AvailableChestCount - 1
        else
            trackerLocationObject.Active = false
        end
    else
        print(string.format("onLocation: Could not find object for code %s", locationObject[1]))
    end
end


Archipelago:AddClearHandler("Clear", onClear)
Archipelago:AddItemHandler("Item", onItem)
Archipelago:AddLocationHandler("Location", onLocation)