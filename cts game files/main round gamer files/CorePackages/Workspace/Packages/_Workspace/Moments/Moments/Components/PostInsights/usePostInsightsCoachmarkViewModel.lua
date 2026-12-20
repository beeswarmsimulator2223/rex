-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostInsights.usePostInsightsCoachmarkViewModel
-- Decompile time: 7.80 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Players = game:GetService("Players")
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local VerticalPager = require(Moments.Components.VerticalPager)
local useFeedOptional = require(Moments.Components.Feed.FeedContext).useFeedOptional

require(Moments.Components.Feed.Items.Moment.createMomentStore)

local firePostInsightsCoachmarkEvent = require(script.Parent.firePostInsightsCoachmarkEvent)
local getPostInsightsCoachmarkSessionStore = require(script.Parent.getPostInsightsCoachmarkSessionStore)
local getPostInsightsPageStore = require(script.Parent.getPostInsightsPageStore)
local postInsightsCoachmarkImpressionCache = require(script.Parent.postInsightsCoachmarkImpressionCache)
local postInsightsStrings = require(script.Parent.postInsightsStrings)
local getCommentsSheetStore = if not SharedFlags.FFlagMomentsComments then
    nil
else
    require(Moments.Components.Comments.Sheet.getCommentsSheetStore)
local EventNames = MomentsCommon.Analytics.EventNames
local RecommendationSource = MomentsCommon.Analytics.RecommendationSource
local GetFIntMomentsCoachmarkMaxImpressions = MomentsCommon.Flags.GetFIntMomentsCoachmarkMaxImpressions
local GetFIntMomentsCoachmarkAutoDismissSeconds = MomentsCommon.Flags.GetFIntMomentsCoachmarkAutoDismissSeconds
local useLocalization = Localization.Hooks.useLocalization

local function onImpression() -- Line: 72; upvalues: firePostInsightsCoachmarkEvent (val), EventNames (val)
    firePostInsightsCoachmarkEvent(EventNames.FTUXTooltipImpression)
end

local function onDismissed() -- Line: 76; upvalues: firePostInsightsCoachmarkEvent (val), EventNames (val)
    firePostInsightsCoachmarkEvent(EventNames.FTUXTooltipDismissed)
end

return function(a1)
    -- Line: 80
    -- upvalues: useLocalization (val), postInsightsStrings (val), useFeedOptional (val), VerticalPager (val)
    -- upvalues: React (val), Signals (val), SignalsReact (val), getPostInsightsPageStore (val)
    -- upvalues: getCommentsSheetStore (val), RecommendationSource (val), Players (val)
    -- upvalues: getPostInsightsCoachmarkSessionStore (val), postInsightsCoachmarkImpressionCache (val)
    -- upvalues: GetFIntMomentsCoachmarkMaxImpressions (val), GetFIntMomentsCoachmarkAutoDismissSeconds (val)
    -- upvalues: onImpression (val), onDismissed (val)
    -- types: a1: table
    local v1 = useLocalization(postInsightsStrings.TOOLTIP_KEYS)
    local v2 = useFeedOptional()
    local u9 = VerticalPager.useVerticalPager()
    local item = VerticalPager.usePagerItem().item
    local v3 = {u9, item}
    local v4 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 86; upvalues: Signals (upval), item (val), u9 (val)
                return Signals.createComputed(function(a1) -- Line: 87; upvalues: item (upval), u9 (upval)
                    local v1 = false

                    if item ~= nil then
                        v1 = (u9.store.getCurrentItem(a1)) == item
                    end

                    return v1
                end)
            end,
            v3
        ))
    )
    v3 = SignalsReact.useSignalState(getPostInsightsPageStore(false).getIsOpen)
    local v5 = false

    if getCommentsSheetStore ~= nil then
        v5 = SignalsReact.useSignalState(getCommentsSheetStore(false).getIsOpen)
    end

    local v6 = false

    if v2 ~= nil then
        v6 = false

        if v2.recommendationSource == RecommendationSource.Profile then
            v6 = false

            if a1.momentStore ~= nil then
                v6 = not a1.isDisabled

                if v6 then
                    local creatorId = a1.moment.creatorId
                    v6 = creatorId
                        == (if not Players.LocalPlayer then nil else Players.LocalPlayer.UserId)
                end
            end
        end
    end

    local isActiveFeed = v6

    if isActiveFeed then
        isActiveFeed = v4

        if isActiveFeed then
            isActiveFeed = false

            if v2 ~= nil then
                isActiveFeed = v2.isActiveFeed
            end
        end
    end

    local v7, u79 = React.useState(false)
    local v8 = {isActiveFeed}

    React.useEffect(
        function() -- Line: 108; upvalues: isActiveFeed (val), u79 (val)
            if isActiveFeed then
                u79(true)
            end
        end,
        v8
    )

    local v9, u91 = React.useState(false)
    local useEffect_2 = React.useEffect
    local v10 = {a1.isMenuOpen}

    useEffect_2(
        function() -- Line: 115; upvalues: a1 (val), u91 (val)
            if a1.isMenuOpen then
                u91(true)
            end
        end,
        v10
    )

    v8 = getPostInsightsCoachmarkSessionStore(false)

    return {
        shouldMount = v6 and (isActiveFeed or v7),
        hidden = not isActiveFeed or a1.isMenuOpen or v9 or v5 or v3,
        title = v1.title,
        text = v1.text,
        impressionCache = postInsightsCoachmarkImpressionCache,
        maxImpressions = GetFIntMomentsCoachmarkMaxImpressions(),
        autoDismissSeconds = GetFIntMomentsCoachmarkAutoDismissSeconds(),
        isSessionHandled = v8.getIsHandled(false),
        onSessionHandled = v8.markHandled,
        onImpression = onImpression,
        onDismissed = onDismissed,
    }
end