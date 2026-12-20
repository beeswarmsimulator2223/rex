-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.DescriptionWithChips.DescriptionTextBlock
-- Decompile time: 0.78 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local Text = (require(Parent.Foundation)).Text

return function(a1) -- Line: 13; upvalues: React (val), Text (val); types: a1: table
    return React.createElement(
        Text,
        {
            tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-left content-default",
            Text = a1.text,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end