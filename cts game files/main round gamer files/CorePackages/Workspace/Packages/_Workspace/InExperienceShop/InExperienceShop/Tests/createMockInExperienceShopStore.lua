-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Tests.createMockInExperienceShopStore
-- Decompile time: 3.94 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local jest = (require(Parent.Dev.JestGlobals)).jest
local Promise = require(Parent.Promise)
local Signals = require(Parent.Signals)
local Constants = require(InExperienceShop.Constants)

require(InExperienceShop.Types)
require(InExperienceShop.Api.BonusPromotionEligibility)

return function() -- Line: 83; upvalues: Signals (val), Constants (val), jest (val), Promise (val)
    local v1, v2 = Signals.createSignal({})
    local v3, v4 = Signals.createSignal({})
    local v5, v6 = Signals.createSignal(false)
    local v7, v8 = Signals.createSignal(nil)
    local v9, v10 = Signals.createSignal({})
    local v11, v12 = Signals.createSignal({available = {}, active = {}, redeemed = {}})
    local settled, settled_2 = Signals.createSignal("settled")
    local v13, v14 = Signals.createSignal({})
    local v15, v16 = Signals.createSignal(nil)
    local v17, v18 = Signals.createSignal(0)
    local v19, v20 = Signals.createSignal(false)
    local v21, v22 = Signals.createSignal(nil)
    local v23, u67 = Signals.createSignal(nil)
    local v24, v25 = Signals.createSignal({})
    local v26, v27 = Signals.createSignal(Constants.MIN_COLUMNS)
    local v28, v29 = Signals.createSignal(false)
    local v30, v31 = Signals.createSignal(false)
    local v32, u93 = Signals.createSignal(nil)

    return {
        store = {
            getCategories = v1,
            getSections = v3,
            getLoading = v5,
            getError = v7,
            getOwnership = v9,
            getTrialAvailabilities = v11,
            getTrialAvailabilityPhase = settled,
            getTrialRedemptionInFlight = v13,
            getTrialRedeemThumbnail = v15,
            getTrialRedeemSuccessCount = v17,
            getNotificationFreeTrialTopBarChip = v19,
            getPurchasedOwnedGamePass = v21,
            getTrialRedemptionError = v23,
            dismissTrialRedemptionError = function() -- Line: 128; upvalues: u67 (val)
                u67(nil)
            end,
            getBonusPromotionEligibility = v24,
            getItemsPerRow = v26,
            getShouldOpenToRobuxTab = v28,
            getOpenedFromBuyRobux = v30,
            getPurchasedRobuxAmount = v32,
            dismissRobuxPurchaseSuccess = function() -- Line: 136; upvalues: u93 (val)
                u93(nil)
            end,
            onShopOpened = jest.fn(),
            fetchAllShopData = jest.fn(),
            prefetchWidgetsOnly = jest.fn(),
            refreshShopItemInfo = jest.fn(),
            refreshRobuxWidgetsAfterPurchase = jest.fn(),
            fetchGamePassOwnership = jest.fn(),
            currentlyOwnsGamePass = jest.fn(function() -- Line: 146; upvalues: Promise (upval)
                return Promise.resolve(false)
            end),
            redeemGamePassTrial = jest.fn(),
            pollGamePassOwnership = jest.fn(),
            bonusGamePassIdForNativePurchase = jest.fn(),
            setItemsPerRow = v27,
            setShouldOpenToRobuxTab = v29,
            setOpenedFromBuyRobux = v31,
        },
        setCategories = v2,
        setSections = v4,
        setLoading = v6,
        setError = v8,
        setOwnership = v10,
        setTrialAvailabilities = v12,
        setTrialAvailabilityPhase = settled_2,
        setTrialRedemptionInFlight = v14,
        setTrialRedeemThumbnail = v16,
        setTrialRedeemSuccessCount = v18,
        setNotificationFreeTrialTopBarChip = v20,
        setPurchasedOwnedGamePass = v22,
        setTrialRedemptionError = u67,
        setBonusPromotionEligibility = v25,
        setItemsPerRow = v27,
        setPurchasedRobuxAmount = u93,
    }
end