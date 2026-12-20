R2DTOYS_PLACEMENTS = {
}

local index = {}
for _, p in ipairs(R2DTOYS_PLACEMENTS) do
    p.z = p.z or 0
    p.key = p.item .. "@" .. p.x .. "," .. p.y .. "," .. p.z
    index[p.x] = index[p.x] or {}
    index[p.x][p.y] = index[p.x][p.y] or {}
    table.insert(index[p.x][p.y], p)
end

local function placeInContainer(square, p)
    local wanted = (p.container ~= true) and p.container or nil
    local objects = square:getObjects()
    for i = 0, objects:size() - 1 do
        local container = objects:get(i):getContainer()
        if container and (not wanted or container:getType() == wanted) then
            container:AddItem(p.item)
            return true
        end
    end
    return false
end

local function onLoadGridsquare(square)
    local ys = index[square:getX()]
    local list = ys and ys[square:getY()]
    if not list then return end
    if not (SandboxVars and SandboxVars.R2DToys and SandboxVars.R2DToys.EnableFixedItems) then return end

    local md = ModData.getOrCreate("R2DToysFixedSpawns")
    md.placed = md.placed or {}

    for _, p in ipairs(list) do
        if p.z == square:getZ() and not md.placed[p.key] then
            if placeInContainer(square, p) then
                md.placed[p.key] = true
            else
                print("[R2DToys] could not place " .. p.item .. " at " .. p.key)
            end
        end
    end
end

if not isClient() then
    Events.LoadGridsquare.Add(onLoadGridsquare)
end
