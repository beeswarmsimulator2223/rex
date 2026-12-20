-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.UserProfileHeader
-- Decompile time: 52.00 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local View = require(Parent.Foundation).View
local Constants = require(ProfilePlatform.Common.Constants)
local Enums = require(ProfilePlatform.Common.Enums)
local SocialIdentityContainer = require(ProfilePlatform.Components.UserProfileHeader.SocialIdentityContainer)
local ContextualInformation = require(ProfilePlatform.Components.UserProfileHeader.ContextualInformation)
local SocialChipCountsRowContainer = require(ProfilePlatform.Components.UserProfileHeader.SocialChipCountsRow).SocialChipCountsRowContainer
local UserProfileAvatar = require(ProfilePlatform.Components.UserProfileHeader.UserProfileAvatar)
local UserProfileSettingsToggle = require(ProfilePlatform.Components.UserProfileHeader.UserProfileSettingsToggle)
local AvatarHeadshotComponent = require(ProfilePlatform.Components.UserProfileHeader.AvatarHeadshotComponent)
local InspectAvatarTooltip = require(ProfilePlatform.Components.InspectAvatar.InspectAvatarTooltip)
local FFlagMoveInExperienceModeToEditProfile = require(Parent.SharedFlags).FFlagMoveInExperienceModeToEditProfile
local u69 = game:DefineFastFlag("DisableStreamerModeToggle", false)
local FFlagProfilePlatformNewProfileHeader = SharedFlags.FFlagProfilePlatformNewProfileHeader
local FFlagSwitchProfileWidthHookToSocialCommon = SharedFlags.FFlagSwitchProfileWidthHookToSocialCommon
local FFlagTrustedFriendStarEnabled = SharedFlags.FFlagTrustedFriendStarEnabled
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local useProfileScrollContext = require(ProfilePlatform.Contexts.ProfileScrollContext.useProfileScrollContext)
local useProfileCardWidth = require(ProfilePlatform.Hooks.useProfileCardWidth)
local useProfileCardWidth_2 = require(Parent.ProfilePlatformCommon).Hooks.useProfileCardWidth
local useShouldShowContextualInformation = require(ProfilePlatform.Hooks.useShouldShowContextualInformation)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useShouldResizeAvatar = require(ProfilePlatform.Hooks.useShouldResizeAvatar)
local useOpenAboutDetailsSheet = require(ProfilePlatform.Hooks.useOpenAboutDetailsSheet)
local FFlagProfilePlatformMeTabMobileProfileHero = SharedFlags.FFlagProfilePlatformMeTabMobileProfileHero
local Presence = require(ProfilePlatform.Rodux.Presence)
local convertPresenceEnum = require(ProfilePlatform.Utils.convertPresenceEnum)
local useEffectOnMount = require(Parent.RoactUtils).Hooks.useEffectOnMount
local FFlagSocialEnableProfileInspectAndBuy = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuy
local FFlagProfileInspectAvatarCWEntry = require(ProfilePlatform.Flags.FFlagProfileInspectAvatarCWEntry)
local FFlagProfileInspectAvatarSlideIn = require(Parent.SharedFlags).FFlagProfileInspectAvatarSlideIn
local FFlagProfileInspectAvatarShopChip = require(Parent.SharedFlags).FFlagProfileInspectAvatarShopChip
local InspectAvatarShopChip = if not FFlagProfileInspectAvatarShopChip then
    nil
else
    require(ProfilePlatform.Components.InspectAvatar.InspectAvatarShopChip)
local useInspectAvatarHeroRegistration = if not FFlagProfileInspectAvatarSlideIn then
    nil
else
    require(ProfilePlatform.Components.InspectAvatar.SlideIn.useInspectAvatarHeroRegistration)
local useInspectAvatarChromeFade = if not FFlagProfileInspectAvatarSlideIn then
    nil
else
    require(ProfilePlatform.Components.InspectAvatar.SlideIn.useInspectAvatarChromeFade)
local FFlagSocialEnableProfileInspectAndBuyAnalytics = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuyAnalytics
local FFlagEnableSocialTabsPage = require(Parent.SharedFlags).FFlagEnableSocialTabsPage
local useGetPresenceByUserId = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local u183 = (require(Parent.DataHydration)).Presence.PresenceStore.get()
local useNavigation = (require(Parent.Navigation)).useNavigation
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local u201 = {skipFetch = true}

return function(a1)
    -- Line: 85
    -- upvalues: FFlagProfileInspectAvatarShopChip (val), FFlagSocialEnableProfileInspectAndBuy (val)
    -- upvalues: useLocalUserId (val), useNavigation (val), React (val)
    -- upvalues: FFlagSocialEnableProfileInspectAndBuyAnalytics (val), useProfileAnalyticsContext (val)
    -- upvalues: useProfileWrapperContext (val), EventNames (val), Enums (val), FFlagProfileInspectAvatarSlideIn (val)
    -- upvalues: useInspectAvatarHeroRegistration (val), useInspectAvatarChromeFade (val)
    -- upvalues: FFlagTrustedFriendStarEnabled (val), useOpenAboutDetailsSheet (val)
    -- upvalues: FFlagProfilePlatformNewProfileHeader (val), useProfileFormFactor (val), useProfileScrollContext (val)
    -- upvalues: FFlagSwitchProfileWidthHookToSocialCommon (val), useProfileCardWidth_2 (val), useProfileCardWidth (val)
    -- upvalues: useEffectOnMount (val), u183 (val), useGetPresenceByUserId (val), u201 (val), convertPresenceEnum (val)
    -- upvalues: Presence (val), useShouldShowContextualInformation (val)
    -- upvalues: FFlagProfilePlatformMeTabMobileProfileHero (val), useShouldResizeAvatar (val), Constants (val)
    -- upvalues: View (val), UserProfileAvatar (val), InspectAvatarShopChip (val)
    -- upvalues: FFlagProfileInspectAvatarCWEntry (val), InspectAvatarTooltip (val), AvatarHeadshotComponent (val)
    -- upvalues: ContextualInformation (val), SocialChipCountsRowContainer (val), FFlagEnableSocialTabsPage (val)
    -- upvalues: SocialIdentityContainer (val), FFlagMoveInExperienceModeToEditProfile (val), u69 (val)
    -- upvalues: UserProfileSettingsToggle (val)
    local u73, useCallback_4, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    local userThumbnail = a1.userThumbnail
    local v13 = nil
    local v14 = if not FFlagProfileInspectAvatarShopChip then nil else true
    local v15 = nil
    local MeTabMobile = nil
    local v16 = false
    local v17 = if not FFlagSocialEnableProfileInspectAndBuy then nil else useLocalUserId()
    local v18 = if not FFlagSocialEnableProfileInspectAndBuy then
        nil
    else
        (tostring(a1.userId)) == tostring(v17)
    local u30 = if not FFlagSocialEnableProfileInspectAndBuy then nil else useNavigation()
    local v19 = if not FFlagSocialEnableProfileInspectAndBuy then nil else React.useRef(nil)
    local u42 = if not FFlagSocialEnableProfileInspectAndBuy then nil else React.useRef(nil)
    local u46 = if not FFlagSocialEnableProfileInspectAndBuyAnalytics then
        nil
    else
        useProfileAnalyticsContext()
    local profileSessionId = if not FFlagSocialEnableProfileInspectAndBuyAnalytics then
        nil
    else
        useProfileWrapperContext().profileSessionId

    if not FFlagSocialEnableProfileInspectAndBuy then
        u73 = nil
    else
        v2 = {u46, profileSessionId, u30, u42}
        u73 = React.useCallback(
            function(a1)
                -- Line: 117
                -- upvalues: FFlagSocialEnableProfileInspectAndBuyAnalytics (upval), u46 (val), EventNames (upval)
                -- upvalues: profileSessionId (val), FFlagProfileInspectAvatarShopChip (upval), u42 (val), u30 (val)
                -- upvalues: Enums (upval)
                -- types: a1: string?
                if FFlagSocialEnableProfileInspectAndBuyAnalytics then
                    u46.fireAnalyticsEvent(
                        EventNames.InspectAvatarOpened,
                        {
                            profileSessionId = profileSessionId,
                            source = if not FFlagProfileInspectAvatarShopChip then nil else a1,
                        }
                    )
                end

                if u42.current then
                    u42.current.onDismiss()
                end

                u30.navigate(Enums.Screens.InspectAvatarSheet)
            end,
            v2
        )
    end

    if not FFlagProfileInspectAvatarShopChip then
        v1 = nil
    else
        local v20 = {u73}
        v1 = React.useCallback(
            function() -- Line: 131; upvalues: u73 (val)
                u73("avatar")
            end,
            v20
        )
    end

    if not FFlagProfileInspectAvatarShopChip then
        v2 = nil
    else
        v3 = {u73}
        v2 = React.useCallback(
            function() -- Line: 136; upvalues: u73 (val)
                u73("shopChip")
            end,
            v3
        )
    end

    local u108 = if not FFlagProfileInspectAvatarSlideIn then
        nil
    else
        useInspectAvatarHeroRegistration((tostring(a1.userId)))
    v3 = nil
    local u119 = nil
    local u130 = nil

    if FFlagProfileInspectAvatarShopChip then
        v4, v5 = React.useState(nil)
        v3 = v4
        u119 = v5
        v4 = React.useRef((tostring(a1.userId)))
        v4.current = tostring(a1.userId)
        u130 = v4
    end

    v4 = if not FFlagProfileInspectAvatarShopChip then false else v3 == tostring(a1.userId)

    if FFlagProfileInspectAvatarSlideIn then
        useCallback_4 = React.useCallback
        v6 = {u108, a1.userId}
        v5 = useCallback_4(
            function(a1_2) -- Line: 157; upvalues: u108 (val), a1 (val), u119 (ref), u130 (ref)
                if u108 then
                    u108(a1_2)
                end

                local v1 = tostring(a1.userId)

                if u119 and u130 and u130.current == v1 then
                    u119(v1)
                end
            end,
            v6
        )
    elseif not FFlagProfileInspectAvatarShopChip then
        v5 = nil
    else
        useCallback_4 = React.useCallback
        v6 = {u108, a1.userId}
        v5 = useCallback_4(
            function(a1_2) -- Line: 157; upvalues: u108 (val), a1 (val), u119 (ref), u130 (ref)
                if u108 then
                    u108(a1_2)
                end

                local v1 = tostring(a1.userId)

                if u119 and u130 and u130.current == v1 then
                    u119(v1)
                end
            end,
            v6
        )
    end

    local v21 = nil

    if FFlagProfileInspectAvatarSlideIn then
        v21 = useInspectAvatarChromeFade((tostring(a1.userId)))
    end

    v6 = if not FFlagTrustedFriendStarEnabled then nil else useOpenAboutDetailsSheet()

    if FFlagProfilePlatformNewProfileHeader then
        local v22 = useProfileFormFactor()
        v13 = v22.formFactor == Enums.ProfileFormFactor.PeekView

        if FFlagProfileInspectAvatarShopChip then
            local isPeekViewFullyOpen = (useProfileScrollContext()).isPeekViewFullyOpen
            v14 = not v13 or isPeekViewFullyOpen
        end

        local v23 = v22.formFactor == Enums.ProfileFormFactor.Wide
        v7 = if not FFlagSwitchProfileWidthHookToSocialCommon then
            useProfileCardWidth(v23)
        else
            useProfileCardWidth_2()
        local profileId = useProfileWrapperContext().profileId

        useEffectOnMount(function() -- Line: 190; upvalues: u183 (upval), profileId (val)
            u183.RefreshPresenceByUserId((tostring(profileId)))
        end)

        local v24 = useGetPresenceByUserId(profileId, u201)
        v16 = useShouldShowContextualInformation((convertPresenceEnum(if not v24 then Presence.Enums.PresenceType.Offline else v24.userPresenceType, if not v24 or v24.universeId == "" then nil else tonumber(v24.universeId))))
        v10 = if not FFlagProfilePlatformMeTabMobileProfileHero then false else useShouldResizeAvatar()
        v15 = if not FFlagProfilePlatformMeTabMobileProfileHero then
            v7 * 0.75
        else
            if not v10 then
                v7 * 0.75
            else
                v7
                    * (Constants.ME_TAB_MOBILE_AVATAR_HEIGHT_ASPECT
                        + Constants.ME_TAB_MOBILE_TOP_BACKGROUND_INSET_RATIO)
        MeTabMobile = if not FFlagProfilePlatformMeTabMobileProfileHero then
            nil
        else
            if not v10 then nil else Enums.ProfileAvatarLayoutVariant.MeTabMobile
    end

    if FFlagProfileInspectAvatarShopChip then
        local u355 = FFlagProfilePlatformNewProfileHeader

        if u355 then
            u355 = not v18

            if u355 then
                u355 = v14

                if u355 then
                    u355 = v4
                end
            end
        end

        local u359 = React.useRef(nil)
        v9 = {u355, u46, profileSessionId}

        React.useEffect(
            function()
                -- Line: 218
                -- upvalues: u355 (val), FFlagSocialEnableProfileInspectAndBuyAnalytics (upval), u359 (val)
                -- upvalues: profileSessionId (val), u46 (val), EventNames (upval)
                if u355 and FFlagSocialEnableProfileInspectAndBuyAnalytics then
                    local current = u359.current

                    if current and current.sessionId == profileSessionId then
                        return
                    end

                    u359.current = {sessionId = profileSessionId}
                    u46.fireAnalyticsEvent(
                        EventNames.InspectAvatarShopChipShown,
                        {profileSessionId = profileSessionId}
                    )
                end
            end,
            v9
        )
    end

    if FFlagProfilePlatformNewProfileHeader then
        local createElement = React.createElement
        v7 = {
            tag = "col gap-large size-full-0 auto-y",
            BackgroundTransparency = 1,
            LayoutOrder = a1.layoutOrder,
        }
        v8 = {}

        if not FFlagSocialEnableProfileInspectAndBuy or v18 then
            v9 = React.createElement(
                UserProfileAvatar,
                {
                    layoutOrder = 1,
                    userThumbnail = userThumbnail,
                    userId = a1.userId,
                    isPeekView = v13,
                    height = v15,
                    layoutVariant = MeTabMobile,
                }
            )
        else
            local createElement_2 = React.createElement
            v10 = {
                Size = UDim2.new(1, 0, 0, v15 or 0),
                BackgroundTransparency = 1,
                Text = "",
                LayoutOrder = 1,
            }
            v12 = if not FFlagProfileInspectAvatarShopChip then u73 else v1
            v10[React.Event.Activated] = v12
            v11 = {}
            local createElement_3 = React.createElement
            local v25 = {
                layoutOrder = 1,
                userThumbnail = userThumbnail,
                userId = a1.userId,
                isPeekView = v13,
                height = v15,
                layoutVariant = MeTabMobile,
            }
            v25.onSceneReady = if FFlagProfileInspectAvatarSlideIn then
                v5
            else
                if not FFlagProfileInspectAvatarShopChip then nil else v5
            v11.Avatar = createElement_3(UserProfileAvatar, v25)
            v11.ShopChip = if not FFlagProfileInspectAvatarShopChip or not v14 then
                nil
            else
                React.createElement(
                    InspectAvatarShopChip,
                    {
                        onActivated = v2,
                        bottomInset = Constants.AVATAR_HEADSHOT_HEIGHT / 2,
                        fade = if not FFlagProfileInspectAvatarSlideIn then nil else v21,
                        isReady = v4,
                    }
                )
            v11.TooltipAnchor = if not FFlagProfileInspectAvatarCWEntry then
                React.createElement(
                    View,
                    {
                        tag = "position-center-center anchor-center-center size-50",
                        BackgroundTransparency = 1,
                        ref = v19,
                    }
                )
            else
                nil
            v11.Tooltip = if not FFlagProfileInspectAvatarCWEntry then
                React.createElement(
                    InspectAvatarTooltip,
                    {anchorRef = v19, ref = u42}
                )
            else
                nil
            v9 = createElement_2("TextButton", v10, v11)
        end

        v8.UserProfileAvatar = v9
        v8.AvatarHeadshotContainer = React.createElement(
            View,
            {BackgroundTransparency = 1, LayoutOrder = 2, tag = {["size-full-0 auto-y"] = true}},
            {
                AvatarHeadshotComponent = React.createElement(
                    AvatarHeadshotComponent,
                    {
                        layoutOrder = 1,
                        groupTransparency = if not FFlagProfileInspectAvatarSlideIn then nil else v21,
                        userId = tostring(a1.userId),
                        primaryName = a1.primaryName,
                        username = a1.username,
                        userPresenceType = nil,
                        isPremium = a1.isPremium,
                        isVerified = a1.isVerified,
                        isRobloxAdmin = a1.isRobloxAdmin,
                        platformName = a1.platformName,
                        showInsignia = if not FFlagTrustedFriendStarEnabled then nil else true,
                        openAboutDetailsSheet = if not FFlagTrustedFriendStarEnabled then nil else v6,
                    }
                ),
            }
        )
        v8.ContextualInformation = if not v16 then
            nil
        else
            React.createElement(
                ContextualInformation,
                {layoutOrder = 3, size = UDim2.fromScale(1, 0)}
            )

        if not a1.shouldDisplayCounts then
            v9 = nil
        else
            v9 = React.createElement(
                SocialChipCountsRowContainer,
                {
                    layoutOrder = 4,
                    size = UDim2.fromScale(1, 0),
                    title = if not FFlagEnableSocialTabsPage then nil else ("@%*"):format(a1.username),
                }
            )
        end

        v8.SocialCountsRow = v9

        return (createElement(View, v7, v8))
    end

    local createElement_12 = React.createElement
    v7 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, Constants.USER_PROFILE_HEADER_HEIGHT),
        LayoutOrder = a1.layoutOrder,
    }
    v8 = {}

    if not FFlagSocialEnableProfileInspectAndBuy or v18 then
        v9 = React.createElement(
            UserProfileAvatar,
            {userThumbnail = userThumbnail, userId = a1.userId}
        )
    else
        local createElement_13 = React.createElement
        v10 = {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = ""}
        v12 = if not FFlagProfileInspectAvatarShopChip then u73 else v1
        v10[React.Event.Activated] = v12
        v9 = createElement_13(
            "TextButton",
            v10,
            {
                Avatar = React.createElement(
                    UserProfileAvatar,
                    {userThumbnail = userThumbnail, userId = a1.userId}
                ),
                TooltipAnchor = if not FFlagProfileInspectAvatarCWEntry then
                    React.createElement(
                        View,
                        {
                            tag = "position-center-center anchor-center-center size-50",
                            BackgroundTransparency = 1,
                            ref = v19,
                        }
                    )
                else
                    nil,
                Tooltip = if not FFlagProfileInspectAvatarCWEntry then
                    React.createElement(
                        InspectAvatarTooltip,
                        {anchorRef = v19, ref = u42}
                    )
                else
                    nil,
            }
        )
    end

    v8.UserProfileAvatar = v9
    local createElement_18 = React.createElement
    v10 = {BackgroundTransparency = 1, ZIndex = 10}
    v10.Size = UDim2.new(1, 0, 0, 0)
    v10.AutomaticSize = Enum.AutomaticSize.Y
    v10.Position = UDim2.new(0, 0, 1, 0)
    v10.AnchorPoint = Vector2.new(0, 1)
    v11 = {}
    v11.UIListLayoutOrder = React.createElement(
        "UIListLayout",
        {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, 8),
        }
    )
    v11.SocialIdentity = React.createElement(
        SocialIdentityContainer,
        {
            layoutOrder = 1,
            size = UDim2.fromScale(1, 0),
            primaryName = a1.primaryName,
            username = a1.username,
            isPremium = a1.isPremium,
            isVerified = a1.isVerified,
            isEdited = a1.isEdited,
            openEditName = a1.openEditName,
            platformName = a1.platformName,
        }
    )
    v11.UserProfileSettingsToggle = if FFlagMoveInExperienceModeToEditProfile
        or u69 or not a1.shouldDisplayUserProfileSettings then
        nil
    else
        React.createElement(
            UserProfileSettingsToggle,
            {
                layoutOrder = 2,
                size = UDim2.new(1, 0, 0, 30),
                isInExperienceNameEnabled = a1.isInExperienceNameEnabled,
            }
        )
    v11.ContextualInformation = React.createElement(
        ContextualInformation,
        {
            size = UDim2.fromScale(1, 0),
            layoutOrder = if not FFlagMoveInExperienceModeToEditProfile then 3 else 2,
        }
    )

    if not a1.shouldDisplayCounts then
        v12 = nil
    else
        v12 = React.createElement(
            SocialChipCountsRowContainer,
            {
                size = UDim2.fromScale(1, 0),
                layoutOrder = if not FFlagMoveInExperienceModeToEditProfile then 4 else 3,
                title = if not FFlagEnableSocialTabsPage then nil else ("@%*"):format(a1.username),
            }
        )
    end

    v11.SocialCountsRow = v12
    v8.ProfileTextFrame = createElement_18("Frame", v10, v11)

    return (createElement_12("Frame", v7, v8))
end