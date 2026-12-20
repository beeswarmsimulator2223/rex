-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Reactions.useReactionCommit
-- Decompile time: 7.60 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local MomentContext = require(script.Parent.Parent.MomentContext)
local ReactionEffectsContext = require(script.Parent.ReactionEffectsContext)
local reactionTruthTable = require(script.Parent.reactionTruthTable)
local SignalActionType = require(Moments.Enums.SignalActionType)
local useFeedOptional = require(Moments.Components.Feed.FeedContext).useFeedOptional
local FFlagMomentsFeedHeartReactions = require(Moments.Flags.FFlagMomentsFeedHeartReactions)
local FFlagMomentsUseSharedReactions = require(Moments.Flags.FFlagMomentsUseSharedReactions)
local applyReactionTrigger = if not FFlagMomentsUseSharedReactions then
    nil
else
    require(Parent.Reactions.applyReactionTrigger)
local ReactionTrigger = if not FFlagMomentsUseSharedReactions then
    nil
else
    require(Parent.Reactions.ReactionTrigger)
local GetMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities
local useReactionEffects = ReactionEffectsContext.useReactionEffects
local u68 = {defaultReaction = reactionTruthTable.DEFAULT_REACTION}

local function decideWithSharedRules(a1, a2, a3)
    -- Line: 42
    -- upvalues: applyReactionTrigger (val), ReactionTrigger (val), FFlagMomentsFeedHeartReactions (val), u68 (val)
    local v1 = false

    if applyReactionTrigger ~= nil then
        v1 = ReactionTrigger ~= nil
    end

    assert(v1, "expected the shared Reactions rules")

    local v2 = {}

    if a1 ~= nil then
        v2[a1] = true
    end

    local v3 = if not FFlagMomentsFeedHeartReactions then nil else u68
    v1 = applyReactionTrigger(
        {selectedReactions = v2, reactionCounts = {}},
        if a2 ~= "tapButton" then if a2 ~= "doubleTap" then ReactionTrigger.PickerSelect else ReactionTrigger.DoubleTap else ReactionTrigger.ButtonTap,
        a3,
        v3
    )

    return {
        action = if v1.added == nil then if v1.removed == nil then "none" else "clear" else "commit",
        reaction = v1.added,
        effectReaction = v1.celebratedReaction,
    }
end

return function()
    -- Line: 72
    -- upvalues: MomentContext (val), useReactionEffects (val), useFeedOptional (val), SignalsReact (val)
    -- upvalues: GetMomentsCapabilities (val), React (val), FFlagMomentsFeedHeartReactions (val)
    -- upvalues: reactionTruthTable (val), FFlagMomentsUseSharedReactions (val), decideWithSharedRules (val)
    -- upvalues: SignalActionType (val)
    local store = MomentContext.useMoment().store
    local u5 = useReactionEffects()
    local u7 = useFeedOptional()
    local u14 = SignalsReact.useSignalState(GetMomentsCapabilities(false).getCanReactToMoments)

    return React.useCallback(
        function(a1, a2, a3)
            -- Line: 83
            -- upvalues: u14 (val), store (val), FFlagMomentsFeedHeartReactions (upval), reactionTruthTable (upval)
            -- upvalues: FFlagMomentsUseSharedReactions (upval), decideWithSharedRules (upval), u7 (val)
            -- upvalues: SignalActionType (upval), u5 (val)
            -- types: a2: userdata?
            if not u14 then
                return
            end

            local v1 = store.getSelectedReaction(false)
            local v2 = if not FFlagMomentsFeedHeartReactions then
                v1
            else
                reactionTruthTable.normalizeDisplayReaction(v1)
            local u28 = if not FFlagMomentsUseSharedReactions then
                reactionTruthTable.decide(v2, a1, a3)
            else
                decideWithSharedRules(v2, a1, a3)

            if u28.action ~= "commit" then
                if u28.action == "clear" then
                    store.clearReaction()
                end
            elseif u28.reaction ~= nil then
                store.commitReaction(u28.reaction)
            elseif u28.action == "clear" then
                store.clearReaction()
            end

            if u7 ~= nil and u28.action ~= "none" then
                local v3 = store.getData(false)
                local feedItemId = v3.feedItemId

                if feedItemId ~= nil and feedItemId ~= "" then
                    local u49 = {
                        itemId = feedItemId,
                        tracingId = v3.feedSessionId,
                        contentType = v3.contentType,
                    }
                    local success, err = pcall(function()
                        -- Line: 120
                        -- upvalues: u28 (val), u7 (upval), SignalActionType (upval), u49 (val)
                        if u28.action == "commit" and u28.reaction ~= nil then
                            u7.logAction(
                                SignalActionType.AddReaction,
                                u49,
                                {reactionType = u28.reaction}
                            )
                            return
                        end

                        if u28.action == "clear" then
                            u7.logAction(
                                SignalActionType.RemoveReaction,
                                u49,
                                {}
                            )
                        end
                    end)

                    if not success then
                        warn("Failed to log reaction action event", err)
                    end
                end
            end

            if u5 ~= nil and u28.effectReaction ~= nil then
                u5.spawnExplosion(u28.effectReaction, a2)
            end
        end,
        {store, u5, u7, u14}
    )
end