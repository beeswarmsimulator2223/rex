-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ThemeBackground.ThemeBackground.ThemeBackgroundFill
-- Decompile time: 1.45 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local ThemeBackgroundImage = require(Parent_2.ThemeBackgroundImage)

return function(a1) -- Line: 16; upvalues: React (val), ThemeBackgroundImage (val); types: a1: table
    local createElement = React.createElement
    local v1 = {
        BackgroundColor3 = a1.baseColor,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Position = a1.Position,
    }
    local Size = a1.Size or UDim2.fromScale(1, 1)
    v1.Size = Size
    v1.ZIndex = 0
    v1.ref = a1.onPageChanged
    v1[React.Change.AbsolutePosition] = a1.onPageChanged
    v1[React.Change.AbsoluteSize] = a1.onPageChanged

    return createElement(
        "Frame",
        v1,
        {
            Image = React.createElement(
                ThemeBackgroundImage,
                {image = a1.image}
            ),
        }
    )
end