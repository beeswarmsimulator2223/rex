-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.useCommentsEvents
-- Decompile time: 16.43 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

require(Parent.MomentsTypes)

local MomentsCommon = require(Parent.MomentsCommon)
local MomentsGetMomentsCommentsStore = require(Parent.DataHydration.MomentsGetMomentsCommentsStore)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppAppLifecycleObserverService = require(Parent.RoactServiceTags).AppAppLifecycleObserverService
local useFeedOptional = require(Moments.Components.Feed.FeedContext).useFeedOptional

require(Moments.Components.Feed.FeedTypes)

local makeRecommendationAttribution = require(Moments.Analytics.makeRecommendationAttribution)
local makeCommentCountFields = require(Moments.Analytics.makeCommentCountFields)

require(Moments.Analytics.RecommendationContentType)

local FFlagMomentsCommentsCountAnalytics = require(Moments.Flags.FFlagMomentsCommentsCountAnalytics)
local FFlagMomentsEndDwellWhenAppHidden = require(Moments.Flags.FFlagMomentsEndDwellWhenAppHidden)
local FFlagMomentsCommentLevelEvents = require(Moments.Flags.FFlagMomentsCommentLevelEvents)
local getCommentsSheetStore = require(script.Parent.Sheet.getCommentsSheetStore)
local createCommentsRecommendationSession = require(script.Parent.createCommentsRecommendationSession)
local createCommentsAnalyticsSession = require(script.Parent.createCommentsAnalyticsSession)
local useCommentCapabilities = require(script.Parent.useCommentCapabilities)

require(script.Parent.Sheet.createCommentsSheetStore)

local FFlagMomentsCommentDeepLinks = require(Parent.SharedFlags).FFlagMomentsCommentDeepLinks
local GetDeepLinkStore = if not FFlagMomentsCommentDeepLinks then
    nil
else
    require(Moments.Stores.GetDeepLinkStore)
local emitFeedCommentImpression = if not FFlagMomentsCommentLevelEvents then
    nil
else
    require(Moments.Analytics.emitFeedCommentImpression)
local emitFeedCommentAction = if not FFlagMomentsCommentLevelEvents then
    nil
else
    require(Moments.Analytics.emitFeedCommentAction)

local function logCommentImpressionWithoutFeedType(a1) -- Line: 43; upvalues: emitFeedCommentImpression (val)
    emitFeedCommentImpression(a1, nil)
end

local function logCommentActionWithoutFeedType(a1) -- Line: 47; upvalues: emitFeedCommentAction (val)
    emitFeedCommentAction(a1, nil)
end

return function(a1, a2, a3)
    -- Line: 51
    -- upvalues: useFeedOptional (val), useRoactService (val), AppAppLifecycleObserverService (val)
    -- upvalues: getCommentsSheetStore (val), React (val), Signals (val), FFlagMomentsEndDwellWhenAppHidden (val)
    -- upvalues: Parent (val), useCommentCapabilities (val), makeRecommendationAttribution (val), MomentsCommon (val)
    -- upvalues: FFlagMomentsCommentLevelEvents (val), logCommentImpressionWithoutFeedType (val)
    -- upvalues: logCommentActionWithoutFeedType (val), createCommentsRecommendationSession (val)
    -- upvalues: MomentsGetMomentsCommentsStore (val), FFlagMomentsCommentsCountAnalytics (val)
    -- upvalues: makeCommentCountFields (val), createCommentsAnalyticsSession (val), FFlagMomentsCommentDeepLinks (val)
    -- upvalues: GetDeepLinkStore (val)
    local u4 = useFeedOptional()
    local u7 = useRoactService(AppAppLifecycleObserverService)
    local u10 = getCommentsSheetStore(false)
    local u14 = React.useRef(nil)
    local u18 = React.useRef(nil)
    local isActiveFeed = false

    if u4 ~= nil then
        isActiveFeed = u4.isActiveFeed

        if isActiveFeed then
            isActiveFeed = u4.isPlaybackActive
        end
    end

    local u26 = React.useMemo(
        function() -- Line: 62; upvalues: Signals (upval)
            local v1, v2 = Signals.createSignal(true)
            return {get = v1, set = v2}
        end,
        {}
    )
    local v1 = {u7, u26}

    React.useEffect(
        function() -- Line: 67; upvalues: u7 (val), u26 (val)
            if u7 == nil then
                return
            end

            local u6 = u7.OnHide:Connect(function() -- Line: 72; upvalues: u26 (upval)
                u26.set(false)
            end)
            local u12 = u7.OnUnhide:Connect(function() -- Line: 75; upvalues: u26 (upval)
                u26.set(true)
            end)

            return function() -- Line: 78; upvalues: u6 (val), u12 (val)
                u6:Disconnect()
                u12:Disconnect()
            end
        end,
        v1
    )

    local getIsAway = if not FFlagMomentsEndDwellWhenAppHidden then
        nil
    else
        require(Parent.AppAttention.GetAppAttentionStore)(false).getIsAway
    local v2 = {isActiveFeed, u10, u26}

    React.useEffect(
        function()
            -- Line: 91
            -- upvalues: Signals (upval), u26 (val), FFlagMomentsEndDwellWhenAppHidden (upval), getIsAway (val)
            -- upvalues: u10 (val), u14 (val), u18 (val), isActiveFeed (val)
            return Signals.createEffect(function(a1)
                -- Line: 92
                -- upvalues: u26 (upval), FFlagMomentsEndDwellWhenAppHidden (upval), getIsAway (upval), u10 (upval)
                -- upvalues: u14 (upval), u18 (upval), isActiveFeed (upval)
                local v1 = u26.get(a1)

                if FFlagMomentsEndDwellWhenAppHidden and getIsAway(a1) then
                    v1 = false
                end

                local v2 = u10.getIsOpen(a1)
                local v3 = u10.getOpenSessionId(a1)
                local v4 = u10.getFeedItemId(false) or ""
                local current = u14.current
                local current_2 = u18.current
                local v5 = isActiveFeed and v1 and v2

                if current ~= nil then
                    if not v5 or u10.getRecommendationSession(v4, v3) ~= current then
                        current.finishView()
                    else
                        current.startView()
                    end
                end

                if current_2 ~= nil then
                    if v5 and u10.getAnalyticsSession(v4, v3) == current_2 then
                        current_2.startView()
                        return
                    end

                    if not v1 then
                        current_2.finishView("app_hidden")
                        return
                    end

                    if not isActiveFeed then
                        current_2.finishView("navigation_hidden")
                    end
                end
            end)
        end,
        v2
    )

    React.useEffect(
        function() -- Line: 123; upvalues: u14 (val), u18 (val)
            return function() -- Line: 124; upvalues: u14 (upval), u18 (upval)
                if u14.current ~= nil then
                    u14.current.finishView()
                end

                if u18.current ~= nil then
                    u18.current.finishView("unmounted")
                end
            end
        end,
        {}
    )

    local canRead = useCommentCapabilities().canRead
    local v3 = {a1 or false, u4 or false, u10, a2, a3 or false, canRead}
    local u89 = React.useCallback(
        function(a1_2)
            -- Line: 137
            -- upvalues: a1 (val), canRead (val), makeRecommendationAttribution (upval), a3 (val), u4 (val)
            -- upvalues: MomentsCommon (upval), FFlagMomentsCommentLevelEvents (upval)
            -- upvalues: logCommentImpressionWithoutFeedType (upval), logCommentActionWithoutFeedType (upval)
            -- upvalues: createCommentsRecommendationSession (upval), a2 (val), MomentsGetMomentsCommentsStore (upval)
            -- upvalues: FFlagMomentsCommentsCountAnalytics (upval), makeCommentCountFields (upval)
            -- upvalues: createCommentsAnalyticsSession (upval), u14 (val), u18 (val), u10 (val)
            -- upvalues: FFlagMomentsCommentDeepLinks (upval)
            local feedItemId = if a1 == nil then nil else a1.feedItemId

            if feedItemId ~= nil and feedItemId ~= "" and canRead then
                local v1 = nil
                local v2 = makeRecommendationAttribution(a1, nil, a3)
                local v3 = false

                if u4 ~= nil then
                    v3 = true

                    if u4.recommendationSource
                        ~= MomentsCommon.Analytics.RecommendationSource.Profile then
                        v3 = u4.recommendationSource
                            == MomentsCommon.Analytics.RecommendationSource.MyMoments
                    end
                end

                if u4 ~= nil and v2 ~= nil then
                    local v4 = nil

                    if FFlagMomentsCommentLevelEvents then
                        local v5 = {sourceSurface = if not v3 then "watch_tab" else "profile"}
                        local logCommentImpression = u4.logCommentImpression
                            or logCommentImpressionWithoutFeedType
                        v5.logImpression = logCommentImpression
                        local logCommentAction = u4.logCommentAction or logCommentActionWithoutFeedType
                        v5.logAction = logCommentAction
                        v4 = v5
                    end

                    v1 = createCommentsRecommendationSession(u4.logAction, v2, a2(false), nil, v4)
                end

                local u69 = MomentsGetMomentsCommentsStore(false)
                local u72 = u69.getOwnerGeneration(false)
                local v6 = nil

                if FFlagMomentsCommentsCountAnalytics then
                    function v6() -- Line: 170; upvalues: makeCommentCountFields (upval), u69 (val), feedItemId (val)
                        return makeCommentCountFields(u69.getCachedMomentComments(feedItemId).data(false))
                    end
                end

                local v7 = createCommentsAnalyticsSession(
                    feedItemId,
                    if not v3 then "watch_tab" else "profile",
                    function() -- Line: 177; upvalues: u69 (val), u72 (val)
                        return (u69.getOwnerGeneration(false)) == u72
                    end,
                    nil,
                    nil,
                    nil,
                    v6
                )
                u14.current = v1
                u18.current = v7

                u10.open(feedItemId, v1, v7, if not FFlagMomentsCommentDeepLinks then nil else a1_2)
            end
        end,
        v3
    )

    if FFlagMomentsCommentDeepLinks and GetDeepLinkStore ~= nil then
        local feedItemId = if a1 == nil then nil else a1.feedItemId
        local getCurrentItem = if u4 == nil then nil else u4.getCurrentItem
        local v4 = {isActiveFeed, canRead, getCurrentItem or false, feedItemId or false, u89}

        React.useEffect(
            function()
                -- Line: 206
                -- upvalues: isActiveFeed (val), canRead (val), getCurrentItem (val), feedItemId (val)
                -- upvalues: GetDeepLinkStore (upval), Signals (upval), u89 (val)
                if isActiveFeed
                    and canRead
                    and getCurrentItem ~= nil
                    and feedItemId ~= nil
                    and feedItemId ~= "" then
                    local u6 = GetDeepLinkStore()
                    return Signals.createEffect(function(a1)
                        -- Line: 217
                        -- upvalues: u6 (val), feedItemId (upval), getCurrentItem (upval), u89 (upval)
                        local v1 = u6.getPendingCommentsTarget(a1)

                        if v1 ~= nil and v1.feedItemId == feedItemId then
                            local v2 = getCurrentItem(a1)
                            local feedItemId_2 = nil

                            if v2 == nil then
                                if v2 ~= nil and v2.kind == "avatarMoment" then
                                    feedItemId_2 = v2.moment.recommendationMetadata.feedItemId
                                end
                            elseif v2.kind == "moment" or v2 ~= nil and v2.kind == "avatarMoment" then
                                feedItemId_2 = v2.moment.recommendationMetadata.feedItemId
                            end

                            if feedItemId_2 ~= feedItemId then
                                return
                            end

                            local v3 = u6.takeCommentsTarget(feedItemId)

                            if v3 ~= nil then
                                u89(v3)
                            end
                        end
                    end)
                end
            end,
            v4
        )

        return React.useCallback(
            function() -- Line: 245; upvalues: u89 (val)
                u89(nil)
            end,
            {u89}
        )
    end

    return u89
end