-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions.Constants
-- Decompile time: 1.19 ms

local ReactionSize = require(script.Parent.Enums.ReactionSize)
local ReactionType = require(script.Parent.Enums.ReactionType)
local v1 = {
    [ReactionType.ThumbsUp] = "reactions/thumbsUp",
    [ReactionType.Heart] = "reactions/heart",
    [ReactionType.LaughJoy] = "reactions/laughJoy",
    [ReactionType.Wow] = "reactions/wow",
    [ReactionType.Cry] = "reactions/crying",
    [ReactionType.Fire] = "reactions/fire",
    [ReactionType.Skull] = "reactions/skull",
}
local v2 = {
    [ReactionType.ThumbsUp] = "rbxassetid://102151092753275",
    [ReactionType.Heart] = "rbxassetid://105415768176243",
    [ReactionType.LaughJoy] = "rbxassetid://121361760010558",
    [ReactionType.Wow] = "rbxassetid://76233345530268",
    [ReactionType.Cry] = "rbxassetid://97649651487628",
    [ReactionType.Fire] = "rbxassetid://120385289308805",
    [ReactionType.Skull] = "rbxassetid://122831007756738",
}
local v3 = table.find(
    {6010436773, 6010515967},
    game.GameId
) ~= nil

return {
    ReactionSize = ReactionSize,
    PossibleReactions = {
        ReactionType.ThumbsUp,
        ReactionType.Heart,
        ReactionType.Fire,
        ReactionType.LaughJoy,
        ReactionType.Wow,
        ReactionType.Cry,
        ReactionType.Skull,
    },
    ReactionIconMappings = if not v3 then v1 else v2,
    EaseInOut = {0.19, 1, 0.22, 1},
    EaseInCubic = {0.3, 0, 0.7, 0},
}