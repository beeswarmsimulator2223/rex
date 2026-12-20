-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.ExperienceDetailsSheet.Join.useJoinExperience
-- Decompile time: 11.64 ms

local HttpService = game:GetService("HttpService")
local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local GameLaunch = require(Parent.GameLaunch)
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local LaunchGame = GameLaunch.LaunchGame
local useLocalization = Localization.Hooks.useLocalization
local Analytics = MomentsCommon.Analytics
local EventNames = Analytics.EventNames
local fireAnalyticsEvent = Analytics.fireAnalyticsEvent
local Constants = require(Moments.Constants)
local Constants_2 = require(Moments.ExperienceDetailsSheet.Constants)

require(Moments.ExperienceDetailsSheet.Types)

local emitRecommendationAction = require(Moments.Analytics.emitRecommendationAction)
local MomentsFeedType = require(Moments.Enums.MomentsFeedType)
local useMomentsSession = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession
local GetMomentsPreferencesStore = require(Moments.Stores.GetMomentsPreferencesStore)
local sessionUtil = require(Moments.Analytics.sessionUtil)
local GetToastStore = require(Moments.Stores.GetToastStore)
local listenForTeleportFailure = require(script.Parent.listenForTeleportFailure)
local FFlagMomentsPlayEvent = require(Moments.Flags.FFlagMomentsPlayEvent)
local FFlagMomentsRecommendationFeedType = require(Moments.Flags.FFlagMomentsRecommendationFeedType)
local FFlagMomentsShowIarcRating = require(Moments.Flags.FFlagMomentsShowIarcRating)
local FFlagGameJoinRatingContextParams = (require(Parent.SharedFlags)).FFlagGameJoinRatingContextParams
local u87 = {joining = Constants_2.LocalizationKeys.joining}

local function getFeedType(a1) -- Line: 55; upvalues: Analytics (val), MomentsFeedType (val); types: a1: string?
    if a1 == Analytics.RecommendationSource.Following then
        return MomentsFeedType.Following
    end

    if a1 == Analytics.RecommendationSource.Trending then
        return MomentsFeedType.Trending
    end

    return nil
end

return function()
    -- Line: 65
    -- upvalues: useLocalization (val), u87 (val), useMomentsSession (val), React (val)
    -- upvalues: GetMomentsPreferencesStore (val), fireAnalyticsEvent (val), EventNames (val), Analytics (val)
    -- upvalues: FFlagMomentsRecommendationFeedType (val), HttpService (val), emitRecommendationAction (val)
    -- upvalues: Constants (val), MomentsFeedType (val), GetToastStore (val), sessionUtil (val)
    -- upvalues: FFlagMomentsPlayEvent (val), Moments (val), listenForTeleportFailure (val), LaunchGame (val)
    -- upvalues: Constants_2 (val), FFlagMomentsShowIarcRating (val), FFlagGameJoinRatingContextParams (val)
    local u2 = useLocalization(u87)
    local u4 = useMomentsSession()
    local u8 = React.useRef(nil)

    React.useEffect(
        function() -- Line: 77; upvalues: u8 (val)
            return function() -- Line: 78; upvalues: u8 (upval)
                if u8.current ~= nil then
                    u8.current()

                    u8.current = nil
                end
            end
        end,
        {}
    )

    return React.useCallback(
        function(a1, a2, a3)
            -- Line: 86
            -- upvalues: GetMomentsPreferencesStore (upval), u8 (val), u4 (val), fireAnalyticsEvent (upval)
            -- upvalues: EventNames (upval), Analytics (upval), FFlagMomentsRecommendationFeedType (upval)
            -- upvalues: HttpService (upval), emitRecommendationAction (upval), Constants (upval)
            -- upvalues: MomentsFeedType (upval), GetToastStore (upval), u2 (val), sessionUtil (upval)
            -- upvalues: FFlagMomentsPlayEvent (upval), Moments (upval), listenForTeleportFailure (upval)
            -- upvalues: LaunchGame (upval), Constants_2 (upval), FFlagMomentsShowIarcRating (upval)
            -- upvalues: FFlagGameJoinRatingContextParams (upval)
            -- types: a2: number?, a3: string?
            local v1, v2, v3
            local u5 = GetMomentsPreferencesStore(false)

            if u8.current ~= nil then
                u8.current()

                u8.current = nil
            end

            u5.setTeleporting(true)

            local placeId = a2 or a1.placeId
            local v4 = u4.getMomentsSessionId(false)
            local v5 = a1.feedItemId or ""
            local v6 = a1.tracingId or ""

            if a1.feedItemId == nil or a1.feedItemId == "" then
                v2 = if a1.feedItemId ~= nil then "empty" else "nil"
                Analytics.reportMomentSkip(
                    "feed_action",
                    v2,
                    {action = "join"}
                )
            else
                fireAnalyticsEvent(
                    EventNames.FeedExperienceJoinAttempted,
                    {
                        feedItemId = a1.feedItemId,
                        feedSessionId = v6,
                        placeId = tostring(a1.placeId),
                        universeId = tostring(a1.universeId),
                        destinationPlaceId = tostring(placeId),
                    }
                )
            end

            if FFlagMomentsRecommendationFeedType
                or a1.recommendationSource ~= Analytics.RecommendationSource.Following then
                local Following
                v3 = emitRecommendationAction
                v1 = {
                    itemId = v5,
                    tracingId = v6,
                    momentsSessionId = v4,
                    actionType = Constants.RecommendationActionType.Play,
                    destinationPlaceId = placeId,
                    contentType = a1.contentType,
                }

                if not FFlagMomentsRecommendationFeedType then
                    Following = nil
                else
                    local recommendationSource = a1.recommendationSource
                    Following = if recommendationSource ~= Analytics.RecommendationSource.Following then
                        if recommendationSource ~= Analytics.RecommendationSource.Trending then
                            nil
                        else
                            MomentsFeedType.Trending
                    else
                        MomentsFeedType.Following
                end

                v1.feedType = Following
                v2 = v3(v1)
            else
                v2 = HttpService:GenerateGUID(false)
            end

            ;(GetToastStore(false)).triggerToast({text = "", title = u2.joining})

            if v2 then
                sessionUtil.setPlayIntent(v2)
            end

            if FFlagMomentsPlayEvent
                and v2 ~= nil
                and a1.feedItemId ~= nil
                and a1.feedItemId ~= "" then
                local makeMomentsPlayFields = require(Moments.Analytics.makeMomentsPlayFields)
                fireAnalyticsEvent(
                    EventNames.MomentsPlayEvent,
                    makeMomentsPlayFields({
                        feedItemId = a1.feedItemId,
                        momentsPlayIntentId = v2,
                        viewId = a3,
                        clientEventTimestampMs = DateTime.now().UnixTimestampMillis,
                    })
                )
            end

            u8.current = listenForTeleportFailure(function() -- Line: 171; upvalues: u8 (upval), u5 (val)
                u8.current = nil
                u5.setTeleporting(false)
            end)
            v3 = LaunchGame
            v1 = tostring(placeId)
            local JoinReferralPage = Constants_2.JoinReferralPage
            local v7 = {moments_play_intent_id = v2}
            v7.universeId = if not FFlagMomentsShowIarcRating then
                nil
            else
                if not FFlagGameJoinRatingContextParams then
                    nil
                else
                    if not (0 < a1.universeId) then nil else a1.universeId

            v3(v1, JoinReferralPage, v7, nil, Constants_2.JoinLaunchSource)
        end,
        {u2.joining, u4}
    )
end