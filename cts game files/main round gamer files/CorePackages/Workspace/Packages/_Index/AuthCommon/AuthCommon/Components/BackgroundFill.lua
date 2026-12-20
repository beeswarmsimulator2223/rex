-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.BackgroundFill
-- Decompile time: 1.12 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local Foundation = require(Parent.Foundation)
local Roact = require(Parent.Roact)
local v1 = Roact.PureComponent:extend("BackgroundFill")

function v1.render(a1) -- Line: 8; upvalues: Roact (val), Foundation (val)
    return Roact.createElement(
        Foundation.Image,
        {
            BorderSizePixel = 0,
            Image = a1.props.Image,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            ScaleType = Enum.ScaleType.Crop,
        }
    )
end

return v1