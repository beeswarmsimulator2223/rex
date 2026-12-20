-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.InspectAvatarSheet
-- Decompile time: 39.39 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local DisplayBackground = require(Parent.EditProfileBackground).DisplayBackground
local BuyActionBar = require(Parent.AvatarExperienceInspectAndBuy).Components.BuyActionBar
local Dash = require(Parent.Dash)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local AppFocusRoot = FocusNavigationUtils.AppFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local InputHandlers = require(Parent.InputHandlers)
local FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav
local FFlagProfileInspectAvatarBuyAll = require(ProfilePlatform.Flags.FFlagProfileInspectAvatarBuyAll)
local FFlagProfileInspectAvatarBackground = require(ProfilePlatform.Flags.FFlagProfileInspectAvatarBackground)
local FFlagProfileInspectAvatarSpin = require(Parent.SharedFlags).FFlagProfileInspectAvatarSpin
local FFlagProfileInspectAvatarSlideIn = require(Parent.SharedFlags).FFlagProfileInspectAvatarSlideIn
local View = Foundation.View
local Image = Foundation.Image
local Text = Foundation.Text
local IconButton = Foundation.IconButton
local Divider = Foundation.Divider
local Skeleton = Foundation.Skeleton
local ScrollView = Foundation.ScrollView
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local useTokens = Foundation.Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(ProfilePlatform.Common.Types)

local ItemDisplayHelpers = require(script.Parent.ItemDisplayHelpers)
local InspectAvatarUtils = require(script.Parent.InspectAvatarUtils)
local CatalogItemRowCardContainer = require(script.Parent.CatalogItemRowCardContainer)
local SpinnableAvatarViewportContainer = if not FFlagProfileInspectAvatarSpin then
    nil
else
    require(script.Parent.SpinnableAvatarViewport.SpinnableAvatarViewportContainer)

require(script.Parent.SlideIn.Types)
require(script.Parent.SpinnableAvatarViewport.Types)

local isItemPurchasable = InspectAvatarUtils.isItemPurchasable

return function(a1)
    -- Line: 99
    -- upvalues: FFlagProfileInspectAvatarSpin (val), useLocalization (val), ItemDisplayHelpers (val)
    -- upvalues: FFlagProfileInspectAvatarBackground (val), useTokens (val), React (val), Dash (val)
    -- upvalues: CatalogItemRowCardContainer (val), isItemPurchasable (val)
    -- upvalues: FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav (val), InputHandlers (val), View (val)
    -- upvalues: Image (val), SpinnableAvatarViewportContainer (val), DisplayBackground (val), IconButton (val)
    -- upvalues: IconName (val), IconSize (val), ButtonVariant (val), Text (val), Skeleton (val), Divider (val)
    -- upvalues: BuyActionBar (val), FFlagProfileInspectAvatarBuyAll (val), FFlagProfileInspectAvatarSlideIn (val)
    -- upvalues: ScrollView (val), ScrollBarVisibility (val), AppFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), FocusNavigationEventNameEnum (val)
    -- types: a1: table
    local createElement_39, id, openRowItem, v1, v2, v3
    local onBuyItem = if not FFlagProfileInspectAvatarSpin then nil else a1.onBuyItem
    local u1082 = useLocalization({
        buyItems = "Feature.Catalog.Label.BuyItems",
        buyWholeLook = "Feature.Profile.Header.BuyWholeLook",
        bundle = "Feature.Catalog.Label.Bundle",
        title = {"Feature.Profile.Header.InspectAndBuy", username = a1.username},
        buyHeader = {
            "Feature.Profile.Header.InspectAndBuy.BuySection",
            numberOfSelectedItems = a1.purchaseSummary.count,
            totalNumberOfItems = #a1.displayItems,
        },
    })
    local v4 = useLocalization(ItemDisplayHelpers.PRICE_STATUS_LOCALIZATION_KEYS)
    local XLarge = if not FFlagProfileInspectAvatarBackground then
        nil
    else
        useTokens().Padding.XLarge
    local u30 = useLocalization(ItemDisplayHelpers.ASSET_TYPE_LOCALIZATION_KEYS)
    local u34 = useLocalization(ItemDisplayHelpers.BUNDLE_TYPE_LOCALIZATION_KEYS)
    local useMemo = React.useMemo
    local v5 = {u1082.bundle, u30, u34}
    local v6 = useMemo(
        function() -- Line: 120; upvalues: u1082 (val), Dash (upval), u30 (val), u34 (val)
            return {bundle = u1082.bundle, assetTypeNames = Dash.join(u30, u34)}
        end,
        v5
    )
    local v7 = {}
    local v8 = nil
    local v9 = nil

    for i, j in a1.displayItems, v8, v9 do
        id = j.id
        v1 = ("item_%*"):format(id)
        createElement_39 = React.createElement
        v2 = {
            rowHeight = 72,
            asset = j,
            index = i,
            isChecked = a1.selectedItems[id] == true,
            isPurchasable = isItemPurchasable(j),
            localizedStrings = v6,
            priceStatusLocalized = v4,
            onToggleItem = a1.onToggleItem,
        }
        openRowItem = FFlagProfileInspectAvatarSpin and a1.openRowItem or a1.openItemDetails
        v2.openItemDetails = openRowItem
        v7[v1] = (createElement_39(CatalogItemRowCardContainer, v2))
    end

    if not FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav then
        v5 = nil
    else
        local useMemo_2 = React.useMemo
        v9 = {a1.onClose}
        v5 = useMemo_2(
            function() -- Line: 149; upvalues: InputHandlers (upval), a1 (val)
                return InputHandlers.onRelease(function(a1_2) -- Line: 150; upvalues: a1 (upval)
                    a1_2:cancel()
                    a1.onClose()
                end)
            end,
            v9
        )
    end

    v8 = {}
    local createElement = React.createElement
    local v10 = {
        Size = UDim2.new(1, -a1.cardWidth, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        Selectable = if not FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav then nil else false,
    }
    v10[React.Event.Activated] = a1.onDismiss
    v8.Scrim = createElement("TextButton", v10)
    local createElement_2 = React.createElement
    local v11 = View
    v10 = {
        tag = "col position-top-right anchor-top-right margin-bottom-small padding-x-xlarge bg-surface-0",
        Size = UDim2.new(0, a1.cardWidth, 1, 0),
    }
    local v12 = {
        StatusBarSpacer = if not (0 < a1.topOffset) then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "bg-surface-0",
                    LayoutOrder = 0,
                    Size = UDim2.new(1, 0, 0, a1.topOffset),
                }
            ),
    }
    local createElement_4 = React.createElement
    local v13 = {LayoutOrder = 1, Size = UDim2.new(1, 0, 0, a1.avatarViewportHeight)}
    v2 = {}
    v2.BackgroundClipper = if not FFlagProfileInspectAvatarBackground
        or a1.avatarBackgroundImage == nil then
        nil
    else
        React.createElement(
            View,
            {
                ClipsDescendants = true,
                ZIndex = 1,
                Size = UDim2.new(1, XLarge * 2, 1, 0),
                Position = UDim2.new(0, -XLarge, 0, 0),
            },
            {
                BackgroundImage = React.createElement(
                    Image,
                    {
                        Size = UDim2.fromScale(1.35, 1.35),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        Image = a1.avatarBackgroundImage,
                        ScaleType = Enum.ScaleType.Crop,
                    }
                ),
            }
        )
    local v14 = if not FFlagProfileInspectAvatarSpin or not onBuyItem then
        React.createElement(
            DisplayBackground,
            {
                height = a1.avatarViewportHeight,
                userId = tonumber(a1.profileId),
                userThumbnail = a1.avatarThumbnail,
            }
        )
    else
        React.createElement(
            SpinnableAvatarViewportContainer,
            {
                height = a1.avatarViewportHeight,
                userId = tonumber(a1.profileId),
                userThumbnail = a1.avatarThumbnail,
                displayItems = a1.displayItems,
                onBuyItem = onBuyItem,
                openItemDetails = a1.openItemDetails,
                controllerRef = a1.spinControllerRef,
                onSpinStarted = a1.onSpinStarted,
                onCalloutsShown = a1.onCalloutsShown,
            }
        )
    v2.Background = v14
    v2.TopBar = React.createElement(
        View,
        {
            tag = {
                ["row align-y-center"] = FFlagProfileInspectAvatarBackground,
                ["row align-y-center size-full-0 auto-y padding-small"] = not FFlagProfileInspectAvatarBackground,
            },
            Size = if not FFlagProfileInspectAvatarBackground then nil else UDim2.new(1, 0, 0, 56),
            Position = if not FFlagProfileInspectAvatarBackground then nil else UDim2.new(0, 10 - XLarge, 0, 0),
            ZIndex = if not FFlagProfileInspectAvatarSpin then 2 else 3,
        },
        {
            BackButtonCircle = if not FFlagProfileInspectAvatarBackground then
                nil
            else
                React.createElement(
                    View,
                    {tag = "radius-circle bg-over-media-0", Size = UDim2.fromOffset(36, 36)},
                    {
                        BackButton = React.createElement(
                            IconButton,
                            {
                                isCircular = true,
                                icon = IconName.ChevronLargeLeft,
                                size = IconSize.Small,
                                variant = ButtonVariant.Utility,
                                onActivated = a1.onClose,
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                            }
                        ),
                    }
                ),
            BackButton = if FFlagProfileInspectAvatarBackground then
                nil
            else
                React.createElement(
                    IconButton,
                    {
                        isCircular = true,
                        icon = IconName.ChevronLargeLeft,
                        size = IconSize.Medium,
                        variant = ButtonVariant.Utility,
                        onActivated = a1.onClose,
                    }
                ),
        }
    )
    v12.AvatarViewport = createElement_4(View, v13, v2)
    v12.Title = React.createElement(
        Text,
        {
            tag = "size-full-0 auto-y padding-y-small text-heading-small text-align-x-left",
            LayoutOrder = 2,
            Text = u1082.title,
        }
    )
    local createElement_14 = React.createElement
    v2 = {}
    local createElement_15 = React.createElement
    local v15 = {
        ScrollBarThickness = 0,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(0, 0, 0, 0),
    }
    local v16 = {
        ItemList = if a1.isLoading then
            nil
        else
            React.createElement(
                View,
                {tag = "col gap-large size-full-0 auto-y padding-bottom-large padding-top-medium"},
                v7
            ),
    }

    if not a1.isLoading then
        v3 = nil
    else
        local v17
        local createElement_16 = React.createElement
        local v18 = {}

        for k = 1, 4 do
            v17 = ("Shimmer%*"):format(k)
            v18[v17] = (React.createElement(
                Skeleton,
                {Size = UDim2.new(1, 0, 0, 72), LayoutOrder = k}
            ))
        end

        v3 = createElement_16(
            View,
            {tag = "col size-full-0 auto-y"},
            v18
        )
    end

    v16.LoadingShimmer = v3
    v2.ScrollContent = createElement_15("ScrollingFrame", v15, v16)
    v12.ScrollWrapper = createElement_14(
        View,
        {tag = "fill size-full-0", LayoutOrder = 3},
        v2
    )
    v12.FooterDivider = React.createElement(
        Divider,
        {LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 1)}
    )
    local createElement_19 = React.createElement
    v2 = {}
    local createElement_20 = React.createElement
    v15 = {
        priceLabel = {
            leftLabel = u1082.buyHeader,
            priceInRobux = tostring(a1.purchaseSummary.totalPrice),
        },
    }
    v16 = {}
    local buyWholeLook = if not FFlagProfileInspectAvatarBuyAll then
        u1082.buyItems
    else
        u1082.buyWholeLook
    v16.purchaseButtonText = buyWholeLook
    v16.onPurchase = a1.onBuyAll
    local isLoading = a1.isLoading or a1.purchaseSummary.count == 0
    v16.isDisabled = isLoading
    v16.variant = ButtonVariant.Emphasis
    v15.purchaseButtonProps = v16
    v2.ActionBar = createElement_20(BuyActionBar, v15)
    v12.Footer = createElement_19(
        View,
        {tag = "size-full-2500 bg-surface-0", LayoutOrder = 5},
        v2
    )
    v8.Sheet = createElement_2(v11, v10, v12)
    local slideIn = a1.slideIn

    if FFlagProfileInspectAvatarSlideIn and slideIn and onBuyItem then
        v11 = {
            Title = React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y padding-y-small text-heading-small text-align-x-left",
                    LayoutOrder = 2,
                    Text = u1082.title,
                }
            ),
        }
        local createElement_22 = React.createElement
        local v19 = {}
        local createElement_23 = React.createElement
        v14 = {
            tag = "size-full",
            scroll = {
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.fromScale(1, 0),
                ScrollingDirection = Enum.ScrollingDirection.Y,
                scrollBarVisibility = ScrollBarVisibility.None,
            },
        }
        local v20 = {
            ItemList = if a1.isLoading then
                nil
            else
                React.createElement(
                    View,
                    {tag = "col gap-large size-full-0 auto-y padding-bottom-large padding-top-medium"},
                    v7
                ),
        }

        if not a1.isLoading then
            v15 = nil
        else
            local v21
            local createElement_24 = React.createElement
            local v22 = {}

            for n = 1, 4 do
                v21 = ("Shimmer%*"):format(n)
                v22[v21] = (React.createElement(
                    Skeleton,
                    {Size = UDim2.new(1, 0, 0, 72), LayoutOrder = n}
                ))
            end

            v15 = createElement_24(
                View,
                {tag = "col size-full-0 auto-y"},
                v22
            )
        end

        v20.LoadingShimmer = v15
        v19.ScrollContent = createElement_23(ScrollView, v14, v20)
        v11.ScrollWrapper = createElement_22(
            View,
            {tag = "fill size-full-0", LayoutOrder = 3},
            v19
        )
        v11.FooterDivider = React.createElement(
            Divider,
            {LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 1)}
        )
        local createElement_27 = React.createElement
        v19 = {}
        local createElement_28 = React.createElement
        v14 = {
            priceLabel = {
                leftLabel = u1082.buyHeader,
                priceInRobux = tostring(a1.purchaseSummary.totalPrice),
            },
        }
        v20 = {}
        local buyWholeLook_2 = if not FFlagProfileInspectAvatarBuyAll then
            u1082.buyItems
        else
            u1082.buyWholeLook
        v20.purchaseButtonText = buyWholeLook_2
        v20.onPurchase = a1.onBuyAll
        local isLoading_2 = a1.isLoading or a1.purchaseSummary.count == 0
        v20.isDisabled = isLoading_2
        v20.variant = ButtonVariant.Emphasis
        v14.purchaseButtonProps = v20
        v19.ActionBar = createElement_28(BuyActionBar, v14)
        v11.Footer = createElement_27(
            View,
            {tag = "size-full-2500 bg-surface-0", LayoutOrder = 5},
            v19
        )
        v10 = {Scrim = v8.Scrim}
        local createElement_29 = React.createElement
        v19 = {tag = "size-full", ZIndex = 2, ref = slideIn.rootRef}
        v13 = {
            Hero = React.createElement(
                View,
                {ZIndex = 1, Position = slideIn.heroPosition, Size = slideIn.heroSize},
                {
                    Spin = React.createElement(
                        SpinnableAvatarViewportContainer,
                        {
                            height = a1.avatarViewportHeight,
                            userId = tonumber(a1.profileId),
                            userThumbnail = a1.avatarThumbnail,
                            displayItems = a1.displayItems,
                            onBuyItem = onBuyItem,
                            openItemDetails = a1.openItemDetails,
                            scene = slideIn.scene,
                            isClosing = slideIn.isClosing,
                            controllerRef = a1.spinControllerRef,
                            onSpinStarted = a1.onSpinStarted,
                            onCalloutsShown = a1.onCalloutsShown,
                        }
                    ),
                    BackButtonCircle = React.createElement(
                        View,
                        {
                            tag = "radius-circle bg-over-media-0",
                            ZIndex = 3,
                            Size = UDim2.fromOffset(36, 36),
                            Position = UDim2.fromOffset(12, 12),
                            Visible = not slideIn.isClosing,
                        },
                        {
                            BackButton = React.createElement(
                                IconButton,
                                {
                                    testId = "InspectAvatarHeroBackButton",
                                    isCircular = true,
                                    icon = IconName.ChevronLargeLeft,
                                    size = IconSize.Small,
                                    variant = ButtonVariant.Utility,
                                    onActivated = a1.onClose,
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Position = UDim2.fromScale(0.5, 0.5),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
        local createElement_34 = React.createElement
        v20 = {
            tag = "col padding-x-xlarge radius-large bg-surface-0",
            ZIndex = 2,
            Position = slideIn.panelPosition,
            Size = slideIn.panelSize,
        }
        local join = Dash.join
        v16 = {}
        local createElement_35 = React.createElement
        local v23 = {
            Size = UDim2.new(1, 0, 0, 20),
            BackgroundTransparency = 1,
            Active = true,
            LayoutOrder = 1,
        }
        v23[React.Event.InputBegan] = slideIn.onHandleInputBegan
        v16.Handle = createElement_35(
            "Frame",
            v23,
            {
                Grabber = React.createElement(
                    View,
                    {
                        tag = "position-center-center anchor-center-center radius-circle bg-shift-400",
                        Size = UDim2.fromOffset(36, 4),
                    }
                ),
            }
        )
        v13.Panel = createElement_34(View, v20, join(v16, v11))
        v10.SlideInRoot = createElement_29(View, v19, v13)
        v8 = v10
    end

    if FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav then
        return React.createElement(
            AppFocusRoot,
            {
                isAutoFocusRoot = true,
                isIsolated = true,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                customEventHandlers = {[FocusNavigationEventNameEnum.NavigateBack] = {handler = v5}},
            },
            v8
        )
    end

    return React.createElement(
        View,
        {Size = UDim2.fromScale(1, 1)},
        v8
    )
end