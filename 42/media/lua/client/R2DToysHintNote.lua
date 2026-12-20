local NOTES = {
    ["R2DToys.ToysHintNote"] = "IGUI_R2DToys_ToysHintNote",
}

local MIN_H, MAX_H = 120, 600
local WIDTH = 450

local function readNote(item, playerNum)
    local text = getText(NOTES[item:getFullType()], {})
    local core = getCore()

    local modal = ISModalRichText:new(0, 0, WIDTH, MAX_H, text, false, nil, nil, playerNum)
    modal:initialise()
    modal:addToUIManager()

    local panel = modal.chatText
    if panel then
        local extra = modal:getHeight() - panel:getHeight()

        panel:paginate()
        local contentH = panel:getScrollHeight()

        local h = math.min(MAX_H, math.max(MIN_H, contentH + extra))
        modal:setHeight(h)
        panel:setHeight(h - extra)
        modal:setX((core:getScreenWidth() - WIDTH) / 2)
        modal:setY((core:getScreenHeight() - h) / 2)
    end
end

Events.OnFillInventoryObjectContextMenu.Add(function(playerNum, context, items)
    for _, entry in ipairs(items) do
        local item = instanceof(entry, "InventoryItem") and entry or (entry.items and entry.items[1])
        if item and NOTES[item:getFullType()] then
            context:addOption(getText("ContextMenu_R2DToys_ReadNote", {}), item, readNote, playerNum)
            break
        end
    end
end)
