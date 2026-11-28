local function onKeyPressed(key)
    if key == Keyboard.KEY_N then
        local player = getPlayer()
        if player then
            local inv = player:getInventory()
            inv:AddItem("Test.TestBlorbo")
            player:Say("get! :)")
        end
    end
end

Events.OnKeyStartPressed.Add(onKeyPressed)
