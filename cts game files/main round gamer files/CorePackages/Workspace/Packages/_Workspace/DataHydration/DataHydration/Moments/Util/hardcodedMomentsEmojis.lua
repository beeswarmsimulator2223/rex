-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.hardcodedMomentsEmojis
-- Decompile time: 1.01 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local ReactionType = require(Parent.MomentsTypes).Enums.ReactionType

return {
    {id = ReactionType.ThumbsUp, name = ReactionType.ThumbsUp},
    {id = ReactionType.Heart, name = ReactionType.Heart},
    {id = ReactionType.LaughJoy, name = ReactionType.LaughJoy},
    {id = ReactionType.Wow, name = ReactionType.Wow},
    {id = ReactionType.Cry, name = ReactionType.Cry},
    {id = ReactionType.Fire, name = ReactionType.Fire},
    {id = ReactionType.Skull, name = ReactionType.Skull},
}