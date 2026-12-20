-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.AvatarHeadshotComponent
-- Decompile time: 14.69 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local UserTile = require(Parent.UserTile).UserTile
local LayoutMode = require(Parent.UserTile).LayoutMode
local u24 = (require(Parent.FoundationImages)).Images["icons/actions/edit/copy"]
local Constants = require(ProfilePlatform.Common.Constants)
local Enums = require(ProfilePlatform.Common.Enums)
local useCurrentProfileFriendStatus = require(ProfilePlatform.Hooks.useCurrentProfileFriendStatus)
local convertToFoundationPresenceEnum = require(Parent.SocialCommon).Utils.convertToFoundationPresenceEnum
local useDynamicSizeMargin = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local useTokens = Foundation.Hooks.useTokens
local FFlagProfileInspectAvatarSlideIn = require(Parent.SharedFlags).FFlagProfileInspectAvatarSlideIn
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local Contexts = require(Parent.SocialLuaAnalytics).Analytics.Enums.Contexts
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local ProfileBottomSnackbar = require(ProfilePlatform.Components.ProfileBottomSnackbar.ProfileBottomSnackbar)
local FFlagEnableFontStylisticAlternativesOnSocialScreens = require(Parent.SharedFlags).FFlagEnableFontStylisticAlternativesOnSocialScreens
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local FFlagDisableCopyUsernameOnConsole = require(Parent.SharedFlags).FFlagDisableCopyUsernameOnConsole
local FFlagEnableUserRecentActivityEntryPoint = require(Parent.SharedFlags).FFlagEnableUserRecentActivityEntryPoint
local Responsive = require(Parent.Responsive)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local useNavigation = require(Parent.Navigation).useNavigation
local FFlagProfilePlatformUniformIdentityBadgeSize = require(Parent.SharedFlags).FFlagProfilePlatformUniformIdentityBadgeSize
local FFlagTrustedFriendStarEnabled = require(Parent.SharedFlags).FFlagTrustedFriendStarEnabled
local useIsRobloxSubscriber = (require(Parent.UserProfiles)).Hooks.useIsRobloxSubscriber
local getBuilderIconForCurrentPlatform = Foundation.Utility.getBuilderIconForCurrentPlatform

return function(a1)
    -- Line: 63
    -- upvalues: useTokens (val), FFlagTrustedFriendStarEnabled (val), useDynamicSizeMargin (val), useLocalUserId (val)
    -- upvalues: convertToFoundationPresenceEnum (val), FFlagEnableFontStylisticAlternativesOnSocialScreens (val)
    -- upvalues: useDispatch (val), useProfileAnalyticsContext (val), React (val), useLocalization (val), TextKeys (val)
    -- upvalues: getBuilderIconForCurrentPlatform (val), FFlagEnableBlackbirdCheck (val), useIsRobloxSubscriber (val)
    -- upvalues: FFlagDisableCopyUsernameOnConsole (val), Responsive (val)
    -- upvalues: FFlagEnableUserRecentActivityEntryPoint (val), useCurrentProfileFriendStatus (val), Enums (val)
    -- upvalues: useNavigation (val), AppPage (val), default (val), Contexts (val), EventNames (val)
    -- upvalues: SetCurrentToastMessage (val), u24 (val), FFlagProfileInspectAvatarSlideIn (val), Constants (val)
    -- upvalues: UserTile (val), FFlagProfilePlatformUniformIdentityBadgeSize (val), Foundation (val), LayoutMode (val)
    -- upvalues: ProfileBottomSnackbar (val)
    -- types: a1: table
    local v1, v2, v3, v4
    local v5 = useTokens()
    local u6 = FFlagTrustedFriendStarEnabled

    if u6 then
        u6 = a1.showInsignia == true
    end

    local v6, v7 = useDynamicSizeMargin()
    local v8 = useLocalUserId()
    local userId = a1.userId
    local v9 = if userId == tostring(v8) then
        nil
    else
        if a1.userPresenceType then convertToFoundationPresenceEnum(a1.userPresenceType) else nil
    local v10 = if not a1.username or a1.username == "" then
        ""
    else
        if not FFlagEnableFontStylisticAlternativesOnSocialScreens then
            "@" .. a1.username
        else
            ("<font features=\"zero, ss03\">@%*</font>"):format(a1.username)
    local u41 = useDispatch()
    local u45 = if not FFlagTrustedFriendStarEnabled then nil else useProfileAnalyticsContext()
    local v11 = nil
    local u55 = nil

    if FFlagTrustedFriendStarEnabled then
        local v12
        v12, v1 = React.useState(nil)
        v11 = v12
        u55 = v1
    end

    local u62 = useLocalization({
        usernameCopied = TextKeys.UsernameCopied,
        viewRecentActivity = TextKeys.ViewRecentActivity,
    })
    v1 = React.useMemo(
        function() -- Line: 93; upvalues: getBuilderIconForCurrentPlatform (upval)
            return getBuilderIconForCurrentPlatform()
        end,
        {}
    )
    local v13 = nil

    if FFlagEnableBlackbirdCheck then
        v13 = useIsRobloxSubscriber(userId)
    end

    local u89 = if not FFlagDisableCopyUsernameOnConsole then
        false
    else
        Responsive.usePreferredInput() == Responsive.Input.Directional
    local v14 = if not FFlagEnableUserRecentActivityEntryPoint then nil else useCurrentProfileFriendStatus()
    local v15 = if not FFlagEnableUserRecentActivityEntryPoint then
        false
    else
        v4 or v14 == Enums.FriendStatus.Friends
    local u117 = if not FFlagEnableUserRecentActivityEntryPoint then nil else useNavigation()

    if not FFlagEnableUserRecentActivityEntryPoint then
        v2 = nil
    else
        local useCallback = React.useCallback
        v3 = {u117, a1.userId, a1.primaryName}
        v2 = useCallback(
            function() -- Line: 115; upvalues: u117 (val), AppPage (upval), a1 (val)
                u117.navigate(
                    AppPage.UserRecentActivity,
                    {userId = a1.userId, primaryName = a1.primaryName}
                )
            end,
            v3
        )
    end

    local u197 = React.useCallback(function()
        -- Line: 123
        -- upvalues: default (upval), Contexts (upval), a1 (val), FFlagTrustedFriendStarEnabled (upval), u6 (val)
        -- upvalues: u45 (val), EventNames (upval), u55 (ref), u41 (val), SetCurrentToastMessage (upval), u62 (val)
        -- upvalues: u24 (upval)
        default:setClipboardText({context = Contexts.ProfileCard, text = a1.username})

        if FFlagTrustedFriendStarEnabled and u6 then
            u45.fireAnalyticsEvent(EventNames.UsernameCopied)
            u55(os.clock())

            return
        end

        u41(
            SetCurrentToastMessage({isLocalized = true, toastMessage = u62.usernameCopied, toastIcon = u24})
        )
    end)
    v3 = if not FFlagTrustedFriendStarEnabled then
        nil
    else
        React.useCallback(
            function() -- Line: 141; upvalues: u55 (ref)
                u55(nil)
            end,
            {}
        )
    local openAboutDetailsSheet = a1.openAboutDetailsSheet
    local v16 = if not u6 then
        nil
    else
        if not openAboutDetailsSheet then
            nil
        else
            function() -- Line: 148; upvalues: u89 (val), a1 (val), u197 (val), openAboutDetailsSheet (val)
                if not u89 and a1.username and a1.username ~= "" then
                    u197()
                end

                openAboutDetailsSheet()
            end
    local v17 = FFlagProfileInspectAvatarSlideIn and a1.groupTransparency ~= nil
    local createElement = React.createElement
    local v18 = {Size = UDim2.new(1, 0, 0, Constants.AVATAR_HEADSHOT_HEIGHT)}
    v18.Position = UDim2.new(0, 0, 0, -(Constants.AVATAR_HEADSHOT_HEIGHT / 2) - v5.Gap.Large)
    v18.LayoutOrder = a1.layoutOrder
    v18.BackgroundTransparency = 1
    v18.GroupTransparency = if not v17 then nil else a1.groupTransparency
    v18[React.Change.AbsoluteSize] = v7
    local v19 = {
        UIPadding = React.createElement(
            "UIPadding",
            {PaddingLeft = UDim.new(0, v6), PaddingRight = UDim.new(0, v6)}
        ),
    }
    local createElement_3 = React.createElement
    local v20 = {
        layoutOrder = 1,
        trustedConnectionIndicatorEnabled = true,
        userId = a1.userId,
        title = a1.primaryName,
        isVerified = a1.isVerified,
        isPremium = a1.isPremium,
        isRobloxAdmin = a1.isRobloxAdmin,
    }
    v20.badgeSize = if FFlagProfilePlatformUniformIdentityBadgeSize then
        Foundation.Enums.IconSize.Medium
    else
        if not u6 then nil else Foundation.Enums.IconSize.Medium
    v20.subtitle = v10
    v20.contextualInfo = a1.platformName
    v20.contextualInfoIcon = v1
    v20.layoutMode = LayoutMode.wide
    v20.userPresenceType = v9
    v20.titleStyle = v5.Typography.HeadingSmall
    v20.subtitleStyle = v5.Typography.BodyMedium
    v20.onSubtitleClicked = if not u89 then u197 else nil
    v20.isRobloxSubscriber = if not FFlagEnableBlackbirdCheck then nil else v13
    v20.extraInfo = if not v15 then nil else u62.viewRecentActivity
    v20.onExtraInfoClicked = if not v15 then nil else v2
    v20.showInsignia = if not u6 then nil else true
    v20.showTrustedLabel = if not u6 then nil else false
    v20.onTitleStackActivated = v16
    v19.UserTile = createElement_3(UserTile, v20)
    v19.UsernameCopiedSnackbar = if not FFlagTrustedFriendStarEnabled or v11 == nil then
        nil
    else
        React.createElement(
            ProfileBottomSnackbar,
            {titleText = u62.usernameCopied, shownAt = v11, onClose = v3}
        )

    return (createElement(if not v17 then "Frame" else "CanvasGroup", v18, v19))
end