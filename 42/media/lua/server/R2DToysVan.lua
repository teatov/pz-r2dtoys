require 'R2DToysConstants'

-- intersection of KY-60 and Coalfield Road
local VAN_X, VAN_Y = 3755, 8397

local function fillPart(veh, partId, items)
    local part = veh:getPartById(partId)
    local container = part and part:getItemContainer()
    if not container then
        print("[R2DToys] van missing container: " .. partId)
        return
    end
    container:clear()
    for _, fullType in ipairs(items) do
        container:AddItem(fullType)
    end
end

local function spawnVan(square)
    if square:getX() ~= VAN_X or square:getY() ~= VAN_Y or square:getZ() ~= 0 then return end
    if not (SandboxVars and SandboxVars.R2DToys and SandboxVars.R2DToys.EnableToysVan) then return end

    local modData = ModData.getOrCreate("R2DToysVanWreck")
    if modData.spawned then return end
    modData.spawned = true

    local vehicle = addVehicleDebug("R2DToys.StepVan_Toys", IsoDirections.N, 1, square)
    if not vehicle then
        modData.spawned = nil
        return
    end

    for _, id in ipairs({ "DoorFrontLeft", "DoorFrontRight", "DoorRear" }) do
        local part = vehicle:getPartById(id)
        local door = part and part:getDoor()
        if door then door:setLocked(false) end
    end

    fillPart(vehicle, "TruckBed", R2DTOYS_PLUSHIE_ITEM_NAMES)

    local robbydudes = {}
    for _ = 1, 25 do
        table.insert(robbydudes, "R2DToys.PlushieRobby")
    end
    fillPart(vehicle, "GloveBox", robbydudes)
end

Events.LoadGridsquare.Add(spawnVan)
