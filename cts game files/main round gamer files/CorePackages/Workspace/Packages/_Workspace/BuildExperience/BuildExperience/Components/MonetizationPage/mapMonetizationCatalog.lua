-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MonetizationPage.mapMonetizationCatalog
-- Decompile time: 9.37 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(Parent.DataHydration.DeveloperProduct)

local DeveloperSubscription = require(Parent.DataHydration.DeveloperSubscription)
local GamePassConfig = require(Parent.DataHydration.GamePassConfig)
local FFlagBuildExperienceMonetizationKindRegionalPricing = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationKindRegionalPricing)

require(script.Parent.MonetizationPageView)

local mapDeveloperProductsToMonetizationProducts = require(script.Parent.mapDeveloperProductsToMonetizationProducts)
local CurrencyType = DeveloperSubscription.CurrencyType
local ProductStatusType = DeveloperSubscription.ProductStatusType

local function identity(a1, a2) -- Line: 38; types: a2: string
    return (("%*:%*"):format(a1, a2))
end

local function robuxPrice(a1, a2) -- Line: 42; types: a1: number?, a2: string
    return if a1 == nil then a2 else tostring(a1), a1 ~= nil
end

local function mapGamePasses(a1, a2, a3)
    -- Line: 46
    -- upvalues: FFlagBuildExperienceMonetizationKindRegionalPricing (val), GamePassConfig (val)
    -- types: a2: table, a3: table
    local defaultPriceInRobux, name, onSale, priceUnavailable, v1, v2, v3, v4, v5

    if a1 == nil then
        return
    end

    local v6 = nil
    local v7 = nil

    for i, j in a1.gamePasses, v6, v7 do
        v5 = tostring(j.gamePassId)
        defaultPriceInRobux = if j.priceInformation == nil then
            nil
        else
            j.priceInformation.defaultPriceInRobux
        priceUnavailable = v1.priceUnavailable
        v2 = if defaultPriceInRobux == nil then priceUnavailable else tostring(defaultPriceInRobux)
        v3 = defaultPriceInRobux ~= nil
        v4 = {
            productKind = "GamePass",
            canManage = false,
            id = v5,
            identity = ("GamePass:%*"):format(v5),
        }
        name = j.name or v1.gamePassType
        v4.name = name
        v4.price = v2
        v4.priceInRobux = defaultPriceInRobux
        v4.showRobuxIcon = v3
        v4.isForSale = j.isForSale == true
        v4.isManagedPricingEnabled = if not FFlagBuildExperienceMonetizationKindRegionalPricing then
            nil
        else
            GamePassConfig.isManagedPricingEnabled(j) == true
        v4.isArchived = j.isArchived
        v4.kind = v1.gamePassType
        onSale = if j.isForSale ~= true then v1.offSale else v1.onSale
        v4.saleStatus = onSale
        v4.image = if j.iconAssetId == nil then nil else ("rbxassetid://%*"):format(j.iconAssetId)
        v4.description = j.description or ""

        table.insert(v8, v4)
    end
end

local function mapSubscriptions(a1, a2, a3)
    -- Line: 76
    -- upvalues: CurrencyType (val), ProductStatusType (val)
    -- types: a2: table, a3: table
    local name, priceInRobux, priceUnavailable, v1, v2, v3, v4, v5, v6

    if a1 == nil then
        return
    end

    local v7 = nil
    local v8 = nil

    for i, j in a1.developerSubscriptions, v7, v8 do
        priceInRobux = if j.currencyType ~= CurrencyType.Robux then nil else j.priceInRobux
        priceUnavailable = v1.priceUnavailable
        v6 = if priceInRobux == nil then priceUnavailable else tostring(priceInRobux)
        v2 = priceInRobux ~= nil
        v3 = if j.productStatusType == nil then
            nil
        else
            j.productStatusType == ProductStatusType.Active
        v4 = {
            productKind = "Subscription",
            canManage = false,
            id = j.id,
            identity = ("Subscription:%*"):format(j.id),
        }
        name = j.name or v1.subscriptionType
        v4.name = name
        v4.price = v6
        v4.priceInRobux = priceInRobux
        v4.showRobuxIcon = v2
        v4.isForSale = v3
        v5 = true

        if j.productStatusType ~= ProductStatusType.ToBeActivated then
            v5 = j.productStatusType == ProductStatusType.ToBeDeactivated
        end

        v4.isImmutable = v5
        v4.kind = v1.subscriptionType
        v4.saleStatus = if v3 ~= nil then if not v3 then v1.offSale else v1.onSale else nil
        v4.image = if j.imageAssetId == nil then nil else ("rbxassetid://%*"):format(j.imageAssetId)
        v4.description = j.description or ""

        table.insert(v9, v4)
    end
end

return function(a1, a2)
    -- Line: 106
    -- upvalues: mapDeveloperProductsToMonetizationProducts (val), mapGamePasses (val), mapSubscriptions (val)
    -- types: a1: table, a2: table
    local v1
    local v2 = mapDeveloperProductsToMonetizationProducts(
        a1.developerProducts,
        {
            formatDefaultProductName = a2.formatDefaultProductName,
            priceUnavailable = a2.priceUnavailable,
            productType = a2.developerProductType,
            onSale = a2.onSale,
            offSale = a2.offSale,
        }
    )
    local v3 = nil
    local v4 = nil
    local v5, v6 = a1, a2

    for i, j in v2, v3, v4 do
        j.identity = ("DeveloperProduct:%*"):format(j.id)
        j.productKind = "DeveloperProduct"
        j.canManage = true
        v1 = j.priceInRobux ~= nil
        j.showRobuxIcon = v1
    end

    mapGamePasses(v5.gamePasses, v6, v2)
    mapSubscriptions(v5.subscriptions, v6, v2)

    return v2
end