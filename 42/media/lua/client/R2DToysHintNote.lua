local NOTES = {
    ["R2DToys.ToysHintNote"] = "IGUI_R2DToys_ToysHintNote",
}

local WIDTH = 450
local PADDING = 10
local BOTTOM_PAD = 16

local openWindow = nil

---@class R2DToysNoteWindow : ISCollapsableWindow
---@field notePanel ISRichTextPanel
---@field lastLayoutW number?
---@field lastLayoutH number?


---@param window R2DToysNoteWindow
local function layoutPanel(window)
    local panel = window.notePanel
    local th = window:titleBarHeight()
    local w = window:getWidth() - PADDING * 2
    local h = window:getHeight() - th - PADDING - BOTTOM_PAD
    if w < 1 or h < 1 then return end
    if w == window.lastLayoutW and h == window.lastLayoutH then return end
    window.lastLayoutW, window.lastLayoutH = w, h

    panel:setX(PADDING)
    panel:setY(th + PADDING)
    panel:setWidth(w)
    panel:setHeight(h)
    panel:paginate()
end

local function readNote(item, _)
    if openWindow then
        openWindow:close()
        openWindow = nil
    end

    local text = getText(NOTES[item:getFullType()], {})
    local core = getCore()

    local window = ISCollapsableWindow:new(0, 0, WIDTH, 300) --[[@as R2DToysNoteWindow]]
    window:initialise()
    window.title = item:getDisplayName()
    window.resizable = true
    window:addToUIManager()

    local panel = ISRichTextPanel:new(0, 0, 10, 10)
    panel:initialise()
    panel.autosetheight = false
    panel.clip = true
    panel:setText(text)
    window:addChild(panel)
    panel:addScrollBars()
    window.notePanel = panel

    function window:prerender()
        ISCollapsableWindow.prerender(self)
        layoutPanel(self)
    end

    layoutPanel(window)
    local th = window:titleBarHeight()
    local maxInitialH = core:getScreenHeight() - 100
    window:setHeight(math.min(maxInitialH, panel:getScrollHeight() + th + PADDING + BOTTOM_PAD))
    window:setX((core:getScreenWidth() - WIDTH) / 2)
    window:setY((core:getScreenHeight() - window:getHeight()) / 2)

    openWindow = window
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
