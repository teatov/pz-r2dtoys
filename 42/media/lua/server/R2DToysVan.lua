require 'R2DToysConstants'

-- intersection of KY-60 and Coalfield Road
local VAN_X, VAN_Y = 3755, 8397

local DOOR_IDS = { "DoorFrontLeft", "DoorFrontRight", "DoorRear", "TrunkDoor" }
local KEEP_INTACT = { TruckBed = true, GloveBox = true, STP85Trunk1 = true }

local function fillPart(vehicle, partId, items)
    local part = vehicle:getPartById(partId)
    local container = part and part:getItemContainer()
    if not container then
        print("[R2DToys] van missing container: " .. partId)
        return
    end
    container:clear()
    for _, fullType in ipairs(items) do
        container:AddItem(fullType)
    end
    vehicle:transmitPartItem(part)
end


local function spawnVan(square)
    if square:getX() ~= VAN_X or square:getY() ~= VAN_Y or square:getZ() ~= 0 then return end
    if not (SandboxVars and SandboxVars.R2DToys and SandboxVars.R2DToys.EnableToysVan) then return end

    local modData = ModData.getOrCreate("R2DToysVanWreck")
    if modData.spawned then return end
    modData.spawned = true

    local useKI5 = getActivatedMods():contains('85chevyStepVan')

    local vehicleScriptName = "R2DToys.StepVan_Toys"
    if useKI5 then
        vehicleScriptName = "R2DToys.85chevyStepVanToys"
    end

    local vehicle = addVehicleDebug(vehicleScriptName, IsoDirections.N, 1, square)
    if not vehicle then
        modData.spawned = nil
        return
    end

    for _, id in ipairs(DOOR_IDS) do
        local part = vehicle:getPartById(id)
        local door = part and part:getDoor()
        if door then
            door:setLocked(false)
            vehicle:transmitPartDoor(part)
        end
    end
    vehicle:setTrunkLocked(false)

    for i = 0, vehicle:getPartCount() - 1 do
        local part = vehicle:getPartByIndex(i)
        if part and not KEEP_INTACT[part:getId()] then
            part:setCondition(0)
            vehicle:transmitPartCondition(part)
        end
    end
    vehicle:updatePartStats()
    vehicle:updateDamageOverlayLater()

    local trunkPartId = "TruckBed"
    if useKI5 then
        trunkPartId = "STP85Trunk1"
    end

    fillPart(vehicle, trunkPartId, R2DTOYS_PLUSHIE_ITEM_NAMES)

    local robbydudes = {}
    for _ = 1, 17 do
        table.insert(robbydudes, "R2DToys.PlushieRobby")
    end
    fillPart(vehicle, "GloveBox", robbydudes)
end

if not isClient() then
    Events.LoadGridsquare.Add(spawnVan)
end
