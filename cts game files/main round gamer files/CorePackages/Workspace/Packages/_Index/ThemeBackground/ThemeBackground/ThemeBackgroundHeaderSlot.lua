-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ThemeBackground.ThemeBackground.ThemeBackgroundHeaderSlot
-- Decompile time: 0.93 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local ThemeBackgroundSlice = require(Parent_2.ThemeBackgroundSlice)
local useThemeBackground = require(Parent_2.useThemeBackground)

return function() -- Line: 11; upvalues: useThemeBackground (val), React (val), ThemeBackgroundSlice (val)
    local v1 = useThemeBackground()

    if not v1 then
        return nil
    end

    return React.createElement(
        ThemeBackgroundSlice,
        {image = v1.image, baseColor = v1.baseColor}
    )
end