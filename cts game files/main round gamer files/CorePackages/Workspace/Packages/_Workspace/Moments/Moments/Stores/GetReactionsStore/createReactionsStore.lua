-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetReactionsStore.createReactionsStore
-- Decompile time: 16.92 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Signals = require(Parent.Signals)
local Cryo = require(Parent.Cryo)
local debounce = require(Parent.Dash).debounce

require(Parent.DataHydration.MomentsStoreTypes)

local MomentsTypes = require(Parent.MomentsTypes)
local ReactionAction = require(Moments.Enums.ReactionAction)
local MomentsGetMomentsReactionsStore = require(Parent.DataHydration.MomentsGetMomentsReactionsStore)
local MomentsResolveEmoteId = require(Parent.DataHydration.MomentsResolveEmoteId)
local FFlagMomentsReactToFeedItemV2 = require(Moments.Flags.FFlagMomentsReactToFeedItemV2)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local ReactionType = MomentsTypes.Enums.ReactionType
local u43 = {}

return function(a1)
    -- Line: 62
    -- upvalues: MomentsGetMomentsReactionsStore (val), debounce (val), createSignal (val), u43 (val)
    -- upvalues: createComputed (val), ReactionType (val), Cryo (val), ReactionAction (val), MomentsResolveEmoteId (val)
    -- upvalues: FFlagMomentsReactToFeedItemV2 (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local momentsReactionsStore = if v1.momentsReactionsStore == nil then
        MomentsGetMomentsReactionsStore(false)
    else
        v1.momentsReactionsStore
    local debounce_2 = v1.debounce

    if not debounce_2 then
        debounce_2 = debounce
    end

    local u14, u15 = createSignal({})
    local u16 = {}
    local u17 = {}
    local u18 = {}
    local u19 = {}
    local u20 = {}
    local u21 = {}
    local u22 = 0

    local function updateReaction(a1)
        -- Line: 195
        -- upvalues: u14 (val), ReactionAction (upval), Cryo (upval), u15 (val)
        local v1
        local action = a1.action
        local reaction = a1.reaction
        local momentId = a1.momentId
        local v2 = u14(false)
        local v3 = v2[momentId] or {}
        local userReaction = v3.userReaction

        if action == ReactionAction.Unreact and userReaction then
            local join = Cryo.Dictionary.join
            v1 = {}
            v1[userReaction] = (math.max((v3[userReaction] or 0) - 1, 0))
            v1.userReaction = Cryo.None
            v3 = join(v3, v1)
        end

        if action == ReactionAction.Switch and userReaction and reaction ~= nil then
            local join_2 = Cryo.Dictionary.join
            v1 = {}
            v1[userReaction] = (math.max((v3[userReaction] or 0) - 1, 0))
            v1[reaction] = (math.max((v3[reaction] or 0) + 1, 1))
            v1.userReaction = reaction
            v3 = join_2(v3, v1)
        end

        if action == ReactionAction.React and not userReaction and reaction ~= nil then
            local join_3 = Cryo.Dictionary.join
            v1 = {}
            v1[reaction] = (math.max((v3[reaction] or 0) + 1, 1))
            v1.userReaction = reaction
            v3 = join_3(v3, v1)
        end

        u15(
            (Cryo.Dictionary.union(
                v2,
                {[momentId] = v3}
            ))
        )
    end

    local function postReactToFeedItemV2(a1)
        -- Line: 231
        -- upvalues: momentsReactionsStore (val), MomentsResolveEmoteId (upval)
        local v1 = if momentsReactionsStore.getEmojis == nil then
            {}
        else
            momentsReactionsStore.getEmojis(false)
        local reactToFeedItemV2 = momentsReactionsStore.reactToFeedItemV2

        assert(reactToFeedItemV2 ~= nil, "expected reactToFeedItemV2 when FFlagMomentsReactToFeedItemV2 is on")

        return reactToFeedItemV2({
            feedItemId = a1.feedItemId,
            reactionType = a1.reactionType,
            emoteId = MomentsResolveEmoteId.resolveEmoteIdForReaction(v1, a1.reactionType),
            feedSessionId = a1.feedSessionId,
        })
    end

    local function postReactionRequest(a1)
        -- Line: 243
        -- upvalues: FFlagMomentsReactToFeedItemV2 (upval), postReactToFeedItemV2 (val), momentsReactionsStore (val)
        if FFlagMomentsReactToFeedItemV2 then
            return postReactToFeedItemV2(a1)
        end

        return momentsReactionsStore.reactToFeedItem(a1)
    end

    local function flushSync(a1, a2, a3, a4)
        -- Line: 255
        -- upvalues: u20 (val), u14 (val), u43 (upval), FFlagMomentsReactToFeedItemV2 (upval)
        -- upvalues: postReactToFeedItemV2 (val), momentsReactionsStore (val)
        -- types: a1: string, a2: string, a3: string, a4: string?
        local v1 = u20[a1]
        local reaction = if v1 == nil then nil else v1.reaction
        local v2 = u14(false)[a1] or u43
        local userReaction = v2.userReaction

        if userReaction == reaction then
            return
        end

        local v3 = if userReaction == nil then reaction else userReaction
        u20[a1] = {reaction = userReaction}
        local v4 = {
            feedItemId = a2,
            entityType = a3,
            entityId = a1,
            reactionType = v3,
            feedSessionId = a4,
        }
        local v5 = if not FFlagMomentsReactToFeedItemV2 then
            momentsReactionsStore.reactToFeedItem(v4)
        else
            postReactToFeedItemV2(v4)

        if type(v5) == "table" and v5.catch ~= nil then
            v5:catch(function() -- Line: 279
            end)
        end
    end

    local function seedSyncBaseline(a1) -- Line: 285; upvalues: u20 (val), u14 (val), u43 (upval); types: a1: string
        if u20[a1] == nil then
            local v1 = {}
            local v2 = u14(false)[a1] or u43
            v1.reaction = v2.userReaction
            u20[a1] = v1
        end
    end

    local function scheduleSync(a1) -- Line: 294; upvalues: u21 (val), u22 (ref), debounce_2 (val), flushSync (val)
        local entityId = a1.entityId
        local v1 = u21[entityId]

        if v1 == nil then
            local u4 = u22
            u21[entityId] = (debounce_2(
                function(a1, a2, a3)
                    -- Line: 302
                    -- upvalues: u4 (val), u22 (upval), flushSync (upval), entityId (val)
                    -- types: a1: string, a2: string, a3: string?
                    if u4 ~= u22 then
                        return
                    end

                    flushSync(entityId, a1, a2, a3)
                end,
                0.5
            ))
        end

        v1(a1.feedItemId, a1.entityType, a1.feedSessionId)
    end

    return {
        getReactionsByMomentId = u14,
        getReactions = function(a1, a2) -- Line: 87; upvalues: u14 (val), u43 (upval); types: a1: string
            return u14(a2 or false)[a1] or u43
        end,
        getReactionsForMoment = function(a1)
            -- Line: 91
            -- upvalues: u16 (val), createComputed (upval), u14 (val), u43 (upval)
            -- types: a1: string
            if u16[a1] == nil then
                u16[a1] = (createComputed(function(a1_2) -- Line: 93; upvalues: a1 (val), u14 (upval), u43 (upval)
                    return u14(a1_2 or false)[a1] or u43
                end))
            end

            return u16[a1]
        end,
        getUserReactionForMoment = function(a1)
            -- Line: 100
            -- upvalues: u17 (val), createComputed (upval), u14 (val), u43 (upval)
            -- types: a1: string
            if u17[a1] == nil then
                u17[a1] = (createComputed(function(a1_2) -- Line: 103; upvalues: a1 (val), u14 (upval), u43 (upval)
                    local v1 = u14(a1_2 or false)[a1] or u43
                    return v1.userReaction
                end))
            end

            return u17[a1]
        end,
        getTotalReactionCountForMoment = function(a1)
            -- Line: 111
            -- upvalues: u18 (val), createComputed (upval), u14 (val), u43 (upval), ReactionType (upval)
            -- types: a1: string
            if u18[a1] == nil then
                u18[a1] = (createComputed(function(a1_2)
                    -- Line: 113
                    -- upvalues: a1 (val), u14 (upval), u43 (upval), ReactionType (upval)
                    local v1 = 0
                    local v2 = u14(a1_2 or false)[a1] or u43

                    for i, j in ReactionType do
                        v1 = v1 + (v2[j] or 0)
                    end

                    return v1
                end))
            end

            return u18[a1]
        end,
        getIndividualReactionCountsForMoment = function(a1)
            -- Line: 126
            -- upvalues: u19 (val), createComputed (upval), u14 (val), u43 (upval), ReactionType (upval)
            -- types: a1: string
            if u19[a1] == nil then
                u19[a1] = (createComputed(function(a1_2)
                    -- Line: 128
                    -- upvalues: a1 (val), u14 (upval), u43 (upval), ReactionType (upval)
                    local v1
                    local v2 = u14(a1_2 or false)[a1] or u43
                    local v3 = {}

                    for i, j in ReactionType do
                        v1 = v2[j]

                        if v1 ~= nil and v1 > 0 then
                            table.insert(
                                v3,
                                {reaction = j, count = v1}
                            )
                        end
                    end

                    table.sort(
                        v3,
                        function(a1, a2) -- Line: 141
                            if a1.count ~= a2.count then
                                return a2.count < a1.count
                            end

                            return a1.reaction < a2.reaction
                        end
                    )

                    return v3
                end))
            end

            return u19[a1]
        end,
        setBatchReactionCounts = function(a1) -- Line: 155; upvalues: u14 (val), u15 (val)
            local userReaction, v1, v2
            local v3 = u14(false)
            local v4 = table.clone(v3)
            local v5 = nil
            local v6 = nil

            for i, j in a1, v5, v6 do
                v1 = v3[i]

                if v1 == nil or v1.userReaction == nil or j.userReaction ~= nil then
                    v4[i] = j
                else
                    v2 = table.clone(j)
                    userReaction = v1.userReaction
                    v2.userReaction = userReaction
                    v2[userReaction] = (math.max(j[userReaction] or 0, v1[userReaction] or 0))
                    v4[i] = v2
                end
            end

            u15(v4)
        end,
        setReactions = function(a1, a2) -- Line: 176; upvalues: u15 (val), Cryo (upval), u14 (val); types: a1: string
            u15(
                (Cryo.Dictionary.union(
                    u14(false),
                    {[a1] = a2 or {}}
                ))
            )
        end,
        clear = function()
            -- Line: 182
            -- upvalues: u22 (ref), u20 (val), u21 (val), u15 (val), u16 (val), u17 (val), u18 (val), u19 (val)
            u22 = u22 + 1
            table.clear(u20)
            table.clear(u21)
            u15({})
            table.clear(u16)
            table.clear(u17)
            table.clear(u18)
            table.clear(u19)
        end,
        updateReaction = updateReaction,
        reactToFeedItem = function(a1)
            -- Line: 313
            -- upvalues: u14 (val), u43 (upval), u20 (val), updateReaction (val), ReactionAction (upval), u21 (val)
            -- upvalues: u22 (ref), debounce_2 (val), flushSync (val)
            local entityId_2 = a1.entityId
            local v1 = u14(false)[entityId_2] or u43
            local userReaction = v1.userReaction
            local entityId_3 = a1.entityId

            if u20[entityId_3] == nil then
                local v2 = {}
                local v3 = u14(false)[entityId_3] or u43
                v2.reaction = v3.userReaction
                u20[entityId_3] = v2
            end

            local v4 = {}
            local Switch = if userReaction == nil then
                ReactionAction.React
            else
                if userReaction == a1.reactionType then
                    ReactionAction.React
                else
                    ReactionAction.Switch
            v4.action = Switch
            v4.momentId = a1.entityId
            v4.reaction = a1.reactionType

            updateReaction(v4)

            local entityId = a1.entityId
            v4 = u21[entityId]

            if v4 == nil then
                local u49 = u22
                u21[entityId] = (debounce_2(
                    function(a1, a2, a3)
                        -- Line: 302
                        -- upvalues: u49 (val), u22 (upval), flushSync (upval), entityId (val)
                        -- types: a1: string, a2: string, a3: string?
                        if u49 ~= u22 then
                            return
                        end

                        flushSync(entityId, a1, a2, a3)
                    end,
                    0.5
                ))
            end

            v4(a1.feedItemId, a1.entityType, a1.feedSessionId)

            return nil
        end,
        removeFeedItemReaction = function(a1)
            -- Line: 328
            -- upvalues: u20 (val), u14 (val), u43 (upval), updateReaction (val), ReactionAction (upval), u21 (val)
            -- upvalues: u22 (ref), debounce_2 (val), flushSync (val)
            local entityId_2 = a1.entityId

            if u20[entityId_2] == nil then
                local v1 = {}
                local v2 = u14(false)[entityId_2] or u43
                v1.reaction = v2.userReaction
                u20[entityId_2] = v1
            end

            updateReaction({
                action = ReactionAction.Unreact,
                momentId = a1.entityId,
                reaction = a1.reactionType,
            })

            local entityId = a1.entityId
            local v3 = u21[entityId]

            if v3 == nil then
                local u28 = u22
                u21[entityId] = (debounce_2(
                    function(a1, a2, a3)
                        -- Line: 302
                        -- upvalues: u28 (val), u22 (upval), flushSync (upval), entityId (val)
                        -- types: a1: string, a2: string, a3: string?
                        if u28 ~= u22 then
                            return
                        end

                        flushSync(entityId, a1, a2, a3)
                    end,
                    0.5
                ))
            end

            v3(a1.feedItemId, a1.entityType, a1.feedSessionId)

            return nil
        end,
    }
end