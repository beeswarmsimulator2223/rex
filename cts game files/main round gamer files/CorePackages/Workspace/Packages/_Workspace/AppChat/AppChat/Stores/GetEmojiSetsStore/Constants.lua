-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetEmojiSetsStore.Constants
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local ReactionType = require(Parent.Reactions).Enums.ReactionType

return {
    PICKER_REACTION_ORDER = {
        ReactionType.ThumbsUp,
        ReactionType.Heart,
        ReactionType.LaughJoy,
        ReactionType.Wow,
        ReactionType.Cry,
        ReactionType.Fire,
        ReactionType.Skull,
    },
}