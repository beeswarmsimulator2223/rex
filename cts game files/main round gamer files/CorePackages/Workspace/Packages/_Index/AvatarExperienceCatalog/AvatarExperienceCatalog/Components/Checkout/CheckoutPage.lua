-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Checkout.CheckoutPage
-- Decompile time: 28.28 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Responsive = require(Parent.Responsive)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local tutils = require(Parent.tutils)
local SharedFlags = require(Parent.SharedFlags)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local RobloxSubscriptionPurchaseApp = require(Parent.RobloxSubscriptionPurchaseApp)
local BlackbirdUpsellBanner = RobloxSubscriptionPurchaseApp.Components.BlackbirdUpsellBanner
local SurfaceName = RobloxSubscriptionPurchaseApp.SurfaceName
local SurfaceContext = RobloxSubscriptionPurchaseApp.SurfaceContext
local Constants = AvatarExperienceCommon.Constants
local OfferExpiryBadge = AvatarExperienceCommon.Components.OfferExpiryBadge
local CheckoutPageHeader = require(AvatarExperienceCatalog.Components.Checkout.CheckoutPageHeader)
local CheckoutPageBody = require(AvatarExperienceCatalog.Components.Checkout.CheckoutPageBody)
local CheckoutBuyButton = require(AvatarExperienceCatalog.Components.Checkout.CheckoutBuyButton)
local CheckoutTotalLines = require(AvatarExperienceCatalog.Components.Checkout.CheckoutTotalLines)
local CheckoutUnavailableButton = require(AvatarExperienceCatalog.Components.Checkout.CheckoutUnavailableButton)

require(AvatarExperienceCatalog.Api.PostCartPricingForOffers.CartPricingForOffersTypes)

local FFlagAXMISWithBlackbird = SharedFlags.FFlagAXMISWithBlackbird
local FFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane
local FFlagAXEnableExpiredUserLookCheckout = AvatarExperienceFlags.FFlagAXEnableExpiredUserLookCheckout
local FFlagAXMISSmallUIChanges = AvatarExperienceFlags.FFlagAXMISSmallUIChanges
local FFlagAXMISWithOffers = AvatarExperienceFlags.FFlagAXMISWithOffers
local FFlagAXDurables2Option = AvatarExperienceFlags.FFlagAXDurables2Option
local FFlagAXUpdateOffersEndsUIWithBadge = AvatarExperienceFlags.FFlagAXUpdateOffersEndsUIWithBadge
local SplitPaneStore = if not FFlagEnableSplitPane then
    nil
else
    require(Parent.SplitPane).SplitPaneStore
local useSignalState = if not FFlagEnableSplitPane then
    nil
else
    require(Parent.SignalsReact).useSignalState

local function selectDeviceOrientation(a1) -- Line: 46
    return a1.DeviceOrientation
end

local function selectStatusBarHeight(a1) -- Line: 73
    if a1 and a1.TopBar and a1.TopBar.statusBarHeight then
        return a1.TopBar.statusBarHeight
    end

    return 0
end

local function u102()
    -- Line: 77
    -- upvalues: RobloxSubscriptionPurchaseApp (val), SurfaceName (val), SurfaceContext (val)
    RobloxSubscriptionPurchaseApp.initiateRobloxSubscriptionPurchase(
        {showBackButton = true},
        {
            onFlowComplete = function(a1) -- Line: 81
            end,
        },
        nil,
        SurfaceName.CatalogMultiItemCheckoutPage,
        SurfaceContext.InApp,
        nil,
        nil
    )
end

return React.memo(
    function(a1)
        -- Line: 87
        -- upvalues: Parent (val), Foundation (val), FFlagEnableSplitPane (val), useSignalState (val)
        -- upvalues: SplitPaneStore (val), useSelector (val), selectDeviceOrientation (val), Responsive (val)
        -- upvalues: selectStatusBarHeight (val), useLocalization (val), FFlagAXMISWithOffers (val), React (val)
        -- upvalues: Constants (val), FFlagAXUpdateOffersEndsUIWithBadge (val), OfferExpiryBadge (val)
        -- upvalues: FFlagAXMISWithBlackbird (val), CheckoutPageHeader (val), CheckoutPageBody (val)
        -- upvalues: FFlagAXEnableExpiredUserLookCheckout (val), FFlagAXDurables2Option (val), Cryo (val)
        -- upvalues: CheckoutTotalLines (val), tutils (val), FFlagAXMISSmallUIChanges (val), CheckoutBuyButton (val)
        -- upvalues: CheckoutUnavailableButton (val), BlackbirdUpsellBanner (val), u102 (val)
        local v1, v2, v3, v4, v5
        local IAPExperience = require(Parent.IAPExperience)
        local PurchasePrompt = require(Parent.PurchasePrompt)
        local u12 = Foundation.Hooks.useTokens()
        local v6 = if not FFlagEnableSplitPane then
            false
        else
            useSignalState(SplitPaneStore.getStore().getIsBreakpointEnabled)
        local v7 = if not FFlagEnableSplitPane then
            nil
        else
            useSignalState(SplitPaneStore.getStore().getSupportWidthFraction)
        local v8 = useSelector(selectDeviceOrientation)
        local v9 = (if not FFlagEnableSplitPane then
            v8
        else
            if not v6 then v8 else Responsive.Keys.Landscape)
            == Responsive.Keys.Portrait
        local v10 = useSelector(selectStatusBarHeight)
        local v11 = useLocalization({
            buyLabel = "Feature.Catalog.Action.Buy",
            wearAfterPurchaseLabel = "Feature.Catalog.Checkout.WearAfterPurchase",
            addToMyAvatarsLabel = "Feature.Avatar.Label.Title.AddToMyAvatars",
            addToMyMakeupLooksLabel = "Feature.Avatar.Label.Title.AddToMyMakeupLooks",
            saveOptionsLabel = if not FFlagAXMISWithOffers then nil else "Feature.Catalog.Label.SaveOptions",
        })
        local useMemo = React.useMemo
        local v12 = {a1.cartItems}
        local v13 = useMemo(
            function() -- Line: 116; upvalues: a1 (val), Constants (upval)
                for i, j in a1.cartItems do
                    if not Constants.MAKEUP_LOOK_ASSET_TYPES[j.itemSubType] then
                        return true
                    end
                end

                return false
            end,
            v12
        )
        local LANDSCAPE_SCENE_WIDTH_PERCENTAGE = if not FFlagEnableSplitPane then
            Constants.LANDSCAPE_SCENE_WIDTH_PERCENTAGE
        else
            if not v6 then Constants.LANDSCAPE_SCENE_WIDTH_PERCENTAGE else v7
        local LANDSCAPE_UI_WIDTH_PERCENTAGE = if not FFlagEnableSplitPane then
            Constants.LANDSCAPE_UI_WIDTH_PERCENTAGE
        else
            if not v6 then Constants.LANDSCAPE_UI_WIDTH_PERCENTAGE else 1 - v7
        local v14 = if not v9 then
            UDim2.fromScale(LANDSCAPE_SCENE_WIDTH_PERCENTAGE, 1)
        else
            UDim2.fromScale(1, 1)
        local v15 = if not v9 then
            UDim2.fromScale(LANDSCAPE_UI_WIDTH_PERCENTAGE, 0)
        else
            UDim2.fromScale(0, 0)
        local useMemo_2 = React.useMemo
        local v16 = {a1.offersAvailable, a1.handleDeselectOfferId}
        local v17 = useMemo_2(
            function()
                -- Line: 135
                -- upvalues: FFlagAXMISWithOffers (upval), a1 (val), React (upval)
                -- upvalues: FFlagAXUpdateOffersEndsUIWithBadge (upval), Foundation (upval), u12 (val)
                -- upvalues: OfferExpiryBadge (upval)
                if not FFlagAXMISWithOffers then
                    return nil
                end

                local v1 = {}

                if a1.offersAvailable then
                    local createElement, v2, v3, v4, v5
                    local v6 = nil
                    local v7 = nil

                    for i, j in a1.offersAvailable, v6, v7 do
                        v4 = "Offer_" .. i
                        createElement = React.createElement
                        v5 = {
                            Text = "",
                            AutomaticSize = Enum.AutomaticSize.XY,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Selectable = false,
                            LayoutOrder = 0,
                        }

                        v5[React.Event.Activated] = function() -- Line: 153; upvalues: a1 (upval), i (val)
                            if a1.handleDeselectOfferId then
                                a1.handleDeselectOfferId(i)
                            end
                        end

                        v2 = {}

                        if not FFlagAXUpdateOffersEndsUIWithBadge then
                            v3 = React.createElement(
                                Foundation.View,
                                {
                                    tag = "row gap-medium auto-xy align-y-center",
                                    Position = UDim2.fromOffset(u12.Stroke.Standard, 0),
                                },
                                {
                                    Checkbox = React.createElement(
                                        Foundation.Checkbox,
                                        {
                                            label = "",
                                            LayoutOrder = 1,
                                            isChecked = j.selected,
                                            onActivated = function() -- Line: 190; upvalues: a1 (upval), i (val)
                                                if a1.handleDeselectOfferId then
                                                    a1.handleDeselectOfferId(i)
                                                end
                                            end,
                                            size = Foundation.Enums.InputSize.Small,
                                        }
                                    ),
                                    Label = React.createElement(
                                        Foundation.Text,
                                        {
                                            RichText = true,
                                            tag = "text-body-small content-default auto-xy",
                                            LayoutOrder = 2,
                                            Text = "<b>" .. j.localizedDescription .. "</b>",
                                        }
                                    ),
                                }
                            )
                        else
                            v3 = React.createElement(
                                Foundation.View,
                                {
                                    tag = "row gap-medium auto-xy align-y-center",
                                    Position = UDim2.fromOffset(u12.Stroke.Standard, 0),
                                },
                                {
                                    Checkbox = React.createElement(
                                        Foundation.Checkbox,
                                        {
                                            LayoutOrder = 1,
                                            label = j.localizedDescription,
                                            isChecked = j.selected,
                                            onActivated = function() -- Line: 168; upvalues: a1 (upval), i (val)
                                                if a1.handleDeselectOfferId then
                                                    a1.handleDeselectOfferId(i)
                                                end
                                            end,
                                            size = Foundation.Enums.InputSize.Small,
                                        }
                                    ),
                                    ExpiryBadge = if not j.expirationTimeUtc then
                                        nil
                                    else
                                        React.createElement(
                                            OfferExpiryBadge,
                                            {
                                                layoutOrder = 2,
                                                expirationTimeInUTC = j.expirationTimeUtc,
                                            }
                                        ),
                                }
                            )
                        end

                        v2.Content = v3
                        v1[v4] = (createElement("TextButton", v5, v2))
                    end
                end

                return v1
            end,
            v16
        )

        if not FFlagAXMISWithBlackbird then
            local createElement_24 = React.createElement
            local v18 = {
                BackgroundTransparency = 0,
                BackgroundColor3 = u12.Color.Surface.Surface_0.Color3,
                BorderSizePixel = 0,
                Transparency = 1,
            }
            v2 = if not FFlagEnableSplitPane then nil else "data-testid=CheckoutPage"
            v18[React.Tag] = v2
            v18.Size = v14
            v18.Position = v15
            v18.Active = true
            v18.Visible = a1.isVisible
            v18.SelectionGroup = true
            v18.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
            v18.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
            v1 = {
                UIPadding = React.createElement(
                    "UIPadding",
                    {PaddingTop = UDim.new(0, v10)}
                ),
            }
            v1.ListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            )
            v1.CheckoutPageHeader = React.createElement(
                Foundation.View,
                {
                    tag = "size-full-0 auto-y",
                    LayoutOrder = 1,
                    testId = "CheckoutPageHeaderContainer",
                    isDisabled = not a1.isVisible,
                },
                {Header = React.createElement(CheckoutPageHeader)}
            )
            local createElement_28 = React.createElement
            local ScrollView_2 = Foundation.ScrollView
            local v19 = {
                LayoutOrder = 2,
                isDisabled = a1.isPurchasing,
                scroll = {
                    scrollBarVisibility = Foundation.Enums.Visibility.None,
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    CanvasSize = UDim2.fromScale(0, 1),
                },
                flexItem = {FlexMode = Enum.UIFlexMode.Fill},
                Size = UDim2.fromScale(1, 1),
                selection = {Selectable = false},
            }
            v3 = {}
            local createElement_29 = React.createElement
            local v20 = {cartItems = a1.cartItems, erroredItemCount = a1.erroredItemCount}
            v3.CheckoutPageBody = createElement_29(CheckoutPageBody, v20)
            v1.CheckoutPageBodyScrollView = createElement_28(ScrollView_2, v19, v3)

            if not FFlagAXEnableExpiredUserLookCheckout or not a1.hideBuyOptions then
                local createElement_30 = React.createElement
                local View_9 = Foundation.View
                v3 = {
                    CheckoutPageWearAfterPurchase = React.createElement(
                        Foundation.Checkbox,
                        {
                            LayoutOrder = 1,
                            label = v11.wearAfterPurchaseLabel,
                            size = Foundation.Enums.InputSize.Small,
                            isChecked = a1.isWearAfterPurchaseChecked,
                            onActivated = a1.onWearAfterPurchaseToggle,
                            isDisabled = a1.isPurchasing,
                        }
                    ),
                }
                local createElement_32 = React.createElement
                local Checkbox_6 = Foundation.Checkbox
                v20 = {LayoutOrder = 2}
                local addToMyAvatarsLabel_3 = if not v13 then
                    v11.addToMyMakeupLooksLabel
                else
                    v11.addToMyAvatarsLabel
                v20.label = addToMyAvatarsLabel_3
                v20.size = Foundation.Enums.InputSize.Small
                v20.isChecked = a1.isAddToMyAvatarsChecked
                v20.onActivated = a1.onAddToMyAvatarsToggle
                v20.isDisabled = a1.isPurchasing
                v3.AddToMyAvatars = createElement_32(Checkbox_6, v20)
                v2 = createElement_30(
                    View_9,
                    {
                        tag = "size-full-0 auto-y col gap-medium padding-x-xxlarge padding-y-medium",
                        LayoutOrder = 3,
                    },
                    v3
                )
            else
                v2 = nil
            end

            v1.CheckoutPageBuyOptions = v2
            v1.CheckoutPageBuyBorder = React.createElement(
                Foundation.View,
                {
                    LayoutOrder = 4,
                    Size = UDim2.new(1, 0, 0, 1),
                    backgroundStyle = u12.Color.Stroke.Muted,
                }
            )
            local createElement_34 = React.createElement
            local View_11 = Foundation.View
            v19 = {
                tag = "size-full-0 auto-y col gap-medium padding-xxlarge",
                LayoutOrder = 5,
                isDisabled = a1.isPurchasing,
            }
            v3 = {
                CheckoutTotalLines = React.createElement(
                    CheckoutTotalLines,
                    {
                        userRobuxBalance = 0,
                        itemCount = tutils.fieldCount(a1.cartItems),
                        totalPrice = a1.purchasableItemsTotalPriceInRobux,
                        totalOriginalPrice = a1.purchasableItemsTotalOriginalPriceInRobux,
                    }
                ),
            }
            v4 = if not a1.canPurchase then
                React.createElement(
                    CheckoutUnavailableButton,
                    {onActivated = a1.onUnavailableButtonActivated, label = v11.buyLabel}
                )
            else
                React.createElement(
                    CheckoutBuyButton,
                    {
                        onCheckoutButtonActivated = a1.onCheckoutButtonActivated,
                        isPurchasing = a1.isPurchasing,
                        label = v11.buyLabel,
                    }
                )
            v3.CheckoutBuyButton = v4
            v1.CheckoutPageBuySection = createElement_34(View_11, v19, v3)

            return createElement_24("Frame", v18, v1)
        end

        local v21 = PurchasePrompt.Utils.getBlackbirdUpsellBannerProductInfo(a1.robloxSubscriptionProducts)
        local createElement = React.createElement
        v1 = {
            BackgroundTransparency = 0,
            BackgroundColor3 = u12.Color.Surface.Surface_0.Color3,
            BorderSizePixel = 0,
            Transparency = 1,
        }
        local v22 = if not FFlagEnableSplitPane then nil else "data-testid=CheckoutPage"
        v1[React.Tag] = v22
        v1.Size = v14
        v1.Position = v15
        v1.Active = true
        v1.Visible = a1.isVisible
        v1.SelectionGroup = true
        v1.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
        v1.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
        v2 = {
            UIPadding = React.createElement(
                "UIPadding",
                {PaddingTop = UDim.new(0, v10)}
            ),
        }
        v2.ListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        )
        v2.CheckoutPageHeader = React.createElement(
            Foundation.View,
            {
                tag = "size-full-0 auto-y",
                LayoutOrder = 1,
                testId = "CheckoutPageHeaderContainer",
                isDisabled = not a1.isVisible,
            },
            {Header = React.createElement(CheckoutPageHeader)}
        )
        local createElement_5 = React.createElement
        local ScrollView = Foundation.ScrollView
        v3 = {LayoutOrder = 2, isDisabled = a1.isPurchasing}
        v3.scroll = {
            scrollBarVisibility = Foundation.Enums.Visibility.None,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.fromScale(0, 1),
        }
        v3.flexItem = {FlexMode = Enum.UIFlexMode.Fill}
        v3.Size = UDim2.fromScale(1, 1)
        v3.selection = {Selectable = false}
        v4 = {
            ListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
        }
        local createElement_7 = React.createElement
        local View_2 = Foundation.View
        local v23 = {}
        local createElement_8 = React.createElement
        local v24 = {cartItems = a1.cartItems, erroredItemCount = a1.erroredItemCount}
        v23.Body = createElement_8(CheckoutPageBody, v24)
        v4.CheckoutPageBody = createElement_7(
            View_2,
            {tag = "size-full-0 auto-y", LayoutOrder = 1},
            v23
        )

        if not FFlagAXEnableExpiredUserLookCheckout or not a1.hideBuyOptions then
            local v25
            local createElement_10 = React.createElement
            local View_4 = Foundation.View
            v23 = {
                OfferCheckboxes = if not FFlagAXMISWithOffers or not v17 then
                    nil
                else
                    if not (#Cryo.Dictionary.keys(v17) > 0) then
                        nil
                    else
                        React.createElement(React.Fragment, nil, v17),
            }
            v23.CheckoutPageWearAfterPurchase = if FFlagAXMISWithOffers then
                nil
            else
                React.createElement(
                    Foundation.Checkbox,
                    {
                        LayoutOrder = 1,
                        label = v11.wearAfterPurchaseLabel,
                        size = Foundation.Enums.InputSize.Small,
                        isChecked = a1.isWearAfterPurchaseChecked,
                        onActivated = a1.onWearAfterPurchaseToggle,
                        isDisabled = a1.isPurchasing,
                    }
                )

            if FFlagAXMISWithOffers then
                v25 = nil
            else
                local createElement_12 = React.createElement
                local Checkbox_2 = Foundation.Checkbox
                v24 = {LayoutOrder = 2}
                local addToMyAvatarsLabel = if not v13 then
                    v11.addToMyMakeupLooksLabel
                else
                    v11.addToMyAvatarsLabel
                v24.label = addToMyAvatarsLabel
                v24.size = Foundation.Enums.InputSize.Small
                v24.isChecked = a1.isAddToMyAvatarsChecked
                v24.onActivated = a1.onAddToMyAvatarsToggle
                v24.isDisabled = a1.isPurchasing
                v25 = createElement_12(Checkbox_2, v24)
            end

            v23.AddToMyAvatars = v25

            if not FFlagAXMISWithOffers then
                v25 = nil
            else
                local createElement_13 = React.createElement
                local View_5 = Foundation.View
                v24 = {
                    tag = "row align-y-center auto-xy",
                    LayoutOrder = 1,
                    onActivated = a1.onSaveOptionsOpenToggle,
                    stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                }
                local v26 = {
                    Label = React.createElement(
                        Foundation.Text,
                        {
                            tag = "auto-xy text-body-small",
                            LayoutOrder = 1,
                            Text = v11.saveOptionsLabel,
                        }
                    ),
                }
                local createElement_15 = React.createElement
                local Icon = Foundation.Icon
                local v27 = {LayoutOrder = 2}
                local ChevronSmallUp = if not a1.isSaveOptionsOpen then
                    Foundation.Enums.IconName.ChevronSmallDown
                else
                    Foundation.Enums.IconName.ChevronSmallUp
                v27.name = ChevronSmallUp
                v27.size = Foundation.Enums.IconSize.Medium
                v26.Chevron = createElement_15(Icon, v27)
                v25 = createElement_13(View_5, v24, v26)
            end

            v23.SaveOptions = v25
            v23.WearAfterPurchaseCheckbox = if not FFlagAXMISWithOffers or not a1.isSaveOptionsOpen then
                nil
            else
                React.createElement(
                    Foundation.Checkbox,
                    {
                        LayoutOrder = 2,
                        label = v11.wearAfterPurchaseLabel,
                        size = Foundation.Enums.InputSize.Small,
                        isChecked = a1.isWearAfterPurchaseChecked,
                        onActivated = a1.onWearAfterPurchaseToggle,
                        isDisabled = a1.isPurchasing,
                    }
                )

            if not FFlagAXMISWithOffers or not a1.isSaveOptionsOpen then
                v25 = nil
            else
                local createElement_17 = React.createElement
                local Checkbox_4 = Foundation.Checkbox
                v24 = {LayoutOrder = 3}
                local addToMyAvatarsLabel_2 = if not v13 then
                    v11.addToMyMakeupLooksLabel
                else
                    v11.addToMyAvatarsLabel
                v24.label = addToMyAvatarsLabel_2
                v24.size = Foundation.Enums.InputSize.Small
                v24.isChecked = a1.isAddToMyAvatarsChecked
                v24.onActivated = a1.onAddToMyAvatarsToggle
                v24.isDisabled = a1.isPurchasing
                v25 = createElement_17(Checkbox_4, v24)
            end

            v23.AddToMyAvatarsCheckbox = v25
            v5 = createElement_10(
                View_4,
                {
                    LayoutOrder = 3,
                    tag = if not FFlagAXDurables2Option then
                        "col gap-medium size-full-0 auto-y padding-x-xxlarge padding-bottom-medium padding-top-xxlarge"
                    else
                        "col gap-medium size-full-0 auto-y padding-x-xxlarge padding-bottom-medium",
                },
                v23
            )
        else
            v5 = React.createElement(
                Foundation.View,
                {
                    LayoutOrder = 3,
                    tag = if not FFlagAXDurables2Option then
                        "col gap-medium size-full-0 auto-y padding-x-xxlarge padding-bottom-medium padding-top-xxlarge"
                    else
                        "col gap-medium size-full-0 auto-y padding-x-xxlarge padding-bottom-medium",
                },
                {
                    OfferCheckboxes = if not FFlagAXMISWithOffers or not v17 then
                        nil
                    else
                        if not (#Cryo.Dictionary.keys(v17) > 0) then
                            nil
                        else
                            React.createElement(React.Fragment, nil, v17),
                }
            )
        end

        v4.CheckoutPageBuyOptions = v5
        v2.CheckoutPageBodyScrollView = createElement_5(ScrollView, v3, v4)
        local createElement_18 = React.createElement
        local View_6 = Foundation.View
        v3 = {
            tag = "col gap-medium size-full-0 auto-y padding-x-xxlarge padding-bottom-xxlarge padding-top-medium",
            LayoutOrder = 4,
            isDisabled = a1.isPurchasing,
        }
        v4 = {
            CheckoutTotalLines = React.createElement(
                CheckoutTotalLines,
                {
                    userRobuxBalance = 0,
                    itemCount = tutils.fieldCount(a1.cartItems),
                    totalPrice = a1.purchasableItemsTotalPriceInRobux,
                    totalOriginalPrice = a1.purchasableItemsTotalOriginalPriceInRobux,
                    LayoutOrder = if not FFlagAXMISSmallUIChanges then 1 else 2,
                }
            ),
        }
        v4.DiscountSummary = if not a1.discountSummaryProps then
            nil
        else
            React.createElement(
                Foundation.View,
                {
                    tag = "size-full-0 auto-y",
                    LayoutOrder = if not FFlagAXMISSmallUIChanges then 2 else 1,
                },
                {
                    Content = React.createElement(IAPExperience.DiscountSummary, a1.discountSummaryProps),
                }
            )
        v5 = if not a1.canPurchase then
            React.createElement(
                CheckoutUnavailableButton,
                {
                    LayoutOrder = 3,
                    onActivated = a1.onUnavailableButtonActivated,
                    label = v11.buyLabel,
                }
            )
        else
            React.createElement(
                CheckoutBuyButton,
                {
                    LayoutOrder = 3,
                    onCheckoutButtonActivated = a1.onCheckoutButtonActivated,
                    isPurchasing = a1.isPurchasing,
                    label = v11.buyLabel,
                }
            )
        v4.CheckoutBuyButton = v5
        v4.BlackbirdUpsellBanner = if not a1.shouldShowBlackbirdUpsellBanner or not v21 then
            nil
        else
            React.createElement(
                BlackbirdUpsellBanner,
                {LayoutOrder = 4, productInfo = v21, onActivated = u102}
            )
        v2.CheckoutPageBuySection = createElement_18(View_6, v3, v4)

        return createElement("Frame", v1, v2)
    end,
    tutils.deepEqual
)