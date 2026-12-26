require 'Items/ProceduralDistributions'
require 'R2DToysConstants'

local spawnRateMultipliers = {
    [1] = 1.00,
    [2] = 0.50,
    [3] = 0.25,
    [4] = 2.00,
    [5] = 4.00,
    [6] = 0.00,
}

local applied = false

local function addDistributionItems(weight, multiplier, distributionNames)
    for _, name in ipairs(distributionNames) do
        local dist = ProceduralDistributions.list[name]
        if dist and dist.items then
            for _, itemName in ipairs(R2DTOYS_PLUSHIE_ITEM_NAMES) do
                table.insert(dist.items, itemName)
                table.insert(dist.items, weight * multiplier)
            end
        else
            print("[R2DToys] distribution not found: " .. name)
        end
    end
end

local function applyDistributions()
    if applied then return end
    applied = true

    local option = SandboxVars and SandboxVars.R2DToys and SandboxVars.R2DToys.SpawnRate or 1
    local multiplier = spawnRateMultipliers[option] or 1.0
    if multiplier <= 0 then return end

    addDistributionItems(0.1, multiplier, {
        "CarnivalPrizes",
        "CrateToys",
        "GiftStoreToys",
        "Gifts",
        "GigamartToys",
    })
    addDistributionItems(0.05, multiplier, {
        "DaycareCounter",
        "DaycareDesk",
        "DaycareShelves",
        "Hobbies",
    })
    addDistributionItems(0.01, multiplier, {
        "BedroomDresserChild",
        "BedroomSidetableChild",
        "CrateRandomJunk",
        "UniversityDesk_Therapy",
        "WardrobeChild",
    })
end

Events.OnPreDistributionMerge.Add(applyDistributions)
