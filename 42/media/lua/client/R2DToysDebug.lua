local function findContainers(key)
    if key ~= Keyboard.KEY_SEMICOLON then return end

    local page = getPlayerLoot(0)
    local container = page and page.inventoryPane and page.inventoryPane.inventory
    if not container then
        print("[R2DToys] no container selected")
        return
    end

    local square = container:getSourceGrid()
    if not square then
        local parent = container:getParent()
        if parent and instanceof(parent, "IsoObject") then
            square = parent:getSquare()
        end
    end
    if not square then
        print("[R2DToys] selected container has no world square")
        return
    end

    print(string.format('{ item = "", x = %d, y = %d, z = %d, container = "%s" },',
        square:getX(), square:getY(), square:getZ(), container:getType()))
end

-- Events.OnKeyPressed.Add(findContainers)
