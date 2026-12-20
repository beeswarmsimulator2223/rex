-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Reactions.reactionTruthTable
-- Decompile time: 3.51 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local FFlagMomentsFeedHeartReactions = require(Moments.Flags.FFlagMomentsFeedHeartReactions)
local ReactionType = MomentsCommon.Enums.ReactionType
local Heart = if not FFlagMomentsFeedHeartReactions then
    ReactionType.ThumbsUp
else
    ReactionType.Heart

return {
    DEFAULT_REACTION = Heart,
    decide = function(a1, a2, a3) -- Line: 45; upvalues: Heart (val); types: a2: string
        local v1 = a1 ~= nil

        if a2 == "tapButton" then
            if v1 then
                return {action = "clear"}
            end

            return {action = "commit", reaction = Heart, effectReaction = Heart}
        end

        if a2 == "doubleTap" then
            if v1 then
                return {action = "none", effectReaction = a1}
            end

            return {action = "commit", reaction = Heart, effectReaction = Heart}
        end

        local v2 = a3 or Heart

        if v1 and v2 == a1 then
            return {action = "clear"}
        end

        return {action = "commit", reaction = v2, effectReaction = v2}
    end,
    foldDisplayReactionCounts = function(a1) -- Line: 78; upvalues: ReactionType (val); types: a1: table
        local reaction
        local v1 = 0
        local v2 = {}
        local v3 = nil
        local v4 = nil

        for i, j in a1, v3, v4 do
            reaction = j.reaction

            if (if reaction ~= ReactionType.ThumbsUp then reaction else ReactionType.Heart)
                ~= ReactionType.Heart then
                table.insert(v2, j)
            else
                v1 = v1 + j.count
            end
        end

        if v1 > 0 then
            table.insert(
                v2,
                {reaction = ReactionType.Heart, count = v1}
            )
        end

        table.sort(
            v2,
            function(a1, a2) -- Line: 94
                if a1.count ~= a2.count then
                    return a2.count < a1.count
                end

                return a1.reaction < a2.reaction
            end
        )

        return v2
    end,
    normalizeDisplayReaction = function(a1) -- Line: 71; upvalues: ReactionType (val)
        if a1 == ReactionType.ThumbsUp then
            return ReactionType.Heart
        end

        return a1
    end,
}