-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.FlyoutProfileCard
-- Decompile time: 8.94 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local BuilderIcons = require(Parent.BuilderIcons)
local getStandardSizeAvatarHeadShotRbxthumb = require(Parent.UserLib).Utils.getStandardSizeAvatarHeadShotRbxthumb
local Badge = Foundation.Badge
local BadgeVariant = Foundation.Enums.BadgeVariant
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local IconName = Foundation.Enums.IconName
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local LoadableImage = UIBlox.App.Loading.LoadableImage
local FlyoutAnalytics = require(script.Parent.Parent.Analytics.FlyoutAnalytics)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local useAppPolicy = (require(Parent.UniversalAppPolicy)).useAppPolicy
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ChevronSmallDownButton = require(script.Parent.ChevronSmallDownButton)
local getTestId = require(Parent.RoactUtils).getTestId
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppAddTestIdsForArrow = SharedFlags.FFlagLuaAppAddTestIdsForArrow
local FFlagEnableBlackbirdCheck = SharedFlags.FFlagEnableBlackbirdCheck
local FFlagHidePremiumIconography = SharedFlags.FFlagHidePremiumIconography
local FFlagEnableFlyoutUncheckedBadge = SharedFlags.FFlagEnableFlyoutUncheckedBadge
local FFlagFlyoutSidePanelUseProfileFrameThumbnail = SharedFlags.FFlagFlyoutSidePanelUseProfileFrameThumbnail

return function(a1)
    -- Line: 44
    -- upvalues: useTokens (val), FFlagEnableFlyoutUncheckedBadge (val), useLocalization (val), useAppPolicy (val)
    -- upvalues: useRoactService (val), AppEventIngestService (val), React (val), FlyoutAnalytics (val)
    -- upvalues: getStandardSizeAvatarHeadShotRbxthumb (val), FFlagFlyoutSidePanelUseProfileFrameThumbnail (val)
    -- upvalues: FFlagEnableBlackbirdCheck (val), FFlagHidePremiumIconography (val), Foundation (val)
    -- upvalues: FFlagLuaAppAddTestIdsForArrow (val), getTestId (val), LoadableImage (val), Text (val), Icon (val)
    -- upvalues: BuilderIcons (val), IconSize (val), IconName (val), Badge (val), BadgeVariant (val)
    -- upvalues: ChevronSmallDownButton (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = if not FFlagEnableFlyoutUncheckedBadge then
        nil
    else
        useLocalization({Unchecked = "CommonUI.Features.Label.Unchecked"})
    local v3 = if not FFlagEnableFlyoutUncheckedBadge then
        nil
    else
        useAppPolicy(function(a1) -- Line: 54
            return a1.getShowUncheckedBadge()
        end)
    local u15 = useRoactService(AppEventIngestService)
    local localUserModel = a1.localUserModel
    local useCallback = React.useCallback
    local v4 = {localUserModel, a1.onProfileActivated, a1.closeDrawer, u15}
    local v5 = useCallback(
        function() -- Line: 61; upvalues: a1 (val), localUserModel (val), FlyoutAnalytics (upval), u15 (val)
            a1.closeDrawer()

            if a1.onProfileActivated then
                a1.onProfileActivated()

                local id = localUserModel and localUserModel.id or ""
                FlyoutAnalytics.sendMoreLegacyAndFlyoutItemClickEvent(u15, "Profile", id)
            end
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v6 = {a1.onSwitchAccountActivated, a1.closeDrawer}
    local v7 = useCallback_2(
        function() -- Line: 69; upvalues: a1 (val)
            a1.closeDrawer()

            if a1.onSwitchAccountActivated then
                a1.onSwitchAccountActivated()
            end
        end,
        v6
    )
    local v8 = {localUserModel}
    v4 = React.useMemo(
        function()
            -- Line: 76
            -- upvalues: localUserModel (val), getStandardSizeAvatarHeadShotRbxthumb (upval)
            -- upvalues: FFlagFlyoutSidePanelUseProfileFrameThumbnail (upval)
            if localUserModel and localUserModel.id then
                return getStandardSizeAvatarHeadShotRbxthumb(localUserModel.id, FFlagFlyoutSidePanelUseProfileFrameThumbnail)
            end

            return nil
        end,
        v8
    )
    local v9 = {localUserModel}
    v6 = React.useMemo(
        function() -- Line: 86; upvalues: localUserModel (val)
            return localUserModel and localUserModel.membership == Enum.MembershipType.Premium
        end,
        v9
    )
    local name = localUserModel and localUserModel.name or ""
    local displayName = localUserModel and localUserModel.displayName or ""
    local v10 = if not FFlagEnableBlackbirdCheck then false else a1.isRobloxSubscriber == true
    local createElement = React.createElement
    local View = Foundation.View
    local v11 = {
        tag = {
            ["auto-y size-full-0"] = true,
            ["row align-y-center gap-small"] = FFlagEnableFlyoutUncheckedBadge,
        },
        LayoutOrder = a1.layoutOrder,
    }
    local v12 = {}
    local createElement_2 = React.createElement
    local v13 = {
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        AutomaticSize = if not FFlagEnableFlyoutUncheckedBadge then
            Enum.AutomaticSize.XY
        else
            Enum.AutomaticSize.Y,
        LayoutOrder = if not FFlagEnableFlyoutUncheckedBadge then nil else 1,
        [React.Event.Activated] = v5,
    }
    local Tag = React.Tag
    v13[Tag] = if not FFlagLuaAppAddTestIdsForArrow then nil else getTestId("core-ui-flyout-profile-card")
    v12.ProfileCardButton = createElement_2(
        "TextButton",
        v13,
        {
            UIPadding = React.createElement(
                "UIPadding",
                {PaddingRight = UDim.new(0, v1.Padding.Small)}
            ),
            UIFlexItem = if not FFlagEnableFlyoutUncheckedBadge then
                nil
            else
                React.createElement(
                    "UIFlexItem",
                    {FlexMode = Enum.UIFlexMode.Fill}
                ),
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, v1.Gap.Medium),
                }
            ),
            UserAvatar = React.createElement(
                LoadableImage,
                {
                    useShimmerAnimationWhileLoading = true,
                    shouldHandleReloads = true,
                    LayoutOrder = 1,
                    Size = UDim2.new(0, v1.Size.Size_1600, 0, v1.Size.Size_1600),
                    BackgroundColor3 = v1.Color.Common.Shimmer.Color3,
                    BackgroundTransparency = v1.Color.Common.Shimmer.Transparency,
                    Image = v4,
                    cornerRadius = UDim.new(0.5, 0),
                }
            ),
            UserInfoContainer = React.createElement(
                Foundation.View,
                {
                    LayoutOrder = 2,
                    tag = {
                        col = true,
                        ["fill auto-y"] = FFlagEnableFlyoutUncheckedBadge,
                        ["position-center-left anchor-center-left auto-xy"] = not FFlagEnableFlyoutUncheckedBadge,
                    },
                },
                {
                    UsernameContainer = React.createElement(
                        Foundation.View,
                        {
                            LayoutOrder = 1,
                            tag = {
                                ["row gap-xsmall"] = true,
                                ["size-full-0 auto-y"] = FFlagEnableFlyoutUncheckedBadge,
                                ["position-center-left anchor-center-left auto-xy"] = not FFlagEnableFlyoutUncheckedBadge,
                            },
                        },
                        {
                            DisplayNameText = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 1,
                                    tag = {
                                        ["auto-xy text-title-medium content-emphasis text-align-x-left"] = true,
                                        ["shrink text-truncate-split"] = FFlagEnableFlyoutUncheckedBadge,
                                    },
                                    Text = displayName,
                                }
                            ),
                            PremiumIcon = if not (if not FFlagHidePremiumIconography then v6 and not v10 else false) then
                                nil
                            else
                                React.createElement(
                                    Icon,
                                    {
                                        LayoutOrder = 2,
                                        style = v1.Color.Content.Emphasis,
                                        name = BuilderIcons.Icon.Premium,
                                        size = IconSize.Small,
                                    }
                                ),
                            SubscriberBadge = if not v10 then
                                nil
                            else
                                React.createElement(
                                    Icon,
                                    {
                                        LayoutOrder = 3,
                                        style = v1.Color.Content.Emphasis,
                                        name = IconName.RobloxPlus,
                                        size = IconSize.Small,
                                    }
                                ),
                        }
                    ),
                    UserName = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = {
                                ["text-body-medium content-default text-align-x-left"] = true,
                                ["size-full-0 auto-y text-truncate-split"] = FFlagEnableFlyoutUncheckedBadge,
                                ["auto-xy"] = not FFlagEnableFlyoutUncheckedBadge,
                            },
                            Text = "@" .. name,
                        }
                    ),
                }
            ),
        }
    )
    v12.UncheckedBadge = if not FFlagEnableFlyoutUncheckedBadge or not v3 then
        nil
    else
        React.createElement(
            Badge,
            {LayoutOrder = 2, text = v2.Unchecked, variant = BadgeVariant.Neutral}
        )
    v12.SwitchAccountButton = if not a1.onSwitchAccountActivated then
        nil
    else
        React.createElement(
            ChevronSmallDownButton,
            {
                onActivated = v7,
                layoutOrder = if not FFlagEnableFlyoutUncheckedBadge then nil else 3,
            }
        )

    return createElement(View, v11, v12)
end