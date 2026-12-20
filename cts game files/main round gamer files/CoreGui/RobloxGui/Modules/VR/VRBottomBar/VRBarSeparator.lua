-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VR.VRBottomBar.VRBarSeparator
-- Decompile time: 2.40 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local t = InGameMenuDependencies.t
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local Cryo = InGameMenuDependencies.Cryo
local withSelectionCursorProvider = UIBlox.App.SelectionImage.withSelectionCursorProvider
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton

game:GetService("StarterGui")
game:GetService("CoreGui"):WaitForChild("RobloxGui")
game:GetService("StarterPlayer")

t.strictInterface({
    AnchorPoint = t.optional(t.Vector2),
    Position = t.optional(t.UDim2),
    layoutOrder = t.optional(t.integer),
    onActivated = t.callback,
    onSelectionGained = t.optional(t.callback),
    onSelectionLost = t.optional(t.callback),
    forwardRef = t.optional(t.table),
})

local function renderWithSelectionCursor(a1, a2)
    -- Line: 44
    -- upvalues: Roact (val), ImageSetButton (val), CursorKind (val)
    local createElement = Roact.createElement
    local v1 = {
        Visible = true,
        AnchorPoint = a1.AnchorPoint,
        BackgroundTransparency = 1,
        Image = "rbxasset://textures/ui/MenuBar/divider.png",
        Position = UDim2.new(0, 1, 0, 1),
        Size = UDim2.new(0, 28, 0, 36),
        LayoutOrder = a1.layoutOrder,
        SelectionImageObject = a2(CursorKind.RoundedRect),
    }

    v1[Roact.Event.Activated] = function() -- Line: 55
    end

    v1[Roact.Event.SelectionGained] = a1.onSelectionGained
    v1[Roact.Event.SelectionLost] = a1.onSelectionLost
    v1[Roact.Ref] = a1.forwardRef

    return createElement(ImageSetButton, v1)
end

local function VRBarSeparator(a1)
    -- Line: 64
    -- upvalues: withSelectionCursorProvider (val), renderWithSelectionCursor (val)
    return withSelectionCursorProvider(function(a1_2)
        -- Line: 65
        -- upvalues: renderWithSelectionCursor (upval), a1 (val)
        return renderWithSelectionCursor(a1, a1_2)
    end)
end

return Roact.forwardRef(function(a1, a2) -- Line: 70; upvalues: Roact (val), VRBarSeparator (val), Cryo (val)
    return Roact.createElement(
        VRBarSeparator,
        Cryo.Dictionary.join(
            a1,
            {forwardRef = a2}
        )
    )
end)