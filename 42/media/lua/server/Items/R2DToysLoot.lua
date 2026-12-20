require 'Items/ProceduralDistributions'

local itemNames = {
    "R2DToys.PlushieBabble",
    "R2DToys.PlushieDuke",
    "R2DToys.PlushiePadabana",
    "R2DToys.PlushieEllie",
    "R2DToys.PlushieRox",
    "R2DToys.PlushieSophie",
    "R2DToys.PlushieCallie",
    "R2DToys.PlushieCine",
    "R2DToys.PlushieRenobee",
    "R2DToys.PlushieNormie",
    "R2DToys.PlushieTelosie",
    "R2DToys.PlushieRobby",
    "R2DToys.PlushieMilkape",
    "R2DToys.PlushieHannah",
    "R2DToys.PlushieMatto",
    "R2DToys.PlushieBuggle",
    "R2DToys.PlushieSopy",
    "R2DToys.PlushieBeepers",
    "R2DToys.PlushieSerpy",
    "R2DToys.PlushieSleet",
    "R2DToys.PlushieJax",
    "R2DToys.PlushieMar",
    "R2DToys.PlushieDyvone",
    "R2DToys.PlushieNifty",
    "R2DToys.PlushieYocow",
    "R2DToys.PlushieStar",
    "R2DToys.PlushieDev",
    "R2DToys.PlushieLavos",
    "R2DToys.PlushieHolly",
    "R2DToys.PlushieEmily",
    "R2DToys.PlushieDollip",
    "R2DToys.PlushieAusk",
    "R2DToys.PlushieSocks",
    "R2DToys.PlushieArch",
}

local distributionNames = {
    "BedroomDresserChild",
    "BedroomSidetableChild",
    "CarnivalPrizes",
    "CrateRandomJunk",
    "CrateToys",
    "DaycareCounter",
    "DaycareDesk",
    "DaycareShelves",
    "GiftStoreToys",
    "Gifts",
    "GigamartToys",
    "Hobbies",
    "WardrobeChild",
}

local spawnRateMultipliers = {
    [1] = 1.00,
    [2] = 0.50,
    [3] = 0.25,
    [4] = 2.00,
    [5] = 4.00,
    [6] = 0.00,
}

local spawnRateOption = 1
if SandboxVars and SandboxVars.R2DToys and SandboxVars.R2DToys.SpawnRate then
    spawnRateOption = SandboxVars.R2DToys.SpawnRate
end

local spawnRateMultiplier = spawnRateMultipliers[spawnRateOption] or 1.0
local spawnRate = 0.075

if spawnRateMultiplier > 0 then
    for _, distributionName in pairs(distributionNames) do
        local distribution = ProceduralDistributions.list[distributionName]
        if distribution and distribution.items then
            for _, itemName in pairs(itemNames) do
                table.insert(distribution.items, itemName)
                table.insert(distribution.items, spawnRate * spawnRateMultiplier)
            end
        end
    end
end
