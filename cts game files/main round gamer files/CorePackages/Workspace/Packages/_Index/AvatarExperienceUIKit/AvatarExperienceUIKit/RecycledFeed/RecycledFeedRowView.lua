-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.RecycledFeed.RecycledFeedRowView
-- Decompile time: 0.55 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceUIKit")).Parent
local React = require(Parent.React)

require(script.Parent.useRecycledFeedRowViewModel)

return function(a1) -- Line: 10; upvalues: React (val)
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Name = a1.name,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.layoutOrder,
            ref = a1.frameRef,
        },
        {Row = a1.content}
    )
end