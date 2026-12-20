-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Test.MockNetwork
-- Decompile time: 10.23 ms

local Parent = script.Parent.Parent
local Promise = require(Parent.Promise)
local PurchaseWarning = require(Parent.Enums.PurchaseWarning)
local FFlagRefreshPriceOnRetryAfterUpsell = require(Parent.Flags.FFlagRefreshPriceOnRetryAfterUpsell)

local function getABTestGroup() -- Line: 13; upvalues: Promise (val)
    return Promise.resolve(false)
end

local function getProductInfo(a1, a2) -- Line: 17; upvalues: Promise (val)
    return Promise.resolve({
        AssetId = 1,
        AssetTypeId = 2,
        ContentRatingTypeId = 0,
        Description = "This item isn't real!",
        IconImageAssetId = 1,
        IsForSale = true,
        IsLimited = false,
        IsLimitedUnique = false,
        IsNew = false,
        IsPublicDomain = false,
        MinimumMembershipLevel = 0,
        Name = "Test Item",
        PriceInRobux = 100,
        ProductId = 1,
        Creator = {CreatorType = "Group", CreatorTargetId = 1, Name = "ROBLOX", Id = 1},
    })
end

local function getPlayerOwns(a1, a2, a3) -- Line: 42; upvalues: Promise (val)
    return Promise.resolve(false)
end

local function performPurchase(a1, a2, a3, a4) -- Line: 46; upvalues: Promise (val)
    return Promise.resolve({success = true, purchased = true, receipt = "fake-receipt-hash"})
end

local function loadAssetForEquip(a1) -- Line: 54; upvalues: Promise (val)
    return Promise.resolve(Instance.new("Tool"))
end

local function getAccountInfo() -- Line: 58; upvalues: Promise (val)
    return Promise.resolve({isPremium = false})
end

local function getBalanceInfo() -- Line: 64; upvalues: Promise (val)
    return Promise.resolve({robux = 2147483647})
end

local function getBundleDetails(a1) -- Line: 70; upvalues: Promise (val)
    return Promise.resolve({
        id = 1,
        name = "mock-name",
        description = "mock-description",
        items = {{id = 1, name = "outfit-name", type = "UserOutfit"}},
        creator = {id = 1, name = "ROBLOX", type = "User"},
        product = {id = 1, isForSale = true, priceInRobux = 100},
    })
end

local function getProductPurchasableDetails(a1) -- Line: 95; upvalues: Promise (val)
    return Promise.resolve({purchasable = false, reason = "mock-reason", price = 100})
end

local function getCatalogItemDetails(a1, a2) -- Line: 103; upvalues: Promise (val); types: a1: number, a2: string
    return Promise.resolve({
        bundleType = 1,
        collectibleItemId = "random-collectible-item-id-123",
        creatorHasVerifiedBadge = true,
        creatorName = "mockRobloxCreator",
        creatorTargetId = 123,
        creatorType = "User",
        description = "Mock bundle",
        expectedSellerId = 123,
        favoriteCount = 908,
        hasReseller = false,
        id = 123456,
        isPurchasable = true,
        itemType = "Bundle",
        lowestPrice = 175,
        lowestResalePrice = 0,
        name = "Roblox Collectible Bundle",
        owned = false,
        price = 175,
        productId = 1234567890123456,
        purchaseCount = 0,
        saleLocationType = "ShopAndAllExperiences",
        totalQuantity = 0,
        unitsAvailableForConsumption = 0,
        bundledItems = {
            {id = 10001, name = "Mock bundle - Left Arm", owned = true, type = "Asset"},
            {id = 1002, name = "Mock bundle - Right Leg", owned = true, type = "Asset"},
            {id = 1003, name = "Mock bundle - Right Arm", owned = true, type = "Asset"},
            {id = 1004, name = "Mock bundle - Left Leg", owned = true, type = "Asset"},
            {id = 1005, name = "Mock bundle - Dynamic Head", owned = true, type = "Asset"},
            {id = 1006, name = "Default Mood", owned = true, type = "Asset"},
            {id = 1007, name = "Mock bundle - Torso", owned = true, type = "Asset"},
            {id = 1008, name = "Mock item", owned = true, type = "UserOutfit"},
            {id = 1009, name = "Mock bundle Head", owned = true, type = "UserOutfit"},
        },
        itemRestrictions = {},
        itemStatus = {},
    })
end

local function getResellers(a1, a2) -- Line: 189; upvalues: Promise (val); types: a1: string, a2: number?
    return Promise.resolve({data = {}})
end

local function getRobuxUpsellProductWithUniverseItemInfo(a1, a2, a3, a4, a5, a6) -- Line: 196; upvalues: Promise (val)
    return Promise.resolve({
        roblox_product_id = 50,
        provider_product_id = "robux50",
        roblox_product_name = "providerRobux50",
        robux_amount = 500,
    })
end

local function getPurchaseWarning(a1) -- Line: 212; upvalues: Promise (val), PurchaseWarning (val)
    return Promise.resolve({action = PurchaseWarning.NoAction})
end

local function postPurchaseWarningAcknowledge() -- Line: 218; upvalues: Promise (val)
    return Promise.resolve()
end

local function checkUserPurchaseSettings() -- Line: 222; upvalues: Promise (val)
    return Promise.resolve({isEligible = false, failureReason = "PurchaseNotEnabled"})
end

local function getUnifiedPurchaseFlowUserEligibility() -- Line: 229; upvalues: Promise (val)
    return Promise.resolve({isUserEligibleForUnifiedPurchaseFlow = true, expiresInSeconds = 120})
end

local function getSubscriptionProductInfo(a1) -- Line: 236; upvalues: Promise (val)
    return Promise.resolve({
        Name = "Mock Subscription",
        Description = "A mock developer subscription",
        IconImageAssetId = 12345,
        IsForSale = true,
        DisplayPrice = "$4.99",
        DisplaySubscriptionPeriod = "/month",
        SubscriptionProviderName = "MockGame",
        PriceTier = 499,
        PriceInRobux = 0,
    })
end

local function GetLookDetailsV2ProductInfo(a1) -- Line: 250; upvalues: Promise (val)
    return Promise.resolve({look = {items = {{id = 1, itemType = "Asset", priceInRobux = 100}}}})
end

local v1 = {}
v1.__index = v1

function v1.new(a1, a2)
    -- Line: 267
    -- upvalues: Promise (val), FFlagRefreshPriceOnRetryAfterUpsell (val), getABTestGroup (val), getProductInfo (val)
    -- upvalues: getPlayerOwns (val), performPurchase (val), loadAssetForEquip (val), getAccountInfo (val)
    -- upvalues: getBalanceInfo (val), getBundleDetails (val), getProductPurchasableDetails (val)
    -- upvalues: getCatalogItemDetails (val), getResellers (val), getRobuxUpsellProductWithUniverseItemInfo (val)
    -- upvalues: getPurchaseWarning (val), postPurchaseWarningAcknowledge (val), checkUserPurchaseSettings (val)
    -- upvalues: getUnifiedPurchaseFlowUserEligibility (val), getSubscriptionProductInfo (val)
    -- upvalues: GetLookDetailsV2ProductInfo (val)
    local v1, v2

    if a2 then
        function v2() -- Line: 271; upvalues: a1 (val), Promise (upval), a2 (val)
            if a1 then
                return Promise.resolve(a1)
            end

            return Promise.reject(a2)
        end

        v1 = {
            getABTestGroup = v2,
            getProductInfo = v2,
            getPlayerOwns = v2,
            performPurchase = v2,
            loadAssetForEquip = v2,
            getAccountInfo = v2,
            getBalanceInfo = v2,
            getBundleDetails = v2,
            getProductPurchasableDetails = v2,
            getCatalogItemDetails = if not FFlagRefreshPriceOnRetryAfterUpsell then nil else v2,
            getResellers = if not FFlagRefreshPriceOnRetryAfterUpsell then nil else v2,
            getRobuxUpsellProductWithUniverseItemInfo = v2,
            getPurchaseWarning = v2,
            postPurchaseWarningAcknowledge = v2,
            checkUserPurchaseSettings = v2,
            getUnifiedPurchaseFlowUserEligibility = v2,
            getSubscriptionProductInfo = v2,
        }
    elseif not a1 then
        v1 = {
            getABTestGroup = getABTestGroup,
            getProductInfo = getProductInfo,
            getPlayerOwns = getPlayerOwns,
            performPurchase = performPurchase,
            loadAssetForEquip = loadAssetForEquip,
            getAccountInfo = getAccountInfo,
            getBalanceInfo = getBalanceInfo,
            getBundleDetails = getBundleDetails,
            getProductPurchasableDetails = getProductPurchasableDetails,
            getCatalogItemDetails = if not FFlagRefreshPriceOnRetryAfterUpsell then nil else getCatalogItemDetails,
            getResellers = if not FFlagRefreshPriceOnRetryAfterUpsell then nil else getResellers,
            getRobuxUpsellProductWithUniverseItemInfo = getRobuxUpsellProductWithUniverseItemInfo,
            getPurchaseWarning = getPurchaseWarning,
            postPurchaseWarningAcknowledge = postPurchaseWarningAcknowledge,
            checkUserPurchaseSettings = checkUserPurchaseSettings,
            getUnifiedPurchaseFlowUserEligibility = getUnifiedPurchaseFlowUserEligibility,
            getSubscriptionProductInfo = getSubscriptionProductInfo,
            GetLookDetailsV2ProductInfo = GetLookDetailsV2ProductInfo,
        }
    else
        function v2() -- Line: 271; upvalues: a1 (val), Promise (upval), a2 (val)
            if a1 then
                return Promise.resolve(a1)
            end

            return Promise.reject(a2)
        end

        v1 = {
            getABTestGroup = v2,
            getProductInfo = v2,
            getPlayerOwns = v2,
            performPurchase = v2,
            loadAssetForEquip = v2,
            getAccountInfo = v2,
            getBalanceInfo = v2,
            getBundleDetails = v2,
            getProductPurchasableDetails = v2,
            getCatalogItemDetails = if not FFlagRefreshPriceOnRetryAfterUpsell then nil else v2,
            getResellers = if not FFlagRefreshPriceOnRetryAfterUpsell then nil else v2,
            getRobuxUpsellProductWithUniverseItemInfo = v2,
            getPurchaseWarning = v2,
            postPurchaseWarningAcknowledge = v2,
            checkUserPurchaseSettings = v2,
            getUnifiedPurchaseFlowUserEligibility = v2,
            getSubscriptionProductInfo = v2,
        }
    end

    local v3 = {
        __tostring = function() -- Line: 321
            return "MockService(Network)"
        end,
    }
    setmetatable(v1, v3)

    return v1
end

return v1