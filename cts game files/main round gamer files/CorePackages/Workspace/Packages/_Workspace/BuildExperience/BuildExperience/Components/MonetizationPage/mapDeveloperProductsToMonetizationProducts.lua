-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MonetizationPage.mapDeveloperProductsToMonetizationProducts
-- Decompile time: 4.00 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(Parent.DataHydration.DeveloperProduct)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
require(script.Parent.MonetizationPageView)

local u18 = {}

function u18.formatDefaultProductName(a1) -- Line: 22; upvalues: LocalizationStrings (val); types: a1: number
    return (string.gsub(LocalizationStrings.MONETIZATION_DEFAULT_PRODUCT_NAME, "{PRODUCT_ID}", (tostring(a1))))
end

u18.priceUnavailable = LocalizationStrings.MONETIZATION_PRICE_UNAVAILABLE
u18.productType = LocalizationStrings.AGENT_DEV_PRODUCT_TITLE
u18.onSale = LocalizationStrings.MONETIZATION_ON_SALE
u18.offSale = LocalizationStrings.MONETIZATION_OFF_SALE

local function hasEnabledFeature(a1, a2) -- Line: 31; types: a2: string
    local priceInformation = a1.priceInformation

    if priceInformation == nil then
        return false
    end

    local enabledFeatures = priceInformation.enabledFeatures

    if enabledFeatures == nil then
        return false
    end

    for i, j in enabledFeatures do
        if j == a2 then
            return true
        end
    end

    return false
end

local function mapProduct(a1, a2) -- Line: 48; types: a2: table
    local onSale
    local defaultPriceInRobux = if a1.priceInformation == nil then
        nil
    else
        a1.priceInformation.defaultPriceInRobux
    local v1 = {id = tostring(a1.productId)}
    local name = a1.name or a2.formatDefaultProductName(a1.productId)
    v1.name = name
    local priceUnavailable = if defaultPriceInRobux == nil then
        a2.priceUnavailable
    else
        tostring(defaultPriceInRobux)
    v1.price = priceUnavailable
    v1.priceInRobux = defaultPriceInRobux
    v1.isForSale = a1.isForSale == true
    v1.isManagedPricingEnabled = a1.isManagedPricingEnabled
    v1.isArchived = a1.isArchived
    v1.isImmutable = a1.isImmutable
    local priceInformation = a1.priceInformation

    if priceInformation ~= nil then
        local enabledFeatures = priceInformation.enabledFeatures

        if enabledFeatures ~= nil then
            for i, j in enabledFeatures do
                if j == "PriceOptimization" then
                    v1.isInActivePriceOptimizationExperiment = true
                    v1.kind = a2.productType
                    onSale = if a1.isForSale ~= true then a2.offSale else a2.onSale
                    v1.saleStatus = onSale
                    v1.image = if a1.iconImageAssetId == nil then
                        nil
                    else
                        ("rbxassetid://%*"):format(a1.iconImageAssetId)
                    v1.description = a1.description or ""

                    return v1
                end
            end
        end
    end

    v1.isInActivePriceOptimizationExperiment = false
    v1.kind = a2.productType
    onSale = if a1.isForSale ~= true then a2.offSale else a2.onSale
    v1.saleStatus = onSale
    v1.image = if a1.iconImageAssetId == nil then
        nil
    else
        ("rbxassetid://%*"):format(a1.iconImageAssetId)
    v1.description = a1.description or ""

    return v1
end

return function(a1, a2) -- Line: 68; upvalues: mapProduct (val), u18 (val); types: a2: table?
    local v1 = {}

    if a1 == nil then
        return v1
    end

    local v2 = nil
    local v3 = nil

    for i, j in a1.developerProducts, v2, v3 do
        table.insert(v1, (mapProduct(j, a2 or u18)))
    end

    return v1
end