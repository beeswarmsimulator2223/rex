-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Moments.MomentsCarouselContainer
-- Decompile time: 10.76 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Navigation = require(Parent.Navigation)
local NavigationRodux = require(Parent.NavigationRodux)
local RoactUtils = require(Parent.RoactUtils)
local SharedFlags = require(Parent.SharedFlags)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local MomentsCommon = require(Parent.MomentsCommon)
local MomentsCarousel = require(script.Parent.MomentsCarousel)
local useUserMoments = require(ProfilePlatform.Hooks.useUserMoments)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local Enums = require(ProfilePlatform.Common.Enums)
local makeProfileTileFields = require(ProfilePlatform.Analytics.makeProfileTileFields)
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent
local EventNames_2 = MomentsCommon.Analytics.EventNames
local useNavigation = Navigation.useNavigation
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local FFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local FFlagProfileMomentsFeedRootRoute = SharedFlags.FFlagProfileMomentsFeedRootRoute
local FFlagEnableArgus = SharedFlags.FFlagEnableArgus
local FFlagProfileRenderAvatarMoments = SharedFlags.FFlagProfileRenderAvatarMoments
local FFlagProfileMomentsLoadFailureAnalytics = require(ProfilePlatform.Flags.FFlagProfileMomentsLoadFailureAnalytics)
local u78 = FFlagProfileMomentsFeedRootRoute

if u78 then
    u78 = FFlagEnableArgus

    if u78 then
        u78 = FFlagProfileRenderAvatarMoments
    end
end

local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local u90 = FFlagProfileMomentsFeedRootRoute or FFlagProfileRenderAvatarMoments

return function(a1)
    -- Line: 48
    -- upvalues: useProfileWrapperContext (val), useProfileAnalyticsContext (val), useNavigation (val), u90 (val)
    -- upvalues: useDispatch (val), useUserMoments (val), FFlagProfileMomentsLoadFailureAnalytics (val), React (val)
    -- upvalues: fireAnalyticsEvent (val), EventNames_2 (val), EventNames (val), Enums (val)
    -- upvalues: makeProfileTileFields (val), FFlagMomentsOptimisticProfilePending (val), u78 (val), AppPage (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val), MomentsCarousel (val)
    -- types: a1: table
    local v1
    local v2 = useProfileWrapperContext()
    local u4 = useProfileAnalyticsContext()
    local u6 = useNavigation()
    local u11 = nil

    if u90 then
        u11 = useDispatch()
    end

    local profileId = v2.profileId
    local u16 = useUserMoments(profileId)
    local moments = u16.moments

    if FFlagProfileMomentsLoadFailureAnalytics then
        local useEffect = React.useEffect
        v1 = {u16.hasFailed, profileId}

        useEffect(
            function()
                -- Line: 63
                -- upvalues: u16 (val), profileId (val), fireAnalyticsEvent (upval), EventNames_2 (upval)
                if u16.hasFailed and profileId ~= nil then
                    fireAnalyticsEvent(
                        EventNames_2.ProfileLoadFailed,
                        {userId = profileId}
                    )
                end
            end,
            v1
        )
    end

    v1 = {u4, u6, profileId}
    local v3 = React.useCallback(
        function() -- Line: 72; upvalues: u4 (val), EventNames (upval), u6 (val), Enums (upval), profileId (val)
            u4.fireAnalyticsEvent(EventNames.MomentsSeeAll)

            u6.navigate(
                Enums.Screens.MomentsAll,
                {extraProps = {profileId = profileId}}
            )
        end,
        v1
    )
    local v4 = {u4, u6, u11, profileId, moments}
    local v5 = React.useCallback(
        function(a1)
            -- Line: 81
            -- upvalues: moments (val), profileId (val), makeProfileTileFields (upval), fireAnalyticsEvent (upval)
            -- upvalues: EventNames_2 (upval), FFlagMomentsOptimisticProfilePending (upval), u90 (upval), u78 (upval)
            -- upvalues: AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u11 (ref)
            -- upvalues: NavigateDown (upval), u6 (val), Enums (upval)
            -- types: a1: number
            local v1
            local v2 = moments[a1]

            if v2 and profileId then
                v1 = makeProfileTileFields.makeProfileTileInteractionFields(v2, profileId, "carousel", a1)

                if v1 then
                    fireAnalyticsEvent(EventNames_2.ProfileMomentSelected, v1)
                end
            end

            v1 = {}
            v1.targetUserId = tonumber(profileId) or 0
            v1.initialIndex = a1
            v1.initialMomentId = if not FFlagMomentsOptimisticProfilePending then
                nil
            else
                if v2 == nil then nil else v2.momentId

            if not u90 then
                u6.navigate(
                    Enums.Screens.MomentsFeed,
                    {extraProps = v1}
                )
                return
            end

            local v3 = {}
            local MomentsImmersive = if not u78 then
                AppPage.ProfileMomentsFeed
            else
                AppPage.MomentsImmersive
            v3.name = MomentsImmersive
            v3.extraProps = v1

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v3))
                return
            end

            u11(NavigateDown(v3))
        end,
        v4
    )
    local v6 = {profileId, moments}
    v1 = React.useCallback(
        function(a1)
            -- Line: 116
            -- upvalues: moments (val), profileId (val), makeProfileTileFields (upval), fireAnalyticsEvent (upval)
            -- upvalues: EventNames_2 (upval)
            -- types: a1: number
            local v1 = moments[a1]

            if v1 and profileId and v1.recommendationMetadata then
                local v2 = makeProfileTileFields.makeProfileTileImpressionFields(v1, profileId, "carousel", a1)

                if v2 then
                    fireAnalyticsEvent(EventNames_2.ProfileMomentTileImpression, v2)
                end
            end
        end,
        v6
    )

    if #moments == 0 then
        return React.None
    end

    return (React.createElement(
        MomentsCarousel,
        {
            layoutOrder = a1.layoutOrder,
            moments = moments,
            onActivateHeader = v3,
            onSelectMoment = v5,
            onTileImpression = v1,
        }
    ))
end