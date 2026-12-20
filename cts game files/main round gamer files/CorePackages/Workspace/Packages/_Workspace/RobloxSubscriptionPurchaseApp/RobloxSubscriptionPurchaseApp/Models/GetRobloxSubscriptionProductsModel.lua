-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel
-- Decompile time: 24.90 ms

local function parseEligibleOffers(a1) -- Line: 51
    assert(type(a1) == "table", "Expected EligibleOffers to be a table")

    local v1 = {}

    for i, v in ipairs(a1) do
        assert(type(v) == "table", "Expected each EligibleOffer to be a table")

        table.insert(
            v1,
            {
                Duration = tonumber(v.Duration) or 0,
                OfferType = tostring(v.OfferType or ""),
                PeriodType = tostring(v.PeriodType or ""),
            }
        )
    end

    return v1
end

local function parseRobloxSubscriptionDiscounts(a1) -- Line: 67
    if type(a1) ~= "table" then
        return nil
    end

    local v1 = {}

    for i, v in ipairs(a1) do
        if type(v) == "table" then
            table.insert(
                v1,
                {
                    DiscountPercent = tonumber(v.DiscountPercent) or 0,
                    PeriodIndex = tonumber(v.PeriodIndex) or 0,
                    TierId = tostring(v.TierId or ""),
                }
            )
        end
    end

    return v1
end

local function parseFeatureConfig(a1) -- Line: 84; upvalues: parseRobloxSubscriptionDiscounts (val)
    assert(type(a1) == "table", "Expected FeatureConfig to be a table")
    return {
        IsRobuxTransferEnabled = a1.IsRobuxTransferEnabled == true,
        IsTradingEnabled = a1.IsTradingEnabled == true,
        IsUgcPublishingEnabled = a1.IsUgcPublishingEnabled == true,
        VirtualTransactionDiscounts = parseRobloxSubscriptionDiscounts(a1.VirtualTransactionDiscounts),
        PrivateServerDiscounts = parseRobloxSubscriptionDiscounts(a1.PrivateServerDiscounts),
    }
end

local function parseRobloxSubscriptionProductDetails(a1) -- Line: 96; upvalues: parseFeatureConfig (val)
    assert(type(a1) == "table", "Expected RobloxSubscriptionProductDetails to be a table")
    return {FeatureConfig = parseFeatureConfig(a1.FeatureConfig)}
end

local function parseProductTypeDetails(a1) -- Line: 103; upvalues: parseFeatureConfig (val)
    assert(type(a1) == "table", "Expected ProductTypeDetails to be a table")

    local v1 = {}
    local RobloxSubscriptionProductDetails = a1.RobloxSubscriptionProductDetails

    assert(type(RobloxSubscriptionProductDetails) == "table", "Expected RobloxSubscriptionProductDetails to be a table")

    v1.RobloxSubscriptionProductDetails = {FeatureConfig = parseFeatureConfig(RobloxSubscriptionProductDetails.FeatureConfig)}

    return v1
end

local function parseLocalizedPrice(a1) -- Line: 110
    assert(type(a1) == "table", "Expected LocalizedPrice to be a table")
    return {
        CurrencyCode = tostring(a1.CurrencyCode or ""),
        Nanos = tonumber(a1.Nanos) or 0,
        Units = tonumber(a1.Units) or 0,
    }
end

local function parseProductKey(a1) -- Line: 119
    if type(a1) ~= "table" then
        return {Id = "", Type = ""}
    end

    return {Id = tostring(a1.Id or ""), Type = tostring(a1.Type or "")}
end

local function parseEligibleOffersFromRest(a1) -- Line: 129
    local freeTrialOffer_2, v1

    if type(a1) ~= "table" then
        return {}
    end

    local v2 = {}

    for i, v in ipairs(a1) do
        if type(v) == "table" then
            freeTrialOffer_2 = if type(v.freeTrialOffer) ~= "table" then nil else v.freeTrialOffer
            v1 = {Duration = tonumber(freeTrialOffer_2 and freeTrialOffer_2.duration) or 0}
            v1.OfferType = tostring(v.offerType or "")
            v1.PeriodType = tostring(freeTrialOffer_2 and freeTrialOffer_2.periodType or "")

            table.insert(v2, v1)
        end
    end

    return v2
end

local function parseDiscountsFromRest(a1) -- Line: 148
    if type(a1) ~= "table" then
        return nil
    end

    local v1 = {}

    for i, v in ipairs(a1) do
        if type(v) == "table" then
            table.insert(
                v1,
                {
                    DiscountPercent = tonumber(v.discountPercent) or 0,
                    PeriodIndex = tonumber(v.periodIndex) or 0,
                    TierId = tostring(v.tierId or ""),
                }
            )
        end
    end

    return v1
end

local function parseFeatureConfigFromRest(a1) -- Line: 165; upvalues: parseDiscountsFromRest (val)
    local v1 = if type(a1) ~= "table" then {} else a1
    return {
        IsRobuxTransferEnabled = v1.isRobuxTransferEnabled == true,
        IsTradingEnabled = v1.isTradingEnabled == true,
        IsUgcPublishingEnabled = v1.isUgcPublishingEnabled == true,
        VirtualTransactionDiscounts = parseDiscountsFromRest(v1.virtualTransactionDiscounts),
        PrivateServerDiscounts = parseDiscountsFromRest(v1.privateServerDiscounts),
    }
end

local function parseLocalizedPriceFromRest(a1) -- Line: 176
    local v1 = if type(a1) ~= "table" then {} else a1
    return {
        CurrencyCode = tostring(v1.currencyCode or ""),
        Nanos = tonumber(v1.nanos) or 0,
        Units = tonumber(v1.units) or 0,
    }
end

local function parseProductKeyFromRest(a1) -- Line: 185
    if type(a1) ~= "table" then
        return {Id = "", Type = ""}
    end

    return {Id = tostring(a1.id or ""), Type = tostring(a1.type or "")}
end

local u12 = {}

function u12.new(a1) -- Line: 197; types: a1: table
    return a1
end

function u12.format(a1)
    -- Line: 202
    -- upvalues: parseEligibleOffers (val), parseLocalizedPrice (val), parseProductKey (val), parseFeatureConfig (val)
    -- upvalues: u12 (val)
    local ProductTypeDetails, RobloxSubscriptionProductDetails, v1, v2
    assert(type(a1) == "table", "Expected products response to be a table")

    local v3 = {}

    for i, v in ipairs(a1) do
        if type(v) ~= "table" then
            error("Expected each product to be a table")
        else
            v2 = false

            if type(v.PeriodType) == "string" then
                v2 = v.PeriodType ~= ""
            end

            assert(v2, "Missing or invalid PeriodType")

            v1 = {
                EligibleOffers = parseEligibleOffers(v.EligibleOffers),
                LocalizedPrice = parseLocalizedPrice(v.LocalizedPrice),
            }
            v1.LocalizedPriceDisplayString = not (type(v.LocalizedPriceDisplayString) ~= "string")
                and v.LocalizedPriceDisplayString
                or nil
            v1.PeriodType = tostring(v.PeriodType)
            v1.ProductKey = parseProductKey(v.ProductKey)
            ProductTypeDetails = v.ProductTypeDetails

            assert(type(ProductTypeDetails) == "table", "Expected ProductTypeDetails to be a table")

            v2 = {}
            RobloxSubscriptionProductDetails = ProductTypeDetails.RobloxSubscriptionProductDetails

            assert(type(RobloxSubscriptionProductDetails) == "table", "Expected RobloxSubscriptionProductDetails to be a table")

            v2.RobloxSubscriptionProductDetails = {
                FeatureConfig = parseFeatureConfig(RobloxSubscriptionProductDetails.FeatureConfig),
            }
            v1.ProductTypeDetails = v2

            table.insert(v3, (u12.new(v1)))
        end
    end

    return v3
end

function u12.formatFromRest(a1)
    -- Line: 227
    -- upvalues: parseEligibleOffersFromRest (val), parseLocalizedPriceFromRest (val), parseProductKeyFromRest (val)
    -- upvalues: parseFeatureConfigFromRest (val), u12 (val)
    local productTypeDetails, v1
    assert(type(a1) == "table", "Expected products response to be a table")

    local products = a1.products

    if type(products) ~= "table" then
        return {}
    end

    local v2 = {}

    for i, v in ipairs(products) do
        if type(v) == "table" and type(v.periodType) == "string" and v.periodType ~= "" then
            productTypeDetails = v.productTypeDetails
                and v.productTypeDetails.robloxSubscriptionProductDetails
                    and v.productTypeDetails.robloxSubscriptionProductDetails.featureConfig
            v1 = {
                EligibleOffers = parseEligibleOffersFromRest(v.eligibleOffers),
                LocalizedPrice = parseLocalizedPriceFromRest(v.localizedPrice),
            }
            v1.LocalizedPriceDisplayString = not (type(v.localizedPriceDisplayString) ~= "string")
                and v.localizedPriceDisplayString
                or nil
            v1.PeriodType = tostring(v.periodType)
            v1.ProductKey = parseProductKeyFromRest(v.productKey)
            v1.ProductTypeDetails = {
                RobloxSubscriptionProductDetails = {FeatureConfig = parseFeatureConfigFromRest(productTypeDetails)},
            }

            table.insert(v2, (u12.new(v1)))
        end
    end

    return v2
end

function u12.mock(a1) -- Line: 259; upvalues: u12 (val); types: a1: table?
    local v1 = {
        LocalizedPriceDisplayString = "$12.99",
        PeriodType = "Month",
        EligibleOffers = {{Duration = 1, OfferType = "FreeTrial", PeriodType = "Month"}},
        LocalizedPrice = {CurrencyCode = "USD", Nanos = 990000000, Units = 12},
        ProductKey = {Id = "8429606799668938154", Type = "Blackbird"},
        ProductTypeDetails = {
            RobloxSubscriptionProductDetails = {
                FeatureConfig = {
                    IsRobuxTransferEnabled = true,
                    IsTradingEnabled = true,
                    IsUgcPublishingEnabled = true,
                    VirtualTransactionDiscounts = {
                        {DiscountPercent = 1, PeriodIndex = 0, TierId = "percent_1"},
                        {DiscountPercent = 50, PeriodIndex = 2, TierId = "percent_50"},
                    },
                    PrivateServerDiscounts = {{DiscountPercent = 100, PeriodIndex = 0, TierId = "free"}},
                },
            },
        },
    }

    if type(a1) == "table" then
        for k, v in pairs(a1) do
            v1[k] = v
        end
    end

    return u12.new(v1)
end

return u12