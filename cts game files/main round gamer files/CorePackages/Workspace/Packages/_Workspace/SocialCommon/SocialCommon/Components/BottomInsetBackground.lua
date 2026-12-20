-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Components.BottomInsetBackground
-- Decompile time: 1.54 ms

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local RoactUtils = require(Parent.RoactUtils)
local useThemeBackground = (require(Parent.ThemeBackground)).useThemeBackground
local useStyle = UIBlox.Core.Style.useStyle
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

return function() -- Line: 17; upvalues: useStyle (val), useThemeBackground (val), useSelector (val), React (val)
    local v1 = useStyle()
    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            ZIndex = 3,
            BackgroundColor3 = v1.Theme.BackgroundDefault.Color,
            BackgroundTransparency = if not (useThemeBackground() ~= nil) then
                v1.Theme.BackgroundDefault.Transparency
            else
                1,
            Position = UDim2.new(0, 0, 1, 0),
            Size = UDim2.new(
                1,
                0,
                0,
                (useSelector(function(a1) -- Line: 20
                    if a1.GlobalGuiInset then
                        return a1.GlobalGuiInset.bottom
                    end

                    return 0
                end))
            ),
        }
    )
end