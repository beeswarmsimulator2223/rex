-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.YellowBadge
-- Decompile time: 1.16 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local View = Foundation.View
local Image = Foundation.Image
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 19
    -- upvalues: useTokens (val), React (val), View (val), Image (val), Text (val)
    -- types: a1: table
    local Emphasis = useTokens().LightMode.Content.Emphasis
    return React.createElement(
        View,
        {
            tag = "radius-circle padding-small row gap-xsmall align-y-center align-x-center auto-xy",
            LayoutOrder = a1.LayoutOrder,
            backgroundStyle = {Transparency = 0, Color3 = Color3.fromRGB(239, 215, 140)},
        },
        {
            Icon = if not a1.Icon then
                nil
            else
                React.createElement(
                    Image,
                    {LayoutOrder = 1, tag = "size-300", Image = a1.Icon, imageStyle = Emphasis}
                ),
            Text = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "text-caption-small content-emphasis text-align-x-center auto-xy",
                    Text = a1.Text,
                    textStyle = Emphasis,
                }
            ),
        }
    )
end