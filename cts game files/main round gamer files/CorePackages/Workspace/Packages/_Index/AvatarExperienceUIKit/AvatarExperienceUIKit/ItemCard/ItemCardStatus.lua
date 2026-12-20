-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ItemCard.ItemCardStatus
-- Decompile time: 0.66 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens

return function(a1) -- Line: 13; upvalues: useTokens (val), React (val), Text (val); types: a1: table
    local v1 = useTokens()
    return React.createElement(
        Text,
        {
            textStyle = v1.Inverse.Content.Emphasis,
            fontStyle = v1.Typography.LabelSmall,
            LayoutOrder = a1.LayoutOrder,
            Text = a1.text,
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = UDim2.fromScale(0, 0),
            AutomaticSize = Enum.AutomaticSize.XY,
            backgroundStyle = v1.Color.System.Contrast,
            padding = v1.Padding.Small,
            cornerRadius = UDim.new(0.5, 0),
        }
    )
end