-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop
-- Decompile time: 2.16 ms

local FFlagEnableExperienceShopGlobalIcon = require(script.Flags.FFlagEnableExperienceShopGlobalIcon)
local FFlagEnableFreeTrialTopBarChip = require(script.Flags.FFlagEnableFreeTrialTopBarChip)

return {
    ["jest.config"] = script["jest.config"],
    ["jest.main.config"] = script["jest.main.config"],
    ["jest.mockDataModel.config"] = script["jest.mockDataModel.config"],
    ShopContainer = require(script.Components.ShopContainerWrapper.ShopContainer),
    ShopGlobalIcon = if not FFlagEnableExperienceShopGlobalIcon then
        nil
    else
        require(script.Components.ShopGlobalIcon),
    initiateShopItemPurchase = require(script.initiateShopItemPurchase),
    initShopGlobalIcon = if not FFlagEnableExperienceShopGlobalIcon then nil else require(script.initShopGlobalIcon),
    GetShopGlobalIconStore = if not FFlagEnableExperienceShopGlobalIcon then
        nil
    else
        require(script.Stores.GetShopGlobalIconStore),
    requestOpenToRobuxTab = require(script.Utils.requestOpenToRobuxTab),
    setOpenedFromBuyRobux = require(script.Utils.setOpenedFromBuyRobux),
    FFlagEnableExperienceShopGlobalIcon = FFlagEnableExperienceShopGlobalIcon,
    FFlagEnableShopPrefetch = require(script.Flags.FFlagEnableShopPrefetch),
    FFlagHideShopMenuOnFailure = require(script.Flags.FFlagHideShopMenuOnFailure),
    FFlagCenterInExperienceShopWindow = require(script.Flags.FFlagCenterInExperienceShopWindow),
    FFlagFixInExperienceShopCursorLock = require(script.Flags.FFlagFixInExperienceShopCursorLock),
    FFlagExperienceShopNewIconography = require(script.Flags.FFlagExperienceShopNewIconography),
    FFlagEnableFreeTrialShopMenuBadge = require(script.Flags.FFlagEnableFreeTrialShopMenuBadge),
    FFlagMenuBadgePreferFreeTrialOverOffer = require(script.Flags.FFlagMenuBadgePreferFreeTrialOverOffer),
    FFlagEnableFreeTrialBlueDot = require(script.Flags.FFlagEnableFreeTrialBlueDot),
    FFlagEnableFreeTrialTopBarChip = FFlagEnableFreeTrialTopBarChip,
    FreeTrialTopBarSlot = if not FFlagEnableFreeTrialTopBarChip then
        nil
    else
        require(script.Components.FreeTrialTopBarSlot),
}