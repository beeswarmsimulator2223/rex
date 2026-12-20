-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfilePlatformPage.ProfilePlatformPageContainer
-- Decompile time: 30.51 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local getDeepValue = require(ProfilePlatform.Utils.getDeepValue)
local Navigation = require(Parent.Navigation)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local SharedFlags = require(Parent.SharedFlags)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local SocialStopwatch = require(Parent.SocialStopwatch)
local Cryo = require(Parent.Cryo)
local checkQrSession = require(ProfilePlatform.Networking.checkQrSession)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEffectOnMount = RoactUtils.Hooks.useEffectOnMount
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useSignalState = require(Parent.SignalsReact).useSignalState
local ProfileRefreshSignal = require(Parent.ProfilePlatformCommon).Signals.ProfileRefreshSignal
local parseComponentsFromJson = require(ProfilePlatform.Components.ProfilePlatformPage.parseComponentsFromJson)
local useAvailableComponents = require(ProfilePlatform.Hooks.useAvailableComponents)
local useProfileJson = require(ProfilePlatform.Hooks.useProfileJson)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useIsMeTab = require(ProfilePlatform.Hooks.useIsMeTab)
local ProfilePlatformEventReceiver = require(script.Parent.ProfilePlatformEventReceiver)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local Enums = require(ProfilePlatform.Common.Enums)
local getFriendStatusFromProfileResponse = require(script.Parent.getFriendStatusFromProfileResponse)
local getIsTrustedConnectionsStatusFromProfileResponse = require(script.Parent.getIsTrustedConnectionsStatusFromProfileResponse)
local refreshProfilePlatformActionInfo = require(ProfilePlatform.Networking.refreshProfilePlatformActionInfo)
local useActionsComponentRequest = require(ProfilePlatform.Hooks.useActionsComponentRequest)
local LoadingStages = SocialLuaAnalytics.Analytics.Enums.LoadingStages
local LoadingStagesExtension = require(ProfilePlatform.Analytics.LoadingStagesExtension)
local FFlagProfilePlatformEnableVR = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableVR)
local FFlagProfilePlatformEnableLazyLoadingComponents = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableLazyLoadingComponents)
local FFlagProfilePlatformRefreshActionsRespectPolicies = require(ProfilePlatform.Flags.FFlagProfilePlatformRefreshActionsRespectPolicies)
local FFlagProfilePlatformEnableMoments = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableMoments)
local FFlagProfilePlatformTrustedConnectionsMVP = SharedFlags.FFlagProfilePlatformTrustedConnectionsMVP
local FFlagAXEnableProfileTab = SharedFlags.FFlagAXEnableProfileTab
local FFlagJoinUserCTAsIxpEnabled = SharedFlags.FFlagJoinUserCTAsIxpEnabled
local FStringJoinUserCTAsIxpLayer = SharedFlags.FStringJoinUserCTAsIxpLayer
local IXPServiceWrapper = if not FFlagJoinUserCTAsIxpEnabled then
    nil
else
    require(Parent.IXPServiceWrapper).IXPServiceWrapper
local u149 = game:DefineFastString("SocialProfilePeekViewLayer", "Social.ProfilePeekView")
local u155 = game:DefineFastString("SocialProfilePeekViewSecondaryLayer", "Social.ProfilePeekView.Secondary")
local u161 = game:DefineFastString("SocialSelfProfileViewLayer", "Social.SelfProfileView")
local IXPService = game:GetService("IXPService")
local u172 = game:DefineFastFlag("EnableSocialProfilePeekViewExposureEvents", false)
local u178 = game:DefineFastFlag("ProfilePlatformEnableRefreshSignal", false)
local u184 = game:DefineFastFlag("ProfilePlatformEnableSessionization", false)
local SessionService = if not u184 then nil else game:GetService("SessionService")
local SessionType = if not u184 then nil else require(Parent.RobloxAppSessionization).SessionType
local AvatarModelPrefetch = require(Parent.EditProfileBackground).AvatarModelPrefetch
local ProfilePlatformPage = require(script.Parent.ProfilePlatformPage)
local getProfilePlatform = require(ProfilePlatform.Networking.getProfilePlatform)

return function()
    -- Line: 72
    -- upvalues: React (val), useProfileWrapperContext (val), useProfileAnalyticsContext (val)
    -- upvalues: FFlagAXEnableProfileTab (val), useIsMeTab (val), useLocalUserId (val), useDispatch (val)
    -- upvalues: FFlagProfilePlatformTrustedConnectionsMVP (val), Navigation (val), useProfileJson (val)
    -- upvalues: useAvailableComponents (val), FFlagProfilePlatformRefreshActionsRespectPolicies (val)
    -- upvalues: useActionsComponentRequest (val), SocialStopwatch (val), EventNames (val), LoadingStages (val)
    -- upvalues: getProfilePlatform (val), FFlagProfilePlatformEnableLazyLoadingComponents (val)
    -- upvalues: FFlagProfilePlatformEnableVR (val), getDeepValue (val), Enums (val)
    -- upvalues: getFriendStatusFromProfileResponse (val), getIsTrustedConnectionsStatusFromProfileResponse (val)
    -- upvalues: checkQrSession (val), RobloxAppEnums (val), refreshProfilePlatformActionInfo (val)
    -- upvalues: LoadingStagesExtension (val), useEffectOnMount (val), AvatarModelPrefetch (val), u178 (val)
    -- upvalues: useSignalState (val), ProfileRefreshSignal (val), u172 (val), IXPService (val), u149 (val), u155 (val)
    -- upvalues: u161 (val), FFlagJoinUserCTAsIxpEnabled (val), IXPServiceWrapper (val)
    -- upvalues: FStringJoinUserCTAsIxpLayer (val), u184 (val), SessionService (val), SessionType (val)
    -- upvalues: FFlagProfilePlatformEnableMoments (val), Cryo (val), parseComponentsFromJson (val)
    -- upvalues: ProfilePlatformEventReceiver (val), ProfilePlatformPage (val)
    local v1
    local v2, u4 = React.useState(true)
    local u6 = useProfileWrapperContext()
    local u8 = useProfileAnalyticsContext()
    local profileId = u6.profileId
    local profileType = u6.profileType
    local u14 = if not FFlagAXEnableProfileTab then nil else useIsMeTab()
    local v3 = useLocalUserId()
    local u25 = (tostring(profileId)) == tostring(v3)
    local u27 = useDispatch()
    local u32 = if not FFlagProfilePlatformTrustedConnectionsMVP then nil else Navigation.useNavigation()
    local u34 = useProfileJson()
    local u36 = useAvailableComponents()
    local u40 = if not FFlagProfilePlatformRefreshActionsRespectPolicies then
        nil
    else
        useActionsComponentRequest()
    local u44 = React.useRef(0)

    local function u45(a1)
        -- Line: 97
        -- upvalues: SocialStopwatch (upval), u8 (val), EventNames (upval), LoadingStages (upval), u27 (val)
        -- upvalues: getProfilePlatform (upval), profileId (val), profileType (val), u36 (val)
        -- upvalues: FFlagProfilePlatformEnableLazyLoadingComponents (upval), u4 (val)
        -- upvalues: FFlagProfilePlatformEnableVR (upval), getDeepValue (upval), Enums (upval)
        -- upvalues: FFlagProfilePlatformTrustedConnectionsMVP (upval), getFriendStatusFromProfileResponse (upval)
        -- upvalues: getIsTrustedConnectionsStatusFromProfileResponse (upval), u6 (val), checkQrSession (upval)
        -- upvalues: u32 (val), RobloxAppEnums (upval), refreshProfilePlatformActionInfo (upval), u40 (val)
        -- upvalues: LoadingStagesExtension (upval)
        -- types: a1: number?
        local u7 = SocialStopwatch.Stopwatch.get(SocialStopwatch.Events.ProfileOpened)
        u8.fireAnalyticsEvent(
            EventNames.ProfileLoadingStage,
            {
                isProfilePlatform = true,
                statValue = if not u7 then nil else u7.timeElapsed,
                status = LoadingStages.Fetching,
            }
        )

        ;((u27(
            (getProfilePlatform.API({
                includeComponentOrdering = true,
                profileId = profileId,
                profileType = profileType,
                components = u36,
                onlyEssentialComponents = if not FFlagProfilePlatformEnableLazyLoadingComponents then nil else true,
            }))
        )):andThen(function(a1_2)
            -- Line: 113
            -- upvalues: FFlagProfilePlatformEnableLazyLoadingComponents (upval), u4 (upval)
            -- upvalues: FFlagProfilePlatformEnableVR (upval), a1 (val), u8 (upval), EventNames (upval)
            -- upvalues: getDeepValue (upval), Enums (upval), FFlagProfilePlatformTrustedConnectionsMVP (upval)
            -- upvalues: getFriendStatusFromProfileResponse (upval)
            -- upvalues: getIsTrustedConnectionsStatusFromProfileResponse (upval), u6 (upval), u27 (upval)
            -- upvalues: checkQrSession (upval), profileId (upval), u32 (upval), RobloxAppEnums (upval)
            -- upvalues: refreshProfilePlatformActionInfo (upval), u40 (upval)
            if FFlagProfilePlatformEnableLazyLoadingComponents then
                u4(false)
            end

            if FFlagProfilePlatformEnableVR and a1 > 1 then
                u8.fireAnalyticsEvent(
                    EventNames.ProfilePlatformPageReloaded,
                    {reloadCount = a1}
                )
                return
            end

            local v1 = getDeepValue(a1_2, (("responseBody.components.%*.buttons"):format(Enums.Components.Actions)))
            local type = if not v1 then nil else if not v1[1] then nil else v1[1].type

            if FFlagProfilePlatformTrustedConnectionsMVP
                and (getFriendStatusFromProfileResponse(a1_2)) == Enums.FriendStatus.Friends
                and not getIsTrustedConnectionsStatusFromProfileResponse(a1_2)
                and u6.sourceInfo.source == Enums.Sources.QrCode then
                local v2 = profileId
                ;(u27((checkQrSession.API(v2)))):andThen(function(a1)
                    -- Line: 135
                    -- upvalues: u32 (upval), RobloxAppEnums (upval), profileId (upval), u27 (upval)
                    -- upvalues: refreshProfilePlatformActionInfo (upval), u40 (upval)
                    if a1.responseBody == true then
                        u32.push(
                            RobloxAppEnums.AppPage.TrustedContactsModal,
                            {
                                props = {
                                    sentFromQrCode = true,
                                    userId = profileId,
                                    onRequestSent = function()
                                        -- Line: 141
                                        -- upvalues: u27 (upval), refreshProfilePlatformActionInfo (upval)
                                        -- upvalues: profileId (upval), u40 (upval)
                                        return u27(refreshProfilePlatformActionInfo(profileId, u40))
                                    end,
                                },
                            }
                        )
                    end
                end)
            end

            u8.fireAnalyticsEvent(
                EventNames.ProfilePageLoadedWithData,
                {
                    friendStatus = getFriendStatusFromProfileResponse(a1_2),
                    absolutePosition = u6.sourceInfo.homepageCarouselAbsolutePosition,
                    isHomePageCarousel = u6.sourceInfo.source == Enums.Sources.HomepageFriendsCarousel,
                    source = u6.sourceInfo.source,
                    isRecommendation = u6.sourceInfo.isRecommendation,
                    u6.sourceInfo.recommendationContextType,
                    recommendationRank = u6.sourceInfo.recommendationRank,
                    recommendationSessionId = u6.sourceInfo.recommendationSessionId,
                    shareLinkId = u6.sourceInfo.shareLinkId,
                    primaryAction = type,
                }
            )
        end)):catch(function(a1)
            -- Line: 167
            -- upvalues: u8 (upval), EventNames (upval), u7 (val), LoadingStages (upval)
            u8.fireAnalyticsEvent(
                EventNames.ProfileLoadingStage,
                {
                    isProfilePlatform = true,
                    statValue = if not u7 then nil else u7.timeElapsed,
                    status = LoadingStages.Failed,
                }
            )
        end)

        if FFlagProfilePlatformEnableLazyLoadingComponents then
            ((u27(
                (getProfilePlatform.API({
                    includeComponentOrdering = true,
                    onlyEssentialComponents = false,
                    profileId = profileId,
                    profileType = profileType,
                    components = u36,
                }))
            )):andThen(function(a1)
                -- Line: 183
                -- upvalues: u8 (upval), EventNames (upval), u7 (val), LoadingStagesExtension (upval)
                u8.fireAnalyticsEvent(
                    EventNames.ProfileLoadingStage,
                    {
                        isProfilePlatform = true,
                        statValue = if not u7 then nil else u7.timeElapsed,
                        status = LoadingStagesExtension.LazyLoaded,
                    }
                )
            end)):catch(function(a1)
                -- Line: 190
                -- upvalues: u8 (upval), EventNames (upval), u7 (val), LoadingStages (upval)
                u8.fireAnalyticsEvent(
                    EventNames.ProfileLoadingStage,
                    {
                        isProfilePlatform = true,
                        statValue = if not u7 then nil else u7.timeElapsed,
                        status = LoadingStages.Failed,
                    }
                )
            end)
        end
    end

    useEffectOnMount(function()
        -- Line: 199
        -- upvalues: profileType (val), Enums (upval), profileId (val), AvatarModelPrefetch (upval)
        if profileType ~= Enums.ProfileTypes.User then
            return
        end

        local v1 = tonumber(profileId)

        if v1 then
            AvatarModelPrefetch.prefetch(v1)
        end
    end)

    if u178 then
        local u78 = useSignalState(ProfileRefreshSignal.getProfileRefreshSignal)
        local u82 = React.useRef(0)
        v1 = {u78, u25, profileId, u45}

        React.useEffect(
            function() -- Line: 213; upvalues: u25 (val), u78 (val), u82 (val), u45 (val)
                if u25 and u82.current < u78 then
                    u82.current = u78
                    u45()
                end
            end,
            v1
        )
    end

    if not FFlagProfilePlatformEnableVR then
        useEffectOnMount(function() -- Line: 228; upvalues: u45 (val)
            u45()
        end)
    else
        local v4 = {u36}
        React.useEffect(
            function() -- Line: 222; upvalues: u44 (val), u45 (val)
                local v1 = u44.current + 1
                u44.current = v1

                u45(v1)
            end,
            v4
        )
    end

    React.useEffect(
        function() -- Line: 233; upvalues: SocialStopwatch (upval), u8 (val), EventNames (upval)
            return function() -- Line: 234; upvalues: SocialStopwatch (upval), u8 (upval), EventNames (upval)
                SocialStopwatch.Stopwatch.stop(SocialStopwatch.Events.ProfileOpened)
                u8.fireAnalyticsEvent(EventNames.ProfileClosed)
            end
        end,
        {}
    )

    if u172 then
        useEffectOnMount(function()
            -- Line: 242
            -- upvalues: IXPService (upval), u149 (upval), u155 (upval), u25 (val), u161 (upval)
            IXPService:LogFlagLinkedUserLayerExposure(u149)
            IXPService:LogFlagLinkedUserLayerExposure(u155)

            if u25 then
                IXPService:LogFlagLinkedUserLayerExposure(u161)
            end
        end)
    end

    if FFlagJoinUserCTAsIxpEnabled then
        useEffectOnMount(function()
            -- Line: 252
            -- upvalues: profileType (val), Enums (upval), u25 (val), IXPServiceWrapper (upval)
            -- upvalues: FStringJoinUserCTAsIxpLayer (upval)
            if profileType == Enums.ProfileTypes.User and not u25 then
                IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringJoinUserCTAsIxpLayer)
            end
        end)
    end

    if u184 then
        React.useEffect(
            function() -- Line: 260; upvalues: SessionService (upval), SessionType (upval), u6 (val)
                local u0 = nil

                if not SessionService:SessionExists(SessionType.StructuralIdentifier.ProfilePlatformPage) then
                    SessionService:SetSession(SessionType.StructuralIdentifier.Level2a, SessionType.StructuralIdentifier.ProfilePlatformPage, SessionType.StructuralIdentifier.ProfilePlatformPage)
                else
                    u0 = SessionService:GetMetadata(SessionType.StructuralIdentifier.ProfilePlatformPage, SessionType.Metadata.ProfilePlatformPage.ProfileSessionId)
                end

                SessionService:SetMetadata(SessionType.StructuralIdentifier.ProfilePlatformPage, SessionType.Metadata.ProfilePlatformPage.ProfileSessionId, u6.profileSessionId)

                return function() -- Line: 280; upvalues: u0 (ref), SessionService (upval), SessionType (upval)
                    if u0 == nil then
                        SessionService:RemoveSession(SessionType.StructuralIdentifier.ProfilePlatformPage)
                        return
                    end

                    local v1 = u0
                    SessionService:SetMetadata(SessionType.StructuralIdentifier.ProfilePlatformPage, SessionType.Metadata.ProfilePlatformPage.ProfileSessionId, v1)
                end
            end,
            {}
        )
    end

    local source = if not FFlagProfilePlatformEnableMoments then nil else u6.sourceInfo.source
    local useMemo = React.useMemo
    local v5 = {
        u34.components,
        u34.componentOrdering,
        source,
        if not FFlagAXEnableProfileTab then nil else u14,
        profileType,
    }
    local v6 = useMemo(
        function()
            -- Line: 296
            -- upvalues: Cryo (upval), parseComponentsFromJson (upval), u34 (val), profileType (val), source (val)
            -- upvalues: FFlagAXEnableProfileTab (upval), u14 (val), React (upval), ProfilePlatformEventReceiver (upval)
            return Cryo.Dictionary.union(
                parseComponentsFromJson(u34.components, u34.componentOrdering, profileType, source, if not FFlagAXEnableProfileTab then nil else u14),
                {
                    ProfilePlatformEventReceiver = React.createElement(ProfilePlatformEventReceiver),
                }
            )
        end,
        v5
    )
    local createElement = React.createElement
    v1 = {}
    v1.children = if not FFlagProfilePlatformEnableLazyLoadingComponents then
        v6
    else
        if not v2 then v6 else {}

    return createElement(ProfilePlatformPage, v1)
end