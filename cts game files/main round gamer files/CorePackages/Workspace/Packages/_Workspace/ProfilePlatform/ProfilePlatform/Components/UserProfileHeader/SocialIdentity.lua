-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.SocialIdentity
-- Decompile time: 22.57 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local VerifiedBadges = require(Parent.VerifiedBadges)
local UIBlox = require(Parent.UIBlox)
local HorizontalPageMargin = UIBlox.App.Container.HorizontalPageMargin
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local Images = UIBlox.App.ImageSet.Images
local Tooltip = UIBlox.App.Dialog.Tooltip
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local OpenTypeSupport = UIBlox.Utility.OpenTypeSupport
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local useTokens = Foundation.Hooks.useTokens
local Enums = Foundation.Enums
local StateLayerAffordance = Enums.StateLayerAffordance
local IconSize_2 = Enums.IconSize
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local Contexts = require(Parent.SocialLuaAnalytics).Analytics.Enums.Contexts
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local FFlagProfilePlatformEnableClickToCopyUsername = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableClickToCopyUsername)
local FFlagEnableFontStylisticAlternativesOnSocialScreens = require(Parent.SharedFlags).FFlagEnableFontStylisticAlternativesOnSocialScreens
local GetFFlagLuaAppEnableOpenTypeSupport = require(Parent.SharedFlags).GetFFlagLuaAppEnableOpenTypeSupport
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local FFlagHidePremiumIconography = require(Parent.SharedFlags).FFlagHidePremiumIconography
local FFlagDisableCopyUsernameOnConsole = require(Parent.SharedFlags).FFlagDisableCopyUsernameOnConsole
local Responsive = require(Parent.Responsive)
local getBuilderIconForCurrentPlatform = Foundation.Utility.getBuilderIconForCurrentPlatform
local FFlagProfilePlatformTruncateLongCustomFriendNames = require(ProfilePlatform.Flags.FFlagProfilePlatformTruncateLongCustomFriendNames)
local u121 = if not FFlagProfilePlatformEnableClickToCopyUsername then
    nil
else
    Images["icons/actions/edit/copy"]

return function(a1)
    -- Line: 76
    -- upvalues: useTokens (val), React (val), getBuilderIconForCurrentPlatform (val), Images (val)
    -- upvalues: FFlagProfilePlatformEnableClickToCopyUsername (val), useDispatch (val)
    -- upvalues: useProfileAnalyticsContext (val), FFlagDisableCopyUsernameOnConsole (val), Responsive (val)
    -- upvalues: FFlagHidePremiumIconography (val), FFlagEnableBlackbirdCheck (val), VerifiedBadges (val)
    -- upvalues: useLocalization (val), TextKeys (val), default (val), Contexts (val), EventNames (val)
    -- upvalues: SetCurrentToastMessage (val), u121 (val), HorizontalPageMargin (val)
    -- upvalues: FFlagProfilePlatformTruncateLongCustomFriendNames (val), View (val), IconButton (val), IconSize (val)
    -- upvalues: Tooltip (val), TooltipOrientation (val), Text (val), Foundation (val)
    -- upvalues: FFlagEnableFontStylisticAlternativesOnSocialScreens (val), GetFFlagLuaAppEnableOpenTypeSupport (val)
    -- upvalues: OpenTypeSupport (val), StateLayerAffordance (val), Icon (val), IconSize_2 (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5
    local v6 = useTokens()
    local v7 = React.useMemo(
        function() -- Line: 78; upvalues: getBuilderIconForCurrentPlatform (upval)
            return getBuilderIconForCurrentPlatform()
        end,
        {}
    )
    local v8 = if not a1.isEdited then
        Images["icons/actions/edit/edit_small"]
    else
        Images["icons/actions/edit/editOn_small"]
    local u16 = if not FFlagProfilePlatformEnableClickToCopyUsername then nil else useDispatch()
    local u20 = if not FFlagProfilePlatformEnableClickToCopyUsername then nil else useProfileAnalyticsContext()
    local v9 = if not FFlagDisableCopyUsernameOnConsole then
        false
    else
        Responsive.usePreferredInput() == Responsive.Input.Directional
    local v10 = (a1.primaryName
        .. (if not FFlagHidePremiumIconography then
            if not a1.isPremium then
                ""
            else
                if not FFlagEnableBlackbirdCheck then
                    VerifiedBadges.emoji.premium
                else
                    if a1.isRobloxSubscriber == true then "" else VerifiedBadges.emoji.premium
        else
            ""))
        .. (if not a1.isVerified then "" else VerifiedBadges.emoji.verified)
    local v11 = ("@%*"):format(a1.username)
    local v12 = {tooltipTitle = if not a1.isLocalUser then TextKeys.AliasTooltipHeader else nil}
    local DisplayNameTooltipBody = if not a1.isLocalUser then
        TextKeys.AliasTooltipBody
    else
        TextKeys.DisplayNameTooltipBody
    v12.tooltipBody = DisplayNameTooltipBody
    v12.usernameCopied = if not FFlagProfilePlatformEnableClickToCopyUsername then
        nil
    else
        TextKeys.UsernameCopied
    v12.trustedLabel = TextKeys.TrustedLabel
    local u97 = useLocalization(v12)

    if not FFlagProfilePlatformEnableClickToCopyUsername then
        v12 = nil
    else
        local useCallback = React.useCallback
        v1 = {a1.username, u20, u97.usernameCopied}
        v12 = useCallback(
            function()
                -- Line: 114
                -- upvalues: default (upval), Contexts (upval), a1 (val), u20 (val), EventNames (upval), u16 (val)
                -- upvalues: SetCurrentToastMessage (upval), u97 (val), u121 (upval)
                default:setClipboardText({context = Contexts.ProfileCard, text = a1.username})
                u20.fireAnalyticsEvent(EventNames.UsernameCopied)

                u16(
                    SetCurrentToastMessage({isLocalized = true, toastMessage = u97.usernameCopied, toastIcon = u121})
                )
            end,
            v1
        )
    end

    local v13 = if not a1.isTrustedConnection then "" else (" • %*"):format(u97.trustedLabel)
    v1 = React.useCallback(function() -- Line: 130; upvalues: a1 (val)
        if a1.openEditName then
            a1.openEditName()
        end

        a1.dismissTooltip()
    end)
    local createElement = React.createElement
    local v14 = {
        useAutomaticSizing = true,
        backgroundTransparency = 1,
        size = a1.size,
        layoutOrder = a1.layoutOrder,
    }
    local v15 = {}
    local createElement_2 = React.createElement
    local v16 = {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    v15.UIListLayout = createElement_2("UIListLayout", v16)

    if not FFlagProfilePlatformTruncateLongCustomFriendNames then
        local createElement_10 = React.createElement
        v16 = {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        }
        v3 = {}
        local createElement_11 = React.createElement
        local v17 = {
            AutomaticSize = Enum.AutomaticSize.XY,
            Text = "",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            [React.Event.Activated] = v1,
            ["Selectable"] = false,
        }
        v4 = {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Bottom,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
        }

        if not a1.openEditName then
            v5 = nil
        else
            v5 = React.createElement(
                IconButton,
                {
                    layoutOrder = 1,
                    icon = v8,
                    iconSize = IconSize.Small,
                    size = UDim2.fromOffset(26, 26),
                    onActivated = v1,
                },
                {
                    tooltip = if not a1.isTooltipActive then
                        nil
                    else
                        React.createElement(
                            Tooltip,
                            {
                                forceClickTriggerPoint = true,
                                isDirectChild = true,
                                triggerPosition = Vector2.new(16, 0),
                                triggerSize = Vector2.new(0, 0),
                                headerText = u97.tooltipTitle,
                                bodyText = u97.tooltipBody,
                                orientation = TooltipOrientation.Top,
                            }
                        ),
                }
            )
        end

        v4.EditNameButton = v5
        v4.PrimaryName = React.createElement(
            Text,
            {
                tag = "auto-xy text-align-x-left text-align-y-bottom content-emphasis",
                LayoutOrder = 2,
                Text = v10,
                fontStyle = v6.Typography.HeadingSmall,
            }
        )
        v4.SubscriptionBadge = if not FFlagEnableBlackbirdCheck or a1.isRobloxSubscriber ~= true then
            nil
        else
            React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 4,
                    AutomaticSize = Enum.AutomaticSize.XY,
                },
                {
                    UIPadding = React.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, v6.Gap.XXSmall),
                            PaddingBottom = UDim.new(0, v6.Gap.XXSmall),
                        }
                    ),
                    Icon = React.createElement(
                        Foundation.Icon,
                        {
                            name = Foundation.Enums.IconName.RobloxPlus,
                            size = Foundation.Enums.IconSize.Small,
                        }
                    ),
                }
            )
        v3.PrimaryNameFrameTouchable = createElement_11("TextButton", v17, v4)
        v2 = createElement_10("Frame", v16, v3)
    else
        local createElement_3 = React.createElement
        v3 = {}
        local createElement_4 = React.createElement
        v4 = {}

        if not a1.openEditName then
            v5 = nil
        else
            v5 = React.createElement(
                IconButton,
                {
                    layoutOrder = 1,
                    icon = v8,
                    iconSize = IconSize.Small,
                    size = UDim2.fromOffset(26, 26),
                    onActivated = v1,
                },
                {
                    tooltip = if not a1.isTooltipActive then
                        nil
                    else
                        React.createElement(
                            Tooltip,
                            {
                                forceClickTriggerPoint = true,
                                isDirectChild = true,
                                triggerPosition = Vector2.new(16, 0),
                                triggerSize = Vector2.new(0, 0),
                                headerText = u97.tooltipTitle,
                                bodyText = u97.tooltipBody,
                                orientation = TooltipOrientation.Top,
                            }
                        ),
                }
            )
        end

        v4.EditNameButton = v5
        v4.PrimaryName = React.createElement(
            Text,
            {
                tag = "auto-xy text-align-x-left text-align-y-bottom content-emphasis text-truncate-end shrink",
                LayoutOrder = 2,
                Text = v10,
                fontStyle = v6.Typography.HeadingSmall,
            }
        )
        v4.SubscriptionBadge = if not FFlagEnableBlackbirdCheck or a1.isRobloxSubscriber ~= true then
            nil
        else
            React.createElement(
                View,
                {tag = "auto-xy padding-top-xxsmall", LayoutOrder = 4},
                {
                    Icon = React.createElement(
                        Foundation.Icon,
                        {
                            name = Foundation.Enums.IconName.RobloxPlus,
                            size = Foundation.Enums.IconSize.Small,
                        }
                    ),
                }
            )
        v3.PrimaryNameFrameTouchable = createElement_4(
            View,
            {
                tag = "row align-x-left align-y-center auto-xy gap-xxsmall",
                LayoutOrder = 1,
                onActivated = v1,
            },
            v4
        )
        v2 = createElement_3(
            View,
            {tag = "row align-y-center auto-y size-full-0", LayoutOrder = 1},
            v3
        )
    end

    v15.PrimaryNameFrame = v2
    local createElement_19 = React.createElement
    v16 = {
        tag = "auto-xy text-align-x-left text-align-y-top",
        LayoutOrder = 2,
        RichText = if not FFlagEnableFontStylisticAlternativesOnSocialScreens then nil else true,
    }
    v3 = if not FFlagEnableFontStylisticAlternativesOnSocialScreens then
        v11 .. v13
    else
        (("<font features=\"zero, ss03\">%*</font>"):format(v11)) .. v13
    v16.Text = v3
    v16.fontStyle = v6.Typography.CaptionMedium
    v16.OpenTypeFeatures = if not FFlagEnableFontStylisticAlternativesOnSocialScreens then
        if not GetFFlagLuaAppEnableOpenTypeSupport() then
            nil
        else
            OpenTypeSupport:getUserNameStylisticAlternative()
    else
        nil
    v16.onActivated = if not v9 then v12 else nil
    v16.stateLayer = if v9 or not FFlagProfilePlatformEnableClickToCopyUsername then
        nil
    else
        {affordance = StateLayerAffordance.None}
    v15.Username = createElement_19(Text, v16)

    if not a1.platformName then
        v2 = nil
    else
        v2 = React.createElement(
            View,
            {tag = "row align-y-center gap-xsmall auto-xy", LayoutOrder = 3},
            {
                PlatformIcon = if not v7 then
                    nil
                else
                    React.createElement(
                        Icon,
                        {LayoutOrder = 1, name = v7, size = IconSize_2.XSmall}
                    ),
                PlatformNameLabel = React.createElement(
                    Text,
                    {
                        tag = "shrink auto-xy text-align-x-left text-align-y-top",
                        LayoutOrder = 2,
                        Text = a1.platformName,
                        fontStyle = v6.Typography.CaptionMedium,
                    }
                ),
            }
        )
    end

    v15.PlatformName = v2

    return createElement(HorizontalPageMargin, v14, v15)
end