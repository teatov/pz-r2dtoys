local function addAllItems()
    local player = getPlayer()
    if not player then return end

    local inv = player:getInventory()
    -- inv:AddItem("R2DToys.TestBlorbo")
    -- inv:AddItem("R2DToys.PlushieBase")
    -- inv:AddItem("R2DToys.PlushieBabble")
    -- inv:AddItem("R2DToys.PlushieDuke")
    -- inv:AddItem("R2DToys.PlushiePadabana")
    -- inv:AddItem("R2DToys.PlushieEllie")
    -- inv:AddItem("R2DToys.PlushieRox")
    -- inv:AddItem("R2DToys.PlushieSophie")
    -- inv:AddItem("R2DToys.PlushieCallie")
    -- inv:AddItem("R2DToys.PlushieCine")
    -- inv:AddItem("R2DToys.PlushieRenobee")
    -- inv:AddItem("R2DToys.PlushieNormie")
    -- inv:AddItem("R2DToys.PlushieTelosie")
    -- inv:AddItem("R2DToys.PlushieRobby")
    -- inv:AddItem("R2DToys.PlushieMilkape")
    -- inv:AddItem("R2DToys.PlushieHannah")
    -- inv:AddItem("R2DToys.PlushieMatto")
    -- inv:AddItem("R2DToys.PlushieBuggle")
    -- inv:AddItem("R2DToys.PlushieSopy")
    -- inv:AddItem("R2DToys.PlushieBeepers")
    -- inv:AddItem("R2DToys.PlushieSerpy")
    -- inv:AddItem("R2DToys.PlushieSleet")
    -- inv:AddItem("R2DToys.PlushieJax")
    -- inv:AddItem("R2DToys.PlushieMar")
    -- inv:AddItem("R2DToys.PlushieDyvone")
    -- inv:AddItem("R2DToys.PlushieNifty")
    -- inv:AddItem("R2DToys.PlushieYocow")
    -- inv:AddItem("R2DToys.PlushieStar")
    -- inv:AddItem("R2DToys.PlushieDev")
    -- inv:AddItem("R2DToys.PlushieLavos")
    -- inv:AddItem("R2DToys.PlushieHolly")
    -- inv:AddItem("R2DToys.PlushieEmily")
    -- inv:AddItem("R2DToys.PlushieDollip")
    -- inv:AddItem("R2DToys.PlushieAusk")
    -- inv:AddItem("R2DToys.PlushieSocks")
    inv:AddItem("R2DToys.PlushieArch")

    player:Say("toys get! :)")
end

local function onKeyPressed(key)
    if not isDebugEnabled() then return end

    if key == Keyboard.KEY_SEMICOLON then
        addAllItems()
    end
end

Events.OnKeyStartPressed.Add(onKeyPressed)
