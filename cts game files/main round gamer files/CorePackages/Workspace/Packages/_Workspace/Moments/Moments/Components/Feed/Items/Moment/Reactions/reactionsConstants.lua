-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Reactions.reactionsConstants
-- Decompile time: 0.52 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
return {
    EXPLOSION_LAYER_ZINDEX = 4,
    MAX_CONCURRENT_EXPLOSIONS = 3,
    REACTED_REACTION_SIZE = require(Parent.MomentsCommon).Enums.ReactionSize.Medium,
}