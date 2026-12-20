-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.AltTextCard.AltTextCard
-- Decompile time: 0.88 ms

local Parent = script:FindFirstAncestor("SocialCards").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useTokens = Foundation.Hooks.useTokens

return function(a1) -- Line: 13; upvalues: useTokens (val), React (val), Foundation (val); types: a1: table
    local v1 = useTokens()
    return React.createElement(
        Foundation.Text,
        {
            TextWrapped = true,
            AutomaticSize = Enum.AutomaticSize.XY,
            fontStyle = {
                Font = v1.Typography.BodyMedium.Font,
                FontSize = v1.Typography.BodyMedium.FontSize,
            },
            padding = {
                bottom = UDim.new(0, v1.Padding.Medium),
                left = UDim.new(0, v1.Padding.Medium),
                right = UDim.new(0, v1.Padding.Medium),
                top = UDim.new(0, v1.Padding.Medium),
            },
            Text = a1.altText,
            textStyle = {
                Color3 = v1.Color.Content.Muted.Color3,
                Transparency = v1.Color.Content.Muted.Transparency,
            },
        }
    )
end