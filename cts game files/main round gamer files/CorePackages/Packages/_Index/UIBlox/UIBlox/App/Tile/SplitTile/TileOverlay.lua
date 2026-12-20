-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.SplitTile.TileOverlay
-- Decompile time: 3.35 ms

local Parent = script.Parent.Parent.Parent.Parent
local Core = Parent.Core
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Interactable = require(Core.Control.Interactable)
local useControlState = require(Core.Control.useControlState)
local useStyle = require(Core.Style.useStyle)
local ControlState = require(Core.Control.Enum.ControlState)
local setDefault = require(Parent.Utility.setDefault)
local u34 = UDim.new(0, 8)

return function(a1)
    -- Line: 33
    -- upvalues: setDefault (val), useControlState (val), useStyle (val), ControlState (val), React (val), u34 (val)
    -- upvalues: Interactable (val)
    -- types: a1: table
    local onActivated = a1.onActivated
    local v1 = setDefault(a1.isVisible, true)
    local v2 = setDefault(a1.isActive, true)
    local v3 = a1.reservedBottomHeight or 0
    local v4 = v3 > 0

    if not v1 and not v2 then
        return nil
    end

    local v5, v6 = useControlState()
    local Theme = useStyle().Theme
    local Color = nil
    local Transparency = 1

    if v1 and v2 then
        if v5 == ControlState.Pressed then
            Color = Theme.BackgroundOnPress.Color
            Transparency = Theme.BackgroundOnPress.Transparency
        elseif v5 == ControlState.Hover then
            Color = Theme.BackgroundOnHover.Color
            Transparency = Theme.BackgroundOnHover.Transparency
        end
    end

    local createElement = React.createElement
    local v7 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), ZIndex = a1.zIndex}
    local v8 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = u34}
        ),
    }
    local createElement_3 = React.createElement
    local v9 = {
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Size = UDim2.new(1, 0, 1, if not v4 then 0 else -v3),
    }
    local v10 = {}
    local createElement_4 = React.createElement
    local v11 = {
        Size = UDim2.new(1, 0, 1, if not v4 then 0 else u34.Offset),
        BackgroundColor3 = Color,
        BackgroundTransparency = Transparency,
        AutoButtonColor = false,
        onStateChanged = v6,
    }
    local v12 = if not v2 then nil else onActivated
    v11[React.Event.Activated] = v12
    v11.ZIndex = 3
    v10.Interactable = createElement_4(
        Interactable,
        v11,
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = u34}
            ),
        }
    )
    v8.ClippingFrame = createElement_3("Frame", v9, v10)

    return createElement("Frame", v7, v8)
end