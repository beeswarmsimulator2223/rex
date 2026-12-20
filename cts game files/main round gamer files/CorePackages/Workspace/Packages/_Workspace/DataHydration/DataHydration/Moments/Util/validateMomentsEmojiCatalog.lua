-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.validateMomentsEmojiCatalog
-- Decompile time: 2.15 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local MomentsTypes = require(Parent.MomentsTypes)
local decodeEmojiSets = require(script.Parent.decodeEmojiSets)
local resolveEmoteId = require(script.Parent.resolveEmoteId)
local ReactionType = MomentsTypes.Enums.ReactionType
local u21 = {
    ReactionType.ThumbsUp,
    ReactionType.Heart,
    ReactionType.LaughJoy,
    ReactionType.Wow,
    ReactionType.Cry,
    ReactionType.Fire,
    ReactionType.Skull,
}

local function isValidMomentsEmojiCatalog(a1)
    -- Line: 32
    -- upvalues: u21 (val), resolveEmoteId (val)
    -- types: a1: table
    local v1, v2

    if #a1 == 0 then
        return false
    end

    local v3 = #u21

    for i = 1, v3 do
        v1 = u21[i]
        v2 = resolveEmoteId.resolveEmoteIdForReaction(a1, v1)

        if v2 ~= v1 and string.find(v2, "-", 1, true) ~= nil then
            continue
        end

        return false
    end

    return true
end

return {
    isValidMomentsEmojiCatalog = isValidMomentsEmojiCatalog,
    isValidGetEmojiSetsResponseShape = function(a1) -- Line: 48; upvalues: decodeEmojiSets (val), isValidMomentsEmojiCatalog (val)
        if type(a1) == "table"
            and type(a1.emoji_sets) == "table"
            and #a1.emoji_sets ~= 0 then
            return (isValidMomentsEmojiCatalog(decodeEmojiSets.flattenEmojis((decodeEmojiSets.decodeGetEmojiSetsResponse(a1)))))
        end

        return false
    end,
    isValidCachedGetEmojiSetsResponse = function(a1) -- Line: 57; upvalues: isValidMomentsEmojiCatalog (val), decodeEmojiSets (val)
        if a1 == nil then
            return false
        end

        return (isValidMomentsEmojiCatalog(decodeEmojiSets.flattenEmojis(a1)))
    end,
    isUuidLikeEmoteId = function(a1) -- Line: 27; types: a1: string
        return string.find(a1, "-", 1, true) ~= nil
    end,
}