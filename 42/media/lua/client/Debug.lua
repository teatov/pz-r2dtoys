local function addAllItems()
    local player = getPlayer()
    if not player then return end

    local inv = player:getInventory()
    inv:AddItem("RRToys.TestBlorbo")
    inv:AddItem("RRToys.PlushieBase")
    inv:AddItem("RRToys.PlushieBabble")
    inv:AddItem("RRToys.PlushieDuke")
    inv:AddItem("RRToys.PlushiePadabana")

    player:Say("toys get! :)")
end

local function onKeyPressed(key)
    if not isDebugEnabled() then return end

    if key == Keyboard.KEY_SEMICOLON then
        addAllItems()
    end
end

Events.OnKeyStartPressed.Add(onKeyPressed)
