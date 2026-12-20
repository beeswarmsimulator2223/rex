-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.RecycledFeed.RecycledFeedRowContext
-- Decompile time: 0.45 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceUIKit")).Parent
local React = require(Parent.React)

require(script.Parent.RecycledFeedTypes)

return React.createContext({
    clearRemovedRows = false,
    rowViews = {},
    itemsByKey = {},
    onRowCommitted = function() -- Line: 19
    end,
})