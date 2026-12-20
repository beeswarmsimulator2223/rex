-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileCard.ProfileCard.Components.ProfileCard
-- Decompile time: 8.64 ms

local Parent = script:FindFirstAncestor("ProfileCard").Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local FlyoutAccountSwitcherIXP = require(Parent.SharedExperimentDefinition).FlyoutAccountSwitcherIXP
local SharedFlags = require(Parent.SharedFlags)
local UIBlox = require(Parent.UIBlox)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local getStandardSizeAvatarHeadShotRbxthumb = (require(Parent.UserLib)).Utils.getStandardSizeAvatarHeadShotRbxthumb
local Badge = Foundation.Badge
local BadgeVariant = Foundation.Enums.BadgeVariant
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local LoadableImage = UIBlox.App.Loading.LoadableImage
local Text = Foundation.Text
local View = Foundation.View
local useAppPolicy = UniversalAppPolicy.useAppPolicy
local useLocalization = Localization.Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens
local FFlagEnableFlyoutUncheckedBadge = SharedFlags.FFlagEnableFlyoutUncheckedBadge
local FFlagHidePremiumIconography = SharedFlags.FFlagHidePremiumIconography
local FFlagEnableBlackbirdCheck = SharedFlags.FFlagEnableBlackbirdCheck

return React.memo(function(a1)
    -- Line: 49
    -- upvalues: useTokens (val), FFlagEnableFlyoutUncheckedBadge (val), useLocalization (val), useAppPolicy (val)
    -- upvalues: React (val), getStandardSizeAvatarHeadShotRbxthumb (val), FFlagEnableBlackbirdCheck (val)
    -- upvalues: FFlagHidePremiumIconography (val), FlyoutAccountSwitcherIXP (val), LoadableImage (val), View (val)
    -- upvalues: Text (val), Icon (val), BuilderIcons (val), IconSize (val), IconName (val), Badge (val)
    -- upvalues: BadgeVariant (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = if not FFlagEnableFlyoutUncheckedBadge then
        nil
    else
        useLocalization({Unchecked = "CommonUI.Features.Label.Unchecked"})
    local v4 = if not FFlagEnableFlyoutUncheckedBadge then
        nil
    else
        useAppPolicy(function(a1) -- Line: 59
            return a1.getShowUncheckedBadge()
        end)
    local localUserModel = a1.localUserModel
    local useMemo = React.useMemo
    local v5 = {localUserModel, a1.useProfileFrameThumbnail}
    local v6 = useMemo(
        function()
            -- Line: 65
            -- upvalues: localUserModel (val), getStandardSizeAvatarHeadShotRbxthumb (upval), a1 (val)
            if localUserModel and localUserModel.id then
                return getStandardSizeAvatarHeadShotRbxthumb(localUserModel.id, a1.useProfileFrameThumbnail == true)
            end

            return nil
        end,
        v5
    )
    local v7 = {localUserModel}
    local v8 = React.useMemo(
        function() -- Line: 72; upvalues: localUserModel (val)
            return localUserModel and localUserModel.membership == Enum.MembershipType.Premium
        end,
        v7
    )
    local Size_1000 = if not a1.isCompact then
        v2.Size.Size_1600
    else
        v2.Size.Size_1000
    local name = localUserModel and localUserModel.name or ""
    local displayName = localUserModel and localUserModel.displayName or ""
    local v9 = if not FFlagEnableBlackbirdCheck then false else a1.isRobloxSubscriber == true
    local onProfileActivated = a1.onProfileActivated
    local v10 = {onProfileActivated}
    local v11 = React.useCallback(
        function() -- Line: 82; upvalues: onProfileActivated (val)
            if onProfileActivated then
                onProfileActivated()
            end
        end,
        v10
    )
    local v12 = false

    if a1.onSwitchAccountActivated ~= nil then
        v12 = FlyoutAccountSwitcherIXP.isProfileHandleEnabled()
    end

    v10 = false

    if a1.onSwitchAccountActivated ~= nil then
        v10 = FlyoutAccountSwitcherIXP.isProfileIconButtonEnabled()
    end

    local v13 = React.createElement(
        LoadableImage,
        {
            useShimmerAnimationWhileLoading = true,
            shouldHandleReloads = true,
            LayoutOrder = 1,
            Size = UDim2.fromOffset(Size_1000, Size_1000),
            BackgroundColor3 = v2.Color.Common.Shimmer.Color3,
            BackgroundTransparency = v2.Color.Common.Shimmer.Transparency,
            Image = v6,
            cornerRadius = UDim.new(0.5, 0),
        }
    )
    local createElement_2 = React.createElement
    local v14 = {
        tag = {
            ["size-full-0 auto-y"] = true,
            ["row align-y-center gap-small"] = FFlagEnableFlyoutUncheckedBadge or v10,
            ["padding-y-medium"] = a1.isCompact == true,
        },
        LayoutOrder = a1.layoutOrder,
    }
    local v15 = {}
    local createElement_3 = React.createElement
    local v16 = {
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        Active = if v12 then false else onProfileActivated ~= nil,
    }
    v16.Selectable = if v12 then false else onProfileActivated ~= nil
    v16.AutomaticSize = if not FFlagEnableFlyoutUncheckedBadge then
        Enum.AutomaticSize.XY
    else
        Enum.AutomaticSize.Y
    v16.LayoutOrder = if FFlagEnableFlyoutUncheckedBadge then 1 else if not v10 then nil else 1
    local v17 = if v12 then nil else v11
    v16[React.Event.Activated] = v17
    local Tag = React.Tag
    v16[Tag] = if not a1.testId then nil else ("data-testid=%*"):format(a1.testId)
    local v18 = {
        UIPadding = React.createElement(
            "UIPadding",
            {PaddingRight = UDim.new(0, v2.Padding.Small)}
        ),
    }
    v18.UIFlexItem = if not FFlagEnableFlyoutUncheckedBadge then
        nil
    else
        React.createElement(
            "UIFlexItem",
            {FlexMode = Enum.UIFlexMode.Fill}
        )
    v18.UIListLayout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, v2.Gap.Medium),
        }
    )
    v18.UserAvatar = if not v12 then
        v13
    else
        React.createElement(
            View,
            {
                tag = "auto-xy radius-circle",
                LayoutOrder = 1,
                testId = "profile-card-avatar",
                onActivated = onProfileActivated,
                selection = {Selectable = false},
            },
            {Image = v13}
        )
    local createElement_8 = React.createElement
    local v19 = {
        LayoutOrder = 2,
        tag = {
            col = true,
            ["gap-xsmall"] = a1.isCompact == true,
            ["fill auto-y"] = FFlagEnableFlyoutUncheckedBadge,
            ["position-center-left anchor-center-left auto-xy"] = not FFlagEnableFlyoutUncheckedBadge,
        },
    }
    local v20 = {
        UsernameContainer = React.createElement(
            View,
            {
                LayoutOrder = 1,
                testId = "profile-card-display-name",
                tag = {
                    ["row gap-xsmall"] = true,
                    ["size-full-0 auto-y"] = FFlagEnableFlyoutUncheckedBadge and not v12,
                    ["shrink auto-xy"] = FFlagEnableFlyoutUncheckedBadge and v12,
                    ["position-center-left anchor-center-left auto-xy"] = not FFlagEnableFlyoutUncheckedBadge,
                },
                onActivated = if not v12 then nil else onProfileActivated,
            },
            {
                DisplayNameText = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = {
                            ["text-title-medium text-align-x-left content-emphasis"] = true,
                            ["auto-xy"] = not v12,
                            ["size-0-500 auto-x"] = v12,
                            ["shrink text-truncate-split"] = FFlagEnableFlyoutUncheckedBadge,
                        },
                        Text = displayName,
                    }
                ),
                PremiumIcon = if not (if not FFlagHidePremiumIconography then v8 and not v9 else false) then
                    nil
                else
                    React.createElement(
                        Icon,
                        {
                            LayoutOrder = 2,
                            testId = "profile-card-premium-icon",
                            style = v2.Color.Content.Emphasis,
                            name = BuilderIcons.Icon.Premium,
                            size = IconSize.Small,
                        }
                    ),
                SubscriberBadge = if not v9 then
                    nil
                else
                    React.createElement(
                        Icon,
                        {
                            LayoutOrder = 3,
                            testId = "profile-card-subscriber-icon",
                            style = v2.Color.Content.Emphasis,
                            name = IconName.RobloxPlus,
                            size = IconSize.Small,
                        }
                    ),
            }
        ),
    }
    v20.UserName = if not v12 then
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = {
                    ["text-body-medium text-align-x-left content-default"] = true,
                    ["size-full-0 auto-y text-truncate-split"] = FFlagEnableFlyoutUncheckedBadge,
                    ["auto-xy"] = not FFlagEnableFlyoutUncheckedBadge,
                },
                Text = "@" .. name,
            }
        )
    else
        nil

    if not v12 then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {
                tag = "row align-y-center shrink gap-xsmall auto-xy",
                LayoutOrder = 2,
                testId = "profile-card-switch-account-handle",
                onActivated = a1.onSwitchAccountActivated,
            },
            {
                UserName = React.createElement(
                    Text,
                    {
                        tag = "shrink size-0-500 auto-x text-body-medium text-align-x-left text-truncate-split content-default",
                        LayoutOrder = 1,
                        Text = "@" .. name,
                    }
                ),
                SwitchAccountChevron = if not a1.onSwitchAccountActivated then
                    nil
                else
                    React.createElement(
                        Icon,
                        {
                            tag = "auto-xy content-emphasis padding-medium",
                            LayoutOrder = 2,
                            testId = "profile-card-switch-account-chevron",
                            name = BuilderIcons.Icon.ChevronLargeDown,
                            size = IconSize.Small,
                            ref = a1.switchAccountAnchorRef,
                        }
                    ),
            }
        )
    end

    v20.HandleRow = v1
    v18.UserInfoContainer = createElement_8(View, v19, v20)
    v15.ProfileCardButton = createElement_3("TextButton", v16, v18)
    v15.UncheckedBadge = if not FFlagEnableFlyoutUncheckedBadge or not v4 then
        nil
    else
        React.createElement(
            Badge,
            {LayoutOrder = 2, text = v3.Unchecked, variant = BadgeVariant.Neutral}
        )
    v15.SwitchAccountChevron = if not v10 then
        nil
    else
        React.createElement(
            View,
            {
                tag = "auto-xy padding-small radius-circle",
                LayoutOrder = 3,
                testId = "profile-card-switch-account-chevron",
                onActivated = a1.onSwitchAccountActivated,
                ref = a1.switchAccountAnchorRef,
            },
            {
                Icon = React.createElement(
                    Icon,
                    {
                        tag = "auto-xy content-emphasis",
                        name = BuilderIcons.Icon.ChevronLargeDown,
                        size = IconSize.Large,
                    }
                ),
            }
        )

    return createElement_2(View, v14, v15)
end)