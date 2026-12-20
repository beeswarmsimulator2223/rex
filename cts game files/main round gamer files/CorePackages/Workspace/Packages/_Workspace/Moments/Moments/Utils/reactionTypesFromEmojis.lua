-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Utils.reactionTypesFromEmojis
-- Decompile time: 4.10 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local FFlagMomentsFeedHeartReactions = require(Moments.Flags.FFlagMomentsFeedHeartReactions)
local ReactionType = MomentsCommon.Enums.ReactionType
local u23 = game:DefineFastFlag("MomentsUpdateReactionTrayOrder", false)
local u24 = {
    [ReactionType.ThumbsUp] = not FFlagMomentsFeedHeartReactions,
    [ReactionType.Heart] = true,
    [ReactionType.LaughJoy] = true,
    [ReactionType.Wow] = true,
    [ReactionType.Cry] = true,
    [ReactionType.Fire] = true,
    [ReactionType.Skull] = true,
}
local v1 = {
    ReactionType.ThumbsUp,
    ReactionType.Heart,
    ReactionType.LaughJoy,
    ReactionType.Wow,
    ReactionType.Cry,
    ReactionType.Fire,
    ReactionType.Skull,
}
local u60 = v1

if FFlagMomentsFeedHeartReactions then
    local v2 = {}

    for i, j in v1 do
        if j ~= ReactionType.ThumbsUp then
            table.insert(v2, j)
        end
    end

    u60 = v2
end

local function normalizeEmojiName(a1) -- Line: 50; types: a1: string
    local v1 = string.gsub(string.lower(a1), "%-", "")

    if v1 == "crying" then
        return "cry"
    end

    return v1
end

return {
    reactionTypesFromEmojis = function(a1)
        -- Line: 60
        -- upvalues: u24 (val), u23 (val), u60 (ref), FFlagMomentsFeedHeartReactions (val), ReactionType (val)
        -- types: a1: table
        local v1, v2
        local v3 = {}
        local v4 = {}
        local v5 = a1
        local v6 = nil
        local v7 = nil

        for i, j in v5, v6, v7 do
            v1 = string.gsub(string.lower(j.name), "%-", "")
            v2 = if v1 ~= "crying" then v1 else "cry"

            if u24[v2] then
                table.insert(v3, v2)

                v4[v2] = true
            end
        end

        if u23 then
            for m, i5 in u60 do
                if v4[i5] then
                    table.insert(
                        {},
                        i5
                    )
                end
            end
        elseif FFlagMomentsFeedHeartReactions
            and v4[ReactionType.Heart]
            and v3[1] ~= ReactionType.Heart then
            v5 = {ReactionType.Heart}

            for k, n in v3 do
                if n ~= ReactionType.Heart then
                    table.insert(v5, n)
                end
            end

            v3 = v5
        end

        if #v3 == 0 then
            return u60
        end

        return v3
    end,
    PICKER_REACTION_ORDER = u60,
}