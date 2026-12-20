-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy
-- Decompile time: 10.39 ms

local Parent = script.Parent
require(script.Types)

local PriceStatus = require(script.Enums.PriceStatus)
local useViewBreakpoints = require(script.Hooks.useViewBreakpoints)
local useResponsivePanelLayoutProps = require(script.Components.useResponsivePanelLayoutProps)
local useInspectAndBuyFocusNavigation = require(script.Hooks.useInspectAndBuyFocusNavigation)
local ViewType = require(script.Enums.ViewType)
local InspectAndBuyVersion = require(script.Enums.InspectAndBuyVersion)
local Constants = require(script.Constants)
local BuyActionBar = require(script.Components.Common.BuyActionBar)
local FFlagSocialEnableProfileInspectAndBuy = (require(Parent.SharedFlags)).FFlagSocialEnableProfileInspectAndBuy
local FFlagAXIaBEnableShopContext = (require(Parent.AvatarExperienceFlags)).FFlagAXIaBEnableShopContext
local v1 = FFlagSocialEnableProfileInspectAndBuy or FFlagAXIaBEnableShopContext

require(script.Stores.createItemSelectionStore)

local getTryOnItemsTotalPrice = require(script.Utils.getTryOnItemsTotalPrice)
local selectItemDataForTryOnItems = require(script.Utils.selectItemDataForTryOnItems)

return {
    Enums = {PriceStatus = PriceStatus, ViewType = ViewType, InspectAndBuyVersion = InspectAndBuyVersion},
    Utils = {
        getPriceStatus = require(script.Utils.getPriceStatus),
        getPriceStatusInShop = if not v1 then nil else require(script.Utils.getPriceStatusInShop),
        getPriceLineContent = if not v1 then nil else require(script.Utils.getPriceLineContent),
        getViewType = require(script.Utils.getViewType),
        applyTryOnItemToHumanoidDescription = require(script.Utils.applyTryOnItemToHumanoidDescription),
        convertAssetInfoToItemData = require(script.Utils.convertAssetInfoToItemData),
        convertBundleInfoToItemData = require(script.Utils.convertBundleInfoToItemData),
        itemDetailsUtils = require(script.Utils.itemDetailsUtils),
        buildBulkPurchaseAnalyticsPayload = require(script.Utils.buildBulkPurchaseAnalyticsPayload),
        buildItemDataFromAXRodux = require(script.Utils.buildItemDataFromAXRodux),
        getTryOnItemsTotalPrice = getTryOnItemsTotalPrice,
        selectItemDataForTryOnItems = selectItemDataForTryOnItems,
        formatNumber = require(script.Utils.formatNumber),
    },
    Hooks = {
        useViewBreakpoints = useViewBreakpoints,
        useResponsivePanelLayoutProps = useResponsivePanelLayoutProps,
        useInspectAndBuyFocusNavigation = useInspectAndBuyFocusNavigation,
    },
    Components = {
        BuyActionBar = BuyActionBar,
        ResponsivePanelLayout = require(script.Components.Common.ResponsivePanelLayout),
        SelectableItemCardRow = require(script.Components.Common.SelectableItemCardRow.SelectableCardRowContainer),
        SelectableItemCardList = require(script.Components.Common.SelectableItemCardList.SelectableItemCardList),
    },
    Contexts = {ItemSelectionStoreContext = require(script.Contexts.ItemSelectionStoreContext)},
    Constants = Constants,
    ["jest.config"] = script["jest.config"],
}