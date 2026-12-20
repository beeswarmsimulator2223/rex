-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.TopContent.ActionRail.useCommentActionImpression
-- Decompile time: 5.80 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local MomentsCommon = require(Parent.MomentsCommon)
local SharedFlags = require(Parent.SharedFlags)
local MomentsGetMomentsCommentsStore = require(Parent.DataHydration.MomentsGetMomentsCommentsStore)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsCommentsIxpEnabled = SharedFlags.FFlagMomentsCommentsIxpEnabled
local useVerticalPager = require(Moments.Components.VerticalPager).useVerticalPager
local usePagerItem = require(Moments.Components.VerticalPager).usePagerItem
local useFeedOptional = require(Moments.Components.Feed.FeedContext).useFeedOptional
local FStringMomentsCommentsIxpLayer = require(Moments.Flags.FStringMomentsCommentsIxpLayer)
local FFlagMomentsCommentsCountAnalytics = require(Moments.Flags.FFlagMomentsCommentsCountAnalytics)
local makeCommentCountFields = require(Moments.Analytics.makeCommentCountFields)
local MomentImpressionMemory = require(Moments.Components.Feed.Items.Moment.MomentImpressionMemory)
local FFlagMomentsFixOverlayRemountImpressions = require(Moments.Flags.FFlagMomentsFixOverlayRemountImpressions)

return function(a1)
    -- Line: 30
    -- upvalues: useVerticalPager (val), usePagerItem (val), useFeedOptional (val), React (val), Signals (val)
    -- upvalues: SignalsReact (val), FFlagMomentsFixOverlayRemountImpressions (val), MomentImpressionMemory (val)
    -- upvalues: FFlagMomentsComments (val), FFlagMomentsCommentsCountAnalytics (val), makeCommentCountFields (val)
    -- upvalues: MomentsGetMomentsCommentsStore (val), MomentsCommon (val), FFlagMomentsCommentsIxpEnabled (val)
    -- upvalues: FStringMomentsCommentsIxpLayer (val)
    -- types: a1: boolean
    local u2 = useVerticalPager()
    local v1 = usePagerItem()
    local v2 = useFeedOptional()
    local item = v1.item
    local v3 = {u2, item}
    local v4 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 36; upvalues: Signals (upval), item (val), u2 (val)
                return Signals.createComputed(function(a1) -- Line: 37; upvalues: item (upval), u2 (upval)
                    local v1 = false

                    if item ~= nil then
                        v1 = (u2.store.getCurrentItem(a1)) == item
                    end

                    return v1
                end)
            end,
            v3
        ))
    )
    local isActiveFeed = a1

    if isActiveFeed then
        isActiveFeed = v4

        if isActiveFeed then
            isActiveFeed = false

            if v2 ~= nil then
                isActiveFeed = v2.isActiveFeed
            end
        end
    end

    local commentAction = if not FFlagMomentsFixOverlayRemountImpressions then
        React.useRef(false)
    else
        MomentImpressionMemory.useImpressionRef("commentAction")
    local v5 = {isActiveFeed, item}

    React.useEffect(
        function()
            -- Line: 48
            -- upvalues: commentAction (val), isActiveFeed (val), item (val), FFlagMomentsComments (upval)
            -- upvalues: FFlagMomentsCommentsCountAnalytics (upval), makeCommentCountFields (upval)
            -- upvalues: MomentsGetMomentsCommentsStore (upval), MomentsCommon (upval)
            -- upvalues: FFlagMomentsCommentsIxpEnabled (upval), FStringMomentsCommentsIxpLayer (upval)
            local current = commentAction.current
            commentAction.current = isActiveFeed

            if isActiveFeed and not current and item ~= nil and item.kind == "moment" then
                local recommendationMetadata = item.moment.recommendationMetadata
                local feedItemId = if recommendationMetadata == nil then
                    nil
                else
                    recommendationMetadata.feedItemId

                if FFlagMomentsComments and feedItemId ~= nil and feedItemId ~= "" then
                    local v1 = {}

                    if FFlagMomentsCommentsCountAnalytics then
                        v1 = makeCommentCountFields(MomentsGetMomentsCommentsStore(false).getCachedMomentComments(feedItemId).data(false))
                    end

                    v1.feedItemId = feedItemId
                    MomentsCommon.Analytics.fireAnalyticsEvent(MomentsCommon.Analytics.EventNames.MomentCommentActionButtonImpression, v1)
                end

                if FFlagMomentsCommentsIxpEnabled then
                    MomentsCommon.Utils.logMomentsLayerExposure(FStringMomentsCommentsIxpLayer)
                end
            end
        end,
        v5
    )
end