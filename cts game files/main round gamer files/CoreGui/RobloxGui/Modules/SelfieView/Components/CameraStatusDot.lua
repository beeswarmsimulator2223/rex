-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfieView.Components.CameraStatusDot
-- Decompile time: 1.57 ms

local Packages = game:GetService("CorePackages").Packages
local React = require(Packages.React)
local useStyle = require(Packages.UIBlox).Core.Style.useStyle
local u18 = UDim2.fromOffset(4, 4)
local u22 = Vector2.new(0.5, 0.5)
local u26 = UDim2.fromScale(0.8, 0.8)

return function(a1)
    -- Line: 18
    -- upvalues: useStyle (val), React (val), u22 (val), u18 (val), u26 (val)
    -- types: a1: table
    local v1 = useStyle()
    local createElement = React.createElement
    local v2 = {}
    local AnchorPoint = a1.AnchorPoint or u22
    v2.AnchorPoint = AnchorPoint
    v2.Size = if not a1.Size then u18 else a1.Size
    v2.BackgroundColor3 = v1.Theme.OnlineStatus.Color
    local Position = a1.Position or u26
    v2.Position = Position
    v2.ZIndex = a1.ZIndex

    return createElement(
        "Frame",
        v2,
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            ),
        }
    )
end