-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.ShopContainerWrapper.ShopView
-- Decompile time: 20.12 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local UnifiedPurchaseCompletionModal = require(Parent.IAPExperience).UnifiedPurchaseCompletionModal
local FFlagShopRobuxPurchaseCompletionModal = require(InExperienceShop.Flags.FFlagShopRobuxPurchaseCompletionModal)
local View = Foundation.View
local Tabs = Foundation.Tabs
local FillBehavior = Foundation.Enums.FillBehavior
local useTokens = Foundation.Hooks.useTokens
local SharedFlags = require(Parent.SharedFlags)
local isSubjectToDesktopPolicies = SharedFlags.isSubjectToDesktopPolicies
local FFlagHideHeaderForBuyRobuxInExperienceShop = SharedFlags.FFlagHideHeaderForBuyRobuxInExperienceShop
local TopBar = require(InExperienceShop.Components.TopBar)
local ShopAbuseReportOverlay = if not SharedFlags.FFlagEnableReportingFlowForExperienceShop then
    nil
else
    require(InExperienceShop.Components.ShopAbuseReportOverlay)
local SearchInputContainer = require(InExperienceShop.Components.SearchInput.SearchInputContainer)
local OfferDetailsDialog = require(InExperienceShop.Components.OfferDialogs.OfferDetailsDialog)
local OfferTermsDialog = require(InExperienceShop.Components.OfferDialogs.OfferTermsDialog)
local TrialRedemptionErrorDialogContainer = require(InExperienceShop.Components.TrialRedemptionErrorDialog.TrialRedemptionErrorDialogContainer)
local ShopHomePageContainer = require(InExperienceShop.Components.ShopHomePage.ShopHomePageContainer)
local CategoryPageContainer = require(InExperienceShop.Components.CategoryPage.CategoryPageContainer)
local SearchResultsContainer = require(InExperienceShop.Components.SearchResultsPage.SearchResultsContainer)
local ItemDetailsContainer = require(InExperienceShop.Components.ItemDetails.ItemDetailsContainer)
local CreatorEarlyAccessBanner = require(InExperienceShop.Components.CreatorEarlyAccessBanner)
local DesktopOfferBanner = require(InExperienceShop.Components.DesktopOfferBanner)

require(InExperienceShop.Types)

local findSection = require(InExperienceShop.Utils.findSection)
local OfferDialogState = require(InExperienceShop.Components.OfferDialogs.OfferDialogState)

require(InExperienceShop.Hooks.useShopOfferChip)

local FFlagEnableCreatorEarlyAccessBannerInShop = require(InExperienceShop.Flags.FFlagEnableCreatorEarlyAccessBannerInShop)
local FFlagShopBlockClickPassThrough = require(InExperienceShop.Flags.FFlagShopBlockClickPassThrough)
local FFlagShowLargerOfferBannerOnDesktop2 = require(InExperienceShop.Flags.FFlagShowLargerOfferBannerOnDesktop2)
local FFlagLuaAppEnableGamePassFreeTrials = require(InExperienceShop.Flags.FFlagLuaAppEnableGamePassFreeTrials)

require(InExperienceShop.Hooks.useShopReportOverflow)

return function(a1)
    -- Line: 127
    -- upvalues: FFlagHideHeaderForBuyRobuxInExperienceShop (val), findSection (val)
    -- upvalues: FFlagShowLargerOfferBannerOnDesktop2 (val), isSubjectToDesktopPolicies (val), React (val), View (val)
    -- upvalues: SearchInputContainer (val), TopBar (val), DesktopOfferBanner (val)
    -- upvalues: FFlagShopBlockClickPassThrough (val), useTokens (val), FFlagEnableCreatorEarlyAccessBannerInShop (val)
    -- upvalues: CreatorEarlyAccessBanner (val), Tabs (val), FillBehavior (val), SearchResultsContainer (val)
    -- upvalues: ShopHomePageContainer (val), CategoryPageContainer (val), ItemDetailsContainer (val)
    -- upvalues: FFlagShopRobuxPurchaseCompletionModal (val), UnifiedPurchaseCompletionModal (val)
    -- upvalues: ShopAbuseReportOverlay (val), OfferDialogState (val), OfferDetailsDialog (val), OfferTermsDialog (val)
    -- upvalues: FFlagLuaAppEnableGamePassFreeTrials (val), TrialRedemptionErrorDialogContainer (val)
    -- types: a1: table
    local v1, v2
    local isSearchOpen = a1.isSearchOpen
    local v3 = not isSearchOpen and #a1.tabs > 0

    if FFlagHideHeaderForBuyRobuxInExperienceShop then
        v3 = v3 and not a1.hideTabs
    end

    local selectedItem = a1.selectedItem
    local v4 = true

    if a1.selectedCategoryId ~= "home" then
        v4 = findSection(a1.sections, a1.selectedCategoryId) == nil
    end

    local offerModal = a1.offer.offerModal
    local v5 = FFlagShowLargerOfferBannerOnDesktop2 and isSubjectToDesktopPolicies()
    local showOfferChip = v5
        and not isSearchOpen and v4 and a1.offer.showOfferChip and offerModal ~= nil
    local createElement = React.createElement
    local v6 = {
        Search = if not isSearchOpen then
            nil
        else
            React.createElement(
                SearchInputContainer,
                {
                    text = a1.searchQuery,
                    onTextChanged = a1.onSearchQueryChanged,
                    onSearchSubmit = a1.onSearchSubmit,
                    onBack = a1.onSearchCancel,
                }
            ),
    }

    if isSearchOpen then
        v1 = nil
    else
        local createElement_3 = React.createElement
        v2 = {
            onClose = a1.onClose,
            onSearchOpen = a1.onSearchOpen,
            isReportingEnabled = a1.isReportingEnabled,
            isContentPersonalizationEnabled = a1.isContentPersonalizationEnabled,
            isOverflowMenuOpen = a1.isOverflowMenuOpen,
            onOverflowActivated = a1.onOverflowActivated,
            onOverflowMenuClosed = a1.onOverflowMenuClosed,
            onMenuItemActivated = a1.onMenuItemActivated,
        }
        local showOfferChip_2 = a1.offer.showOfferChip and not v5
        v2.showOfferChip = showOfferChip_2
        v2.offerChipText = a1.offer.offerChipText
        v2.offerChipIcon = a1.offer.offerChipIcon
        v2.onOfferChipActivated = a1.offer.onOfferChipActivated
        v1 = createElement_3(TopBar, v2)
    end

    v6.TopBar = v1
    local v7 = createElement(
        View,
        {tag = "row align-y-center size-full-1200", LayoutOrder = 1},
        v6
    )
    local v8 = nil

    if showOfferChip and offerModal ~= nil then
        v8 = React.createElement(
            View,
            {tag = "size-full-0 auto-y padding-x-xlarge padding-top-medium", LayoutOrder = 4},
            {
                Banner = React.createElement(
                    DesktopOfferBanner,
                    {
                        testId = "DesktopOfferBanner",
                        text = a1.offer.offerBodyText,
                        icon = a1.offer.offerChipIcon,
                        link = if offerModal.termsAndConditions == nil then
                            nil
                        else
                            {
                                text = a1.offer.offerViewTermsText,
                                onActivated = a1.offer.onOfferViewTerms,
                            },
                    }
                ),
            }
        )
    end

    local v9 = FFlagShopBlockClickPassThrough()
    v6 = if not v9 then nil else useTokens()
    local createElement_6 = React.createElement
    v2 = {}
    v2.tag = {
        ["data-testid=ShopView"] = true,
        ["size-full"] = true,
        ["padding-x-large padding-top-medium"] = a1.fullScreen,
    }
    local v10 = {}
    local createElement_7 = React.createElement
    local v11 = if not v9 then
        {
            tag = "size-full radius-medium clip",
            backgroundStyle = {Color3 = a1.overMediaColor, Transparency = a1.overMediaTransparency},
        }
    else
        {
            Active = true,
            ClipsDescendants = true,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = a1.overMediaColor,
            BackgroundTransparency = a1.overMediaTransparency,
        }
    local v12 = {
        Corner = if not v9 then
            nil
        else
            React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, v6.Radius.Medium)}
            ),
    }
    local createElement_9 = React.createElement
    local v13 = {tag = "col size-full", Visible = selectedItem == nil}
    local v14 = {TopRow = v7}
    v14.EarlyAccessBanner = if not FFlagEnableCreatorEarlyAccessBannerInShop() or isSearchOpen then
        nil
    else
        React.createElement(
            View,
            {tag = "size-full-0 auto-y padding-x-xlarge", LayoutOrder = 2},
            {Banner = React.createElement(CreatorEarlyAccessBanner)}
        )
    v14.Categories = if not v3 then
        nil
    else
        React.createElement(
            View,
            {tag = "size-full-0 auto-y padding-x-xlarge", LayoutOrder = 3},
            {
                Tabs = React.createElement(
                    Tabs,
                    {
                        activeTabId = a1.selectedCategoryId,
                        onActivated = a1.onCategorySelected,
                        fillBehavior = FillBehavior.Fit,
                        tabs = a1.tabs,
                    }
                ),
            }
        )
    v14.OfferBanner = v8
    local createElement_13 = React.createElement
    local v15 = {
        tag = "col fill size-full-0 padding-top-medium",
        LayoutOrder = if not FFlagShowLargerOfferBannerOnDesktop2 then 4 else 5,
        onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
    }
    local v16 = {
        Search = if not isSearchOpen then
            nil
        else
            React.createElement(
                SearchResultsContainer,
                {
                    sections = a1.sections,
                    committedQuery = a1.committedQuery,
                    itemsPerRow = a1.itemsPerRow,
                    onItemActivated = a1.onItemActivated,
                }
            ),
    }
    v16.Home = if isSearchOpen then
        nil
    else
        React.createElement(
            ShopHomePageContainer,
            {
                sections = a1.sections,
                itemsPerRow = a1.itemsPerRow,
                onCategoryActivated = a1.onCategorySelected,
                onItemActivated = a1.onItemActivated,
                Visible = v4,
            }
        )
    v16.Category = if isSearchOpen or v4 then
        nil
    else
        React.createElement(
            CategoryPageContainer,
            {
                sections = a1.sections,
                sectionId = a1.selectedCategoryId,
                itemsPerRow = a1.itemsPerRow,
                onItemActivated = a1.onItemActivated,
            }
        )
    v14.PageSlot = createElement_13(View, v15, v16)
    v12.ShopLayer = createElement_9(View, v13, v14)
    v12.Details = if selectedItem == nil then
        nil
    else
        React.createElement(
            ItemDetailsContainer,
            {
                item = selectedItem,
                disableBuy = a1.selectedItemDisableBuy,
                onClose = a1.onDetailsClose,
            }
        )
    v10.Content = createElement_7(if not v9 then View else "Frame", v11, v12)
    v10.RobuxPurchaseSuccess = if not FFlagShopRobuxPurchaseCompletionModal
        or a1.robuxPurchaseSuccess == nil then
        nil
    else
        React.createElement(
            UnifiedPurchaseCompletionModal,
            {
                bodyText = a1.robuxPurchaseSuccess.bodyText,
                buttons = {
                    onActivated = a1.robuxPurchaseSuccess.onClose,
                    onClose = a1.robuxPurchaseSuccess.onClose,
                },
            }
        )
    v10.ReportOverlay = if not a1.topBarReportSession or not ShopAbuseReportOverlay then
        nil
    else
        React.createElement(
            ShopAbuseReportOverlay,
            {
                abuseVector = a1.topBarReportSession.abuseVector,
                targetId = a1.topBarReportSession.targetId,
                onClose = a1.onTopBarReportClose,
            }
        )
    v10.OfferDetails = if a1.offer.offerDialog ~= OfferDialogState.Details
        or a1.offer.offerModal == nil then
        nil
    else
        React.createElement(
            OfferDetailsDialog,
            {
                modal = a1.offer.offerModal,
                expirationTimeInUTC = a1.offer.offerExpirationTimeInUTC,
                onShopNow = a1.offer.onOfferShopNow,
                onViewTerms = a1.offer.onOfferViewTerms,
                onClose = a1.offer.onOfferDetailsClose,
            }
        )
    v10.OfferTerms = if a1.offer.offerDialog ~= OfferDialogState.Terms
        or a1.offer.offerModal == nil
            or a1.offer.offerModal.termsAndConditions == nil then
        nil
    else
        React.createElement(
            OfferTermsDialog,
            {
                terms = a1.offer.offerModal.termsAndConditions,
                onClose = a1.offer.onOfferTermsClose,
            }
        )
    v10.TrialRedemptionError = if not FFlagLuaAppEnableGamePassFreeTrials then
        nil
    else
        React.createElement(TrialRedemptionErrorDialogContainer)

    return createElement_6(View, v2, v10)
end