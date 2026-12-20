R2DTOYS_FIXED_PLACEMENTS = {
    { item = "R2DToys.ToysHintNote",    x = 5898,  y = 5394,  z = 0,   container = "bin",              option = "EnableHintNote" },
    { item = "R2DToys.PlushieDuke",     x = 5898,  y = 5394,  z = 0,   container = "bin" },
    { item = "R2DToys.PlushieCine",     x = 5765,  y = 5269,  z = 0,   container = "dresser" },
    { item = "R2DToys.PlushieRox",      x = 6292,  y = 5476,  z = 0,   container = "dresser" },
    { item = "R2DToys.PlushieNifty",    x = 6320,  y = 5459,  z = 0,   container = "dresser" },
    { item = "R2DToys.PlushieAusk",     x = 6322,  y = 5503,  z = 0,   container = "sidetable" },
    { item = "R2DToys.PlushieSocks",    x = 5424,  y = 5924,  z = 0,   container = "displaycasebakery" },
    { item = "R2DToys.PlushieSleet",    x = 5756,  y = 6478,  z = 0,   container = "locker" },
    { item = "R2DToys.PlushieRobby",    x = 6069,  y = 6726,  z = 0,   container = "shelves" },
    { item = "R2DToys.PlushieArch",     x = 4836,  y = 6285,  z = 0,   container = "desk" },
    { item = "R2DToys.PlushieHannah",   x = 7158,  y = 8187,  z = 0,   container = "desk" },
    { item = "R2DToys.PlushieYocow",    x = 7222,  y = 8174,  z = 0,   container = "counter" },
    { item = "R2DToys.PlushieCallie",   x = 7134,  y = 8297,  z = 0,   container = "dresser" },
    { item = "R2DToys.PlushieRenobee",  x = 1916,  y = 6433,  z = 0,   container = "bin" },
    { item = "R2DToys.PlushieSerpy",    x = 4020,  y = 10758, z = 0,   container = "metal_shelves" },
    { item = "R2DToys.PlushieDollip",   x = 3504,  y = 10944, z = 0,   container = "counter" },
    { item = "R2DToys.PlushieEmily",    x = 3583,  y = 11117, z = 0,   container = "dresser" },
    { item = "R2DToys.PlushieDev",      x = 7979,  y = 11230, z = 0,   container = "metal_shelves" },
    { item = "R2DToys.PlushieMar",      x = 8008,  y = 11281, z = 0,   container = "bin" },
    { item = "R2DToys.PlushieStar",     x = 3536,  y = 11201, z = 0,   container = "desk" },
    { item = "R2DToys.PlushieBabble",   x = 8068,  y = 11417, z = 0,   container = "dresser" },
    { item = "R2DToys.PlushieMatto",    x = 8015,  y = 11565, z = 0,   container = "bin" },
    { item = "R2DToys.PlushieBuggle",   x = 10817, y = 9759,  z = 0,   container = "dresser" },
    { item = "R2DToys.PlushieLavos",    x = 10909, y = 9743,  z = 0,   container = "counter" },
    { item = "R2DToys.PlushieNormie",   x = 11690, y = 8774,  z = 0,   container = "dresser" },
    { item = "R2DToys.PlushieSopy",     x = 11727, y = 8824,  z = 0,   container = "dresser" },
    { item = "R2DToys.PlushieEllie",    x = 11776, y = 8810,  z = 0,   container = "dresser" },
    { item = "R2DToys.PlushieHolly",    x = 5685,  y = 12431, z = -17, container = "smallbox" },
    { item = "R2DToys.PlushieBeepers",  x = 278,   y = 9810,  z = 0,   container = "shelves" },
    { item = "R2DToys.PlushieDyvone",   x = 12550, y = 1105,  z = 0,   container = "bin" },
    { item = "R2DToys.PlushieJax",      x = 9944,  y = 12609, z = -4,  container = "locker" },
    { item = "R2DToys.PlushiePadabana", x = 9969,  y = 12633, z = -4,  container = "metal_shelves" },
    { item = "R2DToys.PlushieSophie",   x = 2231,  y = 14266, z = 0,   container = "toolcabinet" },
    { item = "R2DToys.PlushieTelosie",  x = 1974,  y = 14804, z = 0,   container = "sidetable" },
    { item = "R2DToys.PlushieMilkape",  x = 1974,  y = 14815, z = 1,   container = "dresser" },
}

local index = {}
for _, p in ipairs(R2DTOYS_FIXED_PLACEMENTS) do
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
            return container:AddItem(p.item) ~= nil
        end
    end
    return false
end

local function placeOnGround(square, p)
    return square:AddWorldInventoryItem(p.item, 0.5, 0.5, 0) ~= nil
end

local function isEntryEnabled(p)
    if not p.option then return true end
    local opts = SandboxVars and SandboxVars.R2DToys
    return opts ~= nil and opts[p.option] == true
end

local function onLoadGridsquare(square)
    local ys = index[square:getX()]
    local list = ys and ys[square:getY()]
    if not list then return end

    if SandboxVars and SandboxVars.R2DToys and SandboxVars.R2DToys.EnableFixedSpawns == false then return end

    local md = ModData.getOrCreate("R2DToysFixedSpawns")
    md.placed = md.placed or {}

    for _, p in ipairs(list) do
        if p.z == square:getZ() and not md.placed[p.key] and isEntryEnabled(p) then
            if placeInContainer(square, p) or placeOnGround(square, p) then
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
