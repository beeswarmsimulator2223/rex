-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiReactions
-- Decompile time: 7.05 ms

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local DataHydration = require(Parent.DataHydration)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Reactions = require(Parent.Reactions)

require(SduiSharedContent.Stores.ContentReactionsStoreTypes)

local AddReactionButton = require(SduiSharedContent.Components.AddReactionButton)
local useOptimisticReactions = require(SduiSharedContent.Components.useOptimisticReactions)
local getLocalPlayerUserId = DataHydration.DataHydrationUtils.getLocalPlayerUserId
local View = Foundation.View

local function findReaction(a1, a2) -- Line: 34; types: a1: table, a2: table
    local reactionType = a1.reactionType
    local v1 = nil

    for i, j in a2 do
        if j.reactionType == reactionType then
            if j.hasUserAppliedReaction then
                return j
            end

            v1 = v1 or j
        end
    end

    if v1 then
        return v1
    end

    return {hasUserAppliedReaction = false, emoteId = a1.emoteId, reactionType = reactionType}
end

return function(a1)
    -- Line: 55
    -- upvalues: getLocalPlayerUserId (val), useOptimisticReactions (val), React (val), Reactions (val)
    -- upvalues: findReaction (val), AddReactionButton (val), View (val)
    -- types: a1: table
    local v1, v2
    local onReactionActivated = a1.onReactionActivated
    local v3 = false

    if onReactionActivated ~= nil then
        v3 = false

        if getLocalPlayerUserId() ~= nil then
            v3 = not a1.isDisabled
        end
    end

    local u14, u134 = useOptimisticReactions(a1.id, a1.reactions, onReactionActivated)
    local useMemo = React.useMemo
    local v4 = {a1.availableReactions}
    local u137 = useMemo(
        function() -- Line: 61; upvalues: a1 (val), Reactions (upval)
            local reactionType
            local v1 = {}
            local v2 = {}

            for i, j in a1.availableReactions or {} do
                reactionType = j.reactionType

                if Reactions.Constants.ReactionIconMappings[reactionType] then
                    v2[reactionType] = j
                    table.insert(v1, reactionType)
                end
            end

            return {reactionTypes = v1, availableByType = v2}
        end,
        v4
    )
    local v5 = {u14}
    local v6 = React.useMemo(
        function() -- Line: 75; upvalues: u14 (val)
            local v1 = {}

            for i, j in u14 do
                if j.hasUserAppliedReaction then
                    v1[j.reactionType] = true
                end
            end

            return v1
        end,
        v5
    )

    local function selectReaction(a1) -- Line: 85; upvalues: u134 (val), findReaction (upval), u137 (val), u14 (val)
        u134((findReaction(u137.availableByType[a1], u14)))
    end

    v5 = {}
    local v7 = 0
    local v8 = false
    local v9 = nil
    local v10 = nil

    for i, j in u14, v9, v10 do
        if Reactions.Constants.ReactionIconMappings[j.reactionType] then
            v1 = if not a1.areReactionCountsVisible then nil else j.reactionCount or 0
            v7 = v7 + 1
            v8 = v8 or v1 ~= 0
            v2 = ("Reaction_%*"):format(j.emoteId)
            v5[v2] = (React.createElement(
                Reactions.ReactionPill,
                {
                    reactionType = j.reactionType,
                    count = v1,
                    isSelected = j.hasUserAppliedReaction,
                    onActivated = if not v3 then
                        nil
                    else
                        function() -- Line: 103; upvalues: u134 (val), j (val)
                            u134(j)
                        end,
                    layoutOrder = v7,
                    testId = ("reaction-%*"):format(j.emoteId),
                }
            ))
        end
    end

    if v3 and #u137.reactionTypes > 0 then
        v5.AddReaction = React.createElement(
            AddReactionButton,
            {
                layoutOrder = 0,
                reactions = u137.reactionTypes,
                selectedReactions = v6,
                onReactionSelected = selectReaction,
            }
        )
        return React.createElement(
            View,
            {
                testId = "reactions",
                tag = "row wrap align-y-center gap-small size-full-0 auto-y",
                LayoutOrder = a1.layoutOrder,
            },
            v5
        )
    end

    if not v8 then
        return nil
    end

    return React.createElement(
        View,
        {
            testId = "reactions",
            tag = "row wrap align-y-center gap-small size-full-0 auto-y",
            LayoutOrder = a1.layoutOrder,
        },
        v5
    )
end