-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.TopContent.VideoInfo.Reactions
-- Decompile time: 13.10 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local FFlagMomentsFeedHeartReactions = require(Moments.Flags.FFlagMomentsFeedHeartReactions)
local FFlagMomentsUseSharedReactions = require(Moments.Flags.FFlagMomentsUseSharedReactions)
local FFlagMomentsCreatorAnalytics = require(Moments.Flags.FFlagMomentsCreatorAnalytics)
local FFlagMomentsReactionCountOpensPostInsights = require(Moments.Flags.FFlagMomentsReactionCountOpensPostInsights)
local FFlagMomentsReactionCountAnalytics = require(Moments.Flags.FFlagMomentsReactionCountAnalytics)
local GetFFlagMomentsCoachmarkPersistence = MomentsCommon.Flags.GetFFlagMomentsCoachmarkPersistence
local Text = Foundation.Text
local View = Foundation.View
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useTokens = Foundation.Hooks.useTokens
local useSignalBinding = SignalsReact.useSignalBinding
local useSignalState = SignalsReact.useSignalState
local Reaction = if not FFlagMomentsUseSharedReactions then
    MomentsCommon.Components.Reaction
else
    require(Parent.Reactions.Reaction)
local ReactionSize = MomentsCommon.Enums.ReactionSize
local EventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent
local RecommendationSource = MomentsCommon.Analytics.RecommendationSource
local MomentContext = require(script.Parent.Parent.Parent.MomentContext)
local reactionTruthTable = require(script.Parent.Parent.Parent.Reactions.reactionTruthTable)
local ReactionsSheet = require(Moments.Components.ReactionsSheet)
local getColorStyleWithTransparency = require(Moments.Utils.getColorStyleWithTransparency)
local getLocalUserId = require(Moments.Utils.getLocalUserId)
local makeFeedActionFields = require(Moments.Analytics.makeFeedActionFields)
local getPostInsightsPageStore = require(Moments.Components.PostInsights.getPostInsightsPageStore)
local dismissPostInsightsCoachmark = require(Moments.Components.PostInsights.dismissPostInsightsCoachmark)
local useFeedOptional = (require(Moments.Components.Feed.FeedContext)).useFeedOptional

local function formatCount(a1) -- Line: 70; types: a1: number?
    if a1 == nil then
        return ""
    end

    if a1 >= 1000000 then
        return string.format("%.1fM", a1 / 1000000)
    end

    if a1 >= 1000 then
        return string.format("%.1fK", a1 / 1000)
    end

    return (tostring(a1))
end

return React.memo(function(a1)
    -- Line: 82
    -- upvalues: useTokens (val), MomentContext (val), React (val), useSignalBinding (val), useSignalState (val)
    -- upvalues: FFlagMomentsFeedHeartReactions (val), reactionTruthTable (val), getColorStyleWithTransparency (val)
    -- upvalues: FFlagMomentsReactionCountOpensPostInsights (val), useFeedOptional (val)
    -- upvalues: FFlagMomentsCreatorAnalytics (val), getLocalUserId (val), RecommendationSource (val)
    -- upvalues: GetFFlagMomentsCoachmarkPersistence (val), dismissPostInsightsCoachmark (val)
    -- upvalues: getPostInsightsPageStore (val), FFlagMomentsReactionCountAnalytics (val), makeFeedActionFields (val)
    -- upvalues: fireAnalyticsEvent (val), EventNames (val), Reaction (val), ReactionSize (val), View (val)
    -- upvalues: StateLayerAffordance (val), Text (val), ReactionsSheet (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6, v7
    local u2 = useTokens()
    local u5 = MomentContext.useMoment()
    local v8, u10 = React.useState(false)
    local v9 = useSignalBinding(u5.store.getReactionCount)
    local u18 = useSignalState(u5.store.getIndividualReactionCounts)

    if not FFlagMomentsFeedHeartReactions then
        v6 = u18
    else
        v7 = {u18}
        v6 = React.useMemo(
            function() -- Line: 95; upvalues: reactionTruthTable (upval), u18 (val)
                return reactionTruthTable.foldDisplayReactionCounts(u18)
            end,
            v7
        )
    end

    local animationRatio = u5.animationRatio
    v7 = animationRatio:map(function(a1)
        -- Line: 101
        -- upvalues: getColorStyleWithTransparency (upval), u2 (val)
        -- types: a1: number
        return getColorStyleWithTransparency(u2.Color.Content.Emphasis, a1)
    end)
    local u39 = React.useCallback(
        function() -- Line: 105; upvalues: u10 (val)
            u10(true)
        end,
        {}
    )
    local v10 = React.useCallback(
        function() -- Line: 109; upvalues: u10 (val)
            u10(false)
        end,
        {}
    )
    local moment = a1.moment
    local u74 = nil

    if FFlagMomentsReactionCountOpensPostInsights then
        local v11 = useFeedOptional()
        v1 = FFlagMomentsCreatorAnalytics

        if v1 then
            v1 = false

            if moment ~= nil then
                v1 = false

                if moment.creatorId == getLocalUserId() then
                    v1 = false

                    if v11 ~= nil then
                        v1 = v11.recommendationSource == RecommendationSource.Profile
                    end
                end
            end
        end

        local useCallback_3 = React.useCallback
        v3 = {moment or false, u5.store}
        v2 = useCallback_3(
            function()
                -- Line: 126
                -- upvalues: moment (val), GetFFlagMomentsCoachmarkPersistence (upval)
                -- upvalues: dismissPostInsightsCoachmark (upval), getPostInsightsPageStore (upval), u5 (val)
                if moment == nil then
                    return
                end

                if GetFFlagMomentsCoachmarkPersistence() then
                    dismissPostInsightsCoachmark()
                end

                ;(getPostInsightsPageStore(false)).open({moment = moment, momentStore = u5.store})
            end,
            v3
        )
        u74 = if not v1 then nil else v2
    end

    local u84 = nil

    if FFlagMomentsReactionCountAnalytics then
        local v12 = {moment or false}
        u84 = React.useCallback(
            function()
                -- Line: 143
                -- upvalues: moment (val), makeFeedActionFields (upval), getLocalUserId (upval)
                -- upvalues: fireAnalyticsEvent (upval), EventNames (upval)
                if moment == nil then
                    return
                end

                local recommendationMetadata = moment.recommendationMetadata
                local v1 = makeFeedActionFields(moment.momentId, if recommendationMetadata == nil then nil else recommendationMetadata.feedItemId, if recommendationMetadata == nil then nil else recommendationMetadata.tracingId, "reaction_count")

                if v1 ~= nil then
                    v1.isOwnMoment = tostring(moment.creatorId == getLocalUserId())
                    fireAnalyticsEvent(EventNames.FeedReactionCountPressed, v1)
                end
            end,
            v12
        )
    end

    v1 = nil

    if FFlagMomentsReactionCountOpensPostInsights or FFlagMomentsReactionCountAnalytics then
        v3 = {u84 or false, u74 or false, u39}
        v1 = React.useCallback(
            function() -- Line: 164; upvalues: u84 (ref), u74 (ref), u39 (val)
                if u84 ~= nil then
                    u84()
                end

                if u74 ~= nil then
                    u74()
                    return
                end

                u39()
            end,
            v3
        )
    end

    v2 = {}

    for i = 1, (math.min(3, #v6)) do
        v4 = v6[i]
        v5 = "Reaction" .. i
        v2[v5] = (React.createElement(
            Reaction,
            {
                LayoutOrder = i,
                reactionType = v4.reaction,
                size = ReactionSize.Small,
                imageStyle = v7,
            }
        ))
    end

    local createElement_2 = React.createElement
    local Fragment = React.Fragment
    v4 = {}
    local createElement_3 = React.createElement
    local v13 = {tag = "row align-x-left align-y-center gap-small auto-xy", LayoutOrder = a1.LayoutOrder}
    v13.onActivated = if FFlagMomentsReactionCountOpensPostInsights then
        v1
    else
        if not FFlagMomentsReactionCountAnalytics then u39 else v1
    v13.stateLayer = {affordance = StateLayerAffordance.None}
    v13.Visible = v9:map(function(a1) -- Line: 197; types: a1: number?
        return a1 ~= nil
    end)
    v4.ReactionsLine = createElement_3(
        View,
        v13,
        {
            Facepile = React.createElement(
                View,
                {LayoutOrder = 1, tag = "row align-x-left align-y-center gap-xxsmall auto-xy"},
                v2
            ),
            Count = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "auto-xy text-body-medium text-align-x-left text-align-y-center content-default",
                    Text = v9:map(function(a1) -- Line: 209; types: a1: number?
                        return (("%* reactions"):format(if a1 ~= nil then if not (a1 >= 1000000) then if not (a1 >= 1000) then tostring(a1) else string.format("%.1fK", a1 / 1000) else string.format("%.1fM", a1 / 1000000) else ""))
                    end),
                    textStyle = animationRatio:map(function(a1)
                        -- Line: 212
                        -- upvalues: getColorStyleWithTransparency (upval), u2 (val)
                        -- types: a1: number
                        return getColorStyleWithTransparency(u2.Color.Content.Default, a1)
                    end),
                }
            ),
        }
    )
    v4.Modal = if not v8 then
        nil
    else
        React.createElement(
            ReactionsSheet,
            {reactionCounts = v6, onClose = v10}
        )

    return (createElement_2(Fragment, nil, v4))
end)