-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.ContextualInformation.ContextualPresence
-- Decompile time: 10.40 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local RoactAnalyticsCommonGameEvents = require(Parent.RoactServiceTags).RoactAnalyticsCommonGameEvents
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppPage = require(Parent.RobloxAppEnums).AppPage
local RoactUtils = require(Parent.RoactUtils)
local useEffectOnMount = RoactUtils.Hooks.useEffectOnMount
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useNavigation = require(Parent.Navigation).useNavigation
local OpenGameDetails = require(Parent.GameDetail).OpenGameDetails
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local Images = UIBlox.App.ImageSet.Images
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local getIconSize = UIBlox.App.ImageSet.getIconSize
local PlayerContext = UIBlox.App.Indicator.PlayerContext
local PresenceType = (require(ProfilePlatform.Rodux.Presence)).Enums.PresenceType
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local convertPresenceEnum = require(ProfilePlatform.Utils.convertPresenceEnum)
local FFlagProfilePlatformImproveGameDetailsAnalytics = require(Parent.SharedFlags).FFlagProfilePlatformImproveGameDetailsAnalytics
local useGetPresenceByUserId = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local u106 = (require(Parent.DataHydration)).Presence.PresenceStore.get()
local u107 = {lastLocation = "", universeId = "", placeId = "", userPresenceType = PresenceType.Offline}
local u109 = {skipFetch = true}
local u110 = {}
u110[Enums.PresenceTypes.Offline] = Images["component_assets/circle_26_stroke_3"]
u110[Enums.PresenceTypes.Online] = Images["component_assets/circle_16"]
u110[Enums.PresenceTypes.InGame] = Images["icons/menu/games_small"]
u110[Enums.PresenceTypes.InStudio] = Images["icons/logo/studiologo_small"]

return function(a1)
    -- Line: 65
    -- upvalues: useDispatch (val), useNavigation (val), useStyle (val), useProfileAnalyticsContext (val)
    -- upvalues: FFlagProfilePlatformImproveGameDetailsAnalytics (val), useRoactService (val)
    -- upvalues: RoactAnalyticsCommonGameEvents (val), React (val), useProfileWrapperContext (val)
    -- upvalues: useEffectOnMount (val), u106 (val), useGetPresenceByUserId (val), u109 (val), u107 (val)
    -- upvalues: convertPresenceEnum (val), EventNames (val), AppPage (val), OpenGameDetails (val)
    -- upvalues: useLocalization (val), Enums (val), TextKeys (val), u110 (val), getIconSize (val), IconSize (val)
    -- upvalues: PlayerContext (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u4 = useNavigation()
    local v1 = useStyle()
    local u8 = useProfileAnalyticsContext()
    local u13 = if not FFlagProfilePlatformImproveGameDetailsAnalytics then
        nil
    else
        useRoactService(RoactAnalyticsCommonGameEvents)
    local u17 = React.useRef(false)
    local profileId = useProfileWrapperContext().profileId

    useEffectOnMount(function() -- Line: 79; upvalues: u106 (upval), profileId (val)
        u106.RefreshPresenceByUserId((tostring(profileId)))
    end)

    local v2, u29 = useGetPresenceByUserId(profileId, u109)
    local u35 = if not v2 then a1.presenceInfoOverride or u107 else v2
    local v3 = {u35, u29, u8}

    React.useEffect(
        function()
            -- Line: 86
            -- upvalues: u17 (val), u29 (val), convertPresenceEnum (upval), u35 (ref), u8 (val), EventNames (upval)
            if u17.current then
                return
            end

            if u29 ~= "Ready" and u29 ~= "Failed" then
                return
            end

            u17.current = true
            local v1 = convertPresenceEnum(u35.userPresenceType, if not u35.universeId then nil else tonumber(u35.universeId))

            u8.fireAnalyticsEvent(
                EventNames.ProfilePresenceLoaded,
                {presenceType = v1, universeId = u35.universeId}
            )
        end,
        v3
    )

    local v4 = convertPresenceEnum(u35.userPresenceType, if not u35.universeId then nil else tonumber(u35.universeId))
    local lastLocation = u35.lastLocation
    local universeId = u35.universeId
    local v5 = {universeId, u4, u8}
    local v6 = React.useCallback(
        function()
            -- Line: 114
            -- upvalues: u8 (val), EventNames (upval), FFlagProfilePlatformImproveGameDetailsAnalytics (upval)
            -- upvalues: u13 (val), u35 (ref), AppPage (upval), profileId (val), u2 (val), OpenGameDetails (upval)
            -- upvalues: universeId (val), u4 (val)
            u8.fireAnalyticsEvent(EventNames.GameDetailsButton)

            if FFlagProfilePlatformImproveGameDetailsAnalytics then
                u13.reportOpenGameDetailFromProfileContext(u35.placeId, u35.universeId, AppPage.ProfilePlatform, profileId, "ProfilePlatformContextualPresence")
            end

            u2(
                OpenGameDetails(
                    universeId,
                    u4,
                    {mountAsFullView = true, showBackButton = true}
                )
            )
        end,
        v5
    )
    v5 = {}
    v5[Enums.PresenceTypes.Online] = TextKeys.Online
    v5[Enums.PresenceTypes.Offline] = TextKeys.Offline
    v5[Enums.PresenceTypes.InStudio] = TextKeys.InStudio
    local v7 = useLocalization(v5)
    v5 = nil
    local Color = nil
    local Transparency = nil
    local Online = nil
    local TextMuted = nil
    local v8 = nil
    local v9 = nil

    if u35 then
        if v4 == Enums.PresenceTypes.Online then
            v5 = u110[Enums.PresenceTypes.Online]
            Color = v1.Theme.OnlineStatus.Color
            Transparency = v1.Theme.OnlineStatus.Transparency
            Online = v7.Online
            TextMuted = v1.Theme.TextMuted
            v8 = 12
        elseif v4 == Enums.PresenceTypes.InGame then
            v5 = u110[Enums.PresenceTypes.InGame]
            Color = v1.Theme.IconEmphasis.Color
            Transparency = v1.Theme.IconEmphasis.Transparency
            Online = lastLocation
            TextMuted = v1.Theme.TextEmphasis
            v8 = getIconSize(IconSize.Small)
            v9 = v6
        elseif v4 ~= Enums.PresenceTypes.InStudio then
            v5 = u110[Enums.PresenceTypes.Offline]
            Color = v1.Theme.OfflineStatus.Color
            Transparency = v1.Theme.OfflineStatus.Transparency
            v8 = 12
            Online = v7.Offline
            TextMuted = v1.Theme.TextMuted
        else
            v5 = u110[Enums.PresenceTypes.InStudio]
            Color = v1.Theme.TextDefault.Color
            Transparency = v1.Theme.TextDefault.Transparency
            Online = v7.InStudio
            TextMuted = v1.Theme.TextMuted
            v8 = getIconSize(IconSize.Small)
        end
    end

    return (React.createElement(
        PlayerContext,
        {
            layoutOrder = 2,
            fontStyle = v1.Font.CaptionBody,
            icon = v5,
            iconColor = Color,
            iconSize = UDim2.fromOffset(v8, v8),
            iconTransparency = Transparency,
            text = Online,
            textColorStyle = TextMuted,
            onActivated = v9,
        }
    ))
end