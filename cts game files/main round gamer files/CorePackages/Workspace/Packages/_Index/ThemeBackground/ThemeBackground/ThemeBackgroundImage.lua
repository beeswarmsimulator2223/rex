-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ThemeBackground.ThemeBackground.ThemeBackgroundImage
-- Decompile time: 0.99 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)

return function(a1) -- Line: 12; upvalues: React (val); types: a1: table
    local createElement = React.createElement
    local v1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 0,
        Image = a1.image,
        Position = a1.Position,
        ScaleType = Enum.ScaleType.Crop,
    }
    local Size = a1.Size or UDim2.fromScale(1, 1)
    v1.Size = Size

    return createElement("ImageLabel", v1)
end