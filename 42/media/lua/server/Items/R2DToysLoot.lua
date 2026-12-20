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

local function addDistributionItems(spawnRate, spawnRateMultiplier, distributionNames)
    for _, distributionName in pairs(distributionNames) do
        local distribution = ProceduralDistributions.list[distributionName]
        if distribution and distribution.items then
            for _, itemName in pairs(R2DTOYS_PLUSHIE_ITEM_NAMES) do
                table.insert(distribution.items, itemName)
                table.insert(distribution.items, spawnRate * spawnRateMultiplier)
            end
        end
    end
end

local spawnRateOption = 1
if SandboxVars and SandboxVars.R2DToys and SandboxVars.R2DToys.SpawnRate then
    spawnRateOption = SandboxVars.R2DToys.SpawnRate
end

local spawnRateMultiplier = spawnRateMultipliers[spawnRateOption] or 1.0

if spawnRateMultiplier > 0 then
    addDistributionItems(0.2, spawnRateMultiplier, {
        "CarnivalPrizes",
        "CrateToys",
        "GiftStoreToys",
        "Gifts",
        "GigamartToys",
    })
    addDistributionItems(0.1, spawnRateMultiplier, {
        "DaycareCounter",
        "DaycareDesk",
        "DaycareShelves",
        "Hobbies",
    })
    addDistributionItems(0.05, spawnRateMultiplier, {
        "BedroomDresserChild",
        "BedroomSidetableChild",
        "CrateRandomJunk",
        "UniversityDesk_Therapy",
        "WardrobeChild",
    })
end
