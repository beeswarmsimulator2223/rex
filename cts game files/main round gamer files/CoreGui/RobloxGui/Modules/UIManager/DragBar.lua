-- Script path: game:GetService("CoreGui").RobloxGui.Modules.UIManager.DragBar
-- Decompile time: 2.34 ms

local Utils = require(script.Parent.Utils)
local u6 = {}
u6.__index = u6

function u6.getCFrame(a1) -- Line: 33
    return a1.part.CFrame
end

function u6.setCFrame(a1, a2) -- Line: 37; types: a2: userdata
    a1.part.CFrame = a2
end

function u6:updateTransparency() -- Line: 41
    if self.dragBarState == "Hovering" then
        self.dragBarImage.ImageTransparency = 0.2
        return
    end

    if self.dragBarState == "Dragging" then
        self.dragBarImage.ImageTransparency = 0
        return
    end

    self.dragBarImage.ImageTransparency = 0.6
end

function u6:updateState() -- Line: 51
    if self.dragging then
        self.dragBarState = "Dragging"
    elseif not self.hovering or self.dragging then
        self.dragBarState = "Idle"
    else
        self.dragBarState = "Hovering"
    end

    self:updateTransparency()
end

function u6.startDrag(a1, a2) -- Line: 62; types: a2: userdata
    a1.dragging = true
    a1.uiGroupOffSet = a2

    a1:updateState()
end

function u6.dragEnd(a1) -- Line: 68
    a1.dragging = false
    a1:updateState()
end

function u6.startHover(a1) -- Line: 73
    a1.hovering = true
    a1:updateState()
end

function u6.hoverEnd(a1) -- Line: 78
    a1.hovering = false
    a1:updateState()
end

function u6.show(a1) -- Line: 83
    a1.part.Parent = a1.partsParent
end

function u6.hide(a1) -- Line: 87
    a1.part.Parent = nil
end

function u6.rescale(a1, a2) -- Line: 91; upvalues: Utils (val); types: a2: number
    a1.part.Size = a1.part.Size * a2

    if a1.uiGroupOffSet then
        a1.uiGroupOffSet = Utils.rescaleCFramePosition(a1.uiGroupOffSet, a2)
    end
end

function u6.new(a1, a2) -- Line: 98; upvalues: u6 (val); types: a1: userdata, a2: userdata
    local v1 = {
        hovering = false,
        dragging = false,
        dragBarState = "Idle",
        part = a1,
        dragBarImage = a2,
        partsParent = a1.Parent,
    }
    setmetatable(v1, u6)

    v1.dragBarImage.ImageTransparency = 0.6

    return v1
end

return u6