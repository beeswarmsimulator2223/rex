-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.extractReactionsByMomentId
-- Decompile time: 9.12 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local MomentsTypes = require(Parent.MomentsTypes)

require(DataHydration.Moments.MomentsStoreTypes)

local hardcodedMomentsEmojis = require(DataHydration.Moments.Util.hardcodedMomentsEmojis)
local resolveEmoteId = require(DataHydration.Moments.Util.resolveEmoteId)
local resolveMomentsEmojiCatalog = require(DataHydration.Moments.Util.resolveMomentsEmojiCatalog)
local FFlagMomentsEmojiSetsApi = require(DataHydration.Moments.FFlagMomentsEmojiSetsApi)
local u34 = {}

for i, j in MomentsTypes.Enums.ReactionType do
    u34[j] = true
end

local function isValidReactionType(a1) -- Line: 33; upvalues: u34 (val), resolveEmoteId (val); types: a1: string
    local v1 = true

    if u34[a1] ~= true then
        v1 = u34[resolveEmoteId.normalizeName(a1)] == true
    end

    return v1
end

local function asReactionType(a1) -- Line: 37; upvalues: resolveEmoteId (val), u34 (val); types: a1: string
    local v1 = resolveEmoteId.normalizeName(a1)

    if u34[v1] then
        return v1
    end

    return nil
end

local function convertReactionCountsArray(a1, a2)
    -- Line: 45
    -- upvalues: resolveEmoteId (val), u34 (val)
    -- types: a2: table
    local count, emote_id, has_user_reacted, v1, v2, v3
    local v4 = {}
    local v5 = false
    local v6 = nil
    local v7 = nil
    local v8 = nil

    for i, j in a1, v7, v8 do
        if type(j) == "table" then
            count = j.count

            if type(count) == "number" and not (count <= 0) then
                v1 = nil

                if type(j.name) == "string" then
                    v2 = resolveEmoteId.normalizeName(j.name)
                    v1 = if not u34[v2] then nil else v2
                end

                if v1 == nil then
                    emote_id = j.emote_id or j.emoteId

                    if type(emote_id) == "string" then
                        v2 = resolveEmoteId.reactionTypeForEmoteId(a2, emote_id)

                        if v2 ~= nil then
                            v3 = resolveEmoteId.normalizeName(v2)
                            v1 = if not u34[v3] then nil else v3
                        end
                    end
                end

                if v1 ~= nil then
                    v4[v1] = count
                    v5 = true
                    has_user_reacted = j.has_user_reacted

                    if has_user_reacted == nil then
                        has_user_reacted = j.hasUserReacted
                    end

                    if has_user_reacted == true then
                        v6 = v1
                    end
                end
            end
        end
    end

    if v6 ~= nil then
        v4.userReaction = v6
        v5 = true
    end

    if not v5 then
        return nil
    end

    return v4
end

local function convertLegacyApiReactions(a1)
    -- Line: 106
    -- upvalues: FFlagMomentsEmojiSetsApi (val), u34 (val), resolveEmoteId (val)
    local v1, v2
    local v3 = {}
    local v4 = false
    local counts = a1.counts

    if type(counts) == "table" then
        local v5, v6
        v1 = nil
        v2 = nil

        for i, j in counts, v1, v2 do
            if type(i) == "string" and type(j) == "number" and j > 0 then
                if FFlagMomentsEmojiSetsApi then
                    v6 = true

                    if u34[i] ~= true then
                        v6 = u34[resolveEmoteId.normalizeName(i)] == true
                    end

                    if v6 then
                        v5 = resolveEmoteId.normalizeName(i)
                        v6 = if not u34[v5] then nil else v5

                        if v6 ~= nil then
                            v3[v6] = j
                            v4 = true
                        end
                    end
                elseif u34[i] then
                    v3[i] = j
                    v4 = true
                end
            end
        end
    end

    local userReaction = a1.userReaction or a1.viewerReaction

    if type(userReaction) == "string" then
        if FFlagMomentsEmojiSetsApi then
            v2 = resolveEmoteId.normalizeName(userReaction)
            v1 = if not u34[v2] then nil else v2

            if v1 ~= nil then
                v3.userReaction = v1
                v4 = true
            end
        elseif u34[userReaction] then
            v3.userReaction = userReaction
            v4 = true
        end
    end

    if not v4 then
        return nil
    end

    return v3
end

local function convertApiReactions(a1, a2)
    -- Line: 151
    -- upvalues: FFlagMomentsEmojiSetsApi (val), convertReactionCountsArray (val), convertLegacyApiReactions (val)
    -- types: a2: table
    if type(a1) ~= "table" then
        return nil
    end

    if FFlagMomentsEmojiSetsApi then
        local reaction_counts = a1.reaction_counts or a1.reactionCounts

        if type(reaction_counts) == "table" then
            local v1 = convertReactionCountsArray(reaction_counts, a2)

            if v1 ~= nil then
                return v1
            end
        end
    end

    return (convertLegacyApiReactions(a1))
end

return function(a1)
    -- Line: 169
    -- upvalues: FFlagMomentsEmojiSetsApi (val), resolveMomentsEmojiCatalog (val), hardcodedMomentsEmojis (val)
    -- upvalues: convertReactionCountsArray (val), convertLegacyApiReactions (val)
    -- types: a1: table?
    local entityId, reaction_counts, reactions, v1, v2
    local v3 = {}
    local emojis = if not FFlagMomentsEmojiSetsApi then
        hardcodedMomentsEmojis
    else
        resolveMomentsEmojiCatalog.resolveMomentsEmojiCatalog(nil).emojis

    if a1 == nil then
        return v3
    end

    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        entityId = j.entityId or j.id

        if entityId ~= nil then
            reactions = j.reactions

            if type(reactions) ~= "table" then
                v2 = nil
            elseif not FFlagMomentsEmojiSetsApi then
                v2 = convertLegacyApiReactions(reactions)
            else
                reaction_counts = reactions.reaction_counts or reactions.reactionCounts

                if type(reaction_counts) ~= "table" then
                    v2 = convertLegacyApiReactions(reactions)
                else
                    v1 = convertReactionCountsArray(reaction_counts, emojis)
                    v2 = if v1 == nil then convertLegacyApiReactions(reactions) else v1
                end
            end

            if v2 ~= nil then
                v3[entityId] = v2
            end
        end
    end

    return v3
end