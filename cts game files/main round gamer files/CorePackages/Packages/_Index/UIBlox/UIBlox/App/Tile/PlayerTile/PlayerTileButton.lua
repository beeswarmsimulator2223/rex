-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.PlayerTile.PlayerTileButton
-- Decompile time: 2.47 ms

local App = script:FindFirstAncestor("App")
local Parent_2 = App.Parent
local Core = Parent_2.Core
local Parent = Parent_2.Parent
local t = require(Parent.t)
local Roact = require(Parent.Roact)
local Button = require(App.Button.Button)
local ButtonType = require(App.Button.Enum.ButtonType)
local ControlState = require(Core.Control.Enum.ControlState)
local v1 = Roact.PureComponent:extend("PlayerTileButton")
v1.validateProps = t.strictInterface({
    buttonHeight = t.optional(t.number),
    buttonWidth = t.optional(t.number),
    outerButtonPadding = t.optional(t.number),
    icon = t.union(t.string, t.table),
    onActivated = t.optional(t.callback),
    isSecondary = t.optional(t.boolean),
    isDisabled = t.optional(t.boolean),
    tileSize = t.optional(t.UDim2),
    mouseEnter = t.optional(t.callback),
    mouseLeave = t.optional(t.callback),
    isRoactGamepadEnabled = t.optional(t.boolean),
})
v1.defaultProps = {
    isSecondary = false,
    isDisabled = false,
    buttonHeight = 36,
    outerButtonPadding = 10,
    isRoactGamepadEnabled = true,
    tileSize = UDim2.new(0, 150, 0, 150),
}

function v1.render(a1) -- Line: 42; upvalues: ButtonType (val), Roact (val), Button (val), ControlState (val)
    return Roact.createElement(
        Button,
        {
            buttonType = a1.props.isSecondary and ButtonType.Secondary or ButtonType.PrimarySystem,
            automaticSize = Enum.AutomaticSize.XY,
            position = UDim2.new(1, 0, 1, 0),
            size = UDim2.new(0, a1.props.tileSize.X.Offset / 2 - a1.props.outerButtonPadding * 1.5, 0, a1.props.buttonHeight),
            anchorPoint = Vector2.new(1, 1),
            onActivated = a1.props.onActivated
                or function() -- Line: 62
                end,
            isDisabled = a1.props.isDisabled,
            icon = a1.props.icon,
            isRoactGamepadEnabled = a1.props.isRoactGamepadEnabled,
            onStateChanged = function(a1_2, a2) -- Line: 66; upvalues: ControlState (upval), a1 (val)
                if a1_2 == ControlState.Hover then
                    a1.props.mouseEnter()
                    return
                end

                if a2 == ControlState.Hover then
                    a1.props.mouseLeave()
                end
            end,
        }
    )
end

return v1