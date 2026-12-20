-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrSpatialUi.VrSpatialUi.DragBar
-- Decompile time: 2.72 ms

local VrSpatialUi = script:FindFirstAncestor("VrSpatialUi")
local Utils = require(VrSpatialUi.Utils)
local u9 = {}
u9.__index = u9

function u9.getCFrame(a1) -- Line: 34
    return a1.part.CFrame
end

function u9.setCFrame(a1, a2) -- Line: 38; types: a2: userdata
    a1.part.CFrame = a2
end

function u9:updateTransparency() -- Line: 42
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

function u9:updateState() -- Line: 52
    if self.dragging then
        self.dragBarState = "Dragging"
    elseif not self.hovering or self.dragging then
        self.dragBarState = "Idle"
    else
        self.dragBarState = "Hovering"
    end

    self:updateTransparency()
end

function u9.startDrag(a1, a2) -- Line: 63; types: a2: userdata
    a1.everDragged = true
    a1.dragging = true
    a1.uiGroupOffSet = a2

    a1:updateState()
end

function u9.isEverDragged(a1) -- Line: 70
    return a1.everDragged
end

function u9.dragEnd(a1) -- Line: 74
    a1.dragging = false
    a1:updateState()
end

function u9.startHover(a1) -- Line: 79
    a1.hovering = true
    a1:updateState()
end

function u9.hoverEnd(a1) -- Line: 84
    a1.hovering = false
    a1:updateState()
end

function u9.show(a1) -- Line: 89
    a1.part.Parent = a1.partsParent
end

function u9.hide(a1) -- Line: 93
    a1.part.Parent = nil
end

function u9.rescale(a1, a2) -- Line: 97; upvalues: Utils (val); types: a2: number
    a1.part.Size = a1.part.Size * a2

    if a1.uiGroupOffSet then
        a1.uiGroupOffSet = Utils.rescaleCFramePosition(a1.uiGroupOffSet, a2)
    end
end

function u9.new(a1, a2) -- Line: 104; upvalues: u9 (val); types: a1: userdata, a2: userdata
    local v1 = {
        hovering = false,
        dragging = false,
        everDragged = false,
        dragBarState = "Idle",
        part = a1,
        dragBarImage = a2,
        partsParent = a1.Parent,
    }
    setmetatable(v1, u9)

    v1.dragBarImage.ImageTransparency = 0.6

    return v1
end

return u9