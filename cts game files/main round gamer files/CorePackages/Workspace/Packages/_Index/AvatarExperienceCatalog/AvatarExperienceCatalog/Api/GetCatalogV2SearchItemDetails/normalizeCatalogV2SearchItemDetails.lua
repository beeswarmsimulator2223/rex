-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.GetCatalogV2SearchItemDetails.normalizeCatalogV2SearchItemDetails
-- Decompile time: 4.76 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local normalize = AvatarExperienceCommon.Utils.normalize
local normalizeBoolean = normalize.normalizeBoolean
local normalizeString = normalize.normalizeString
local normalizeNumber = normalize.normalizeNumber
local makeNormalizeTableFn = normalize.makeNormalizeTableFn
local getRawItemLicensingInfo = AvatarExperienceCommon.Utils.getRawItemLicensingInfo
local convertToPascalCase = require(AvatarExperienceCatalog.Utils.convertToPascalCase)
local FFlagAXMarketplaceLicensing = require(Parent.AvatarExperienceFlags).FFlagAXMarketplaceLicensing
local ASSET_TYPE_ID_STRING_TO_NAME = require(Parent.AvatarExperienceCommon).Constants.ASSET_TYPE_ID_STRING_TO_NAME

require(AvatarExperienceCatalog.Models.CatalogV2SearchItemDetails)

local u34 = {"BodyParts", "Animations", "Shoes", "DynamicHead"}

local function normalizeBundledItem(a1) -- Line: 33; upvalues: normalizeNumber (val), normalizeString (val)
    return {
        Id = normalizeNumber(a1.id),
        Name = normalizeString(a1.name),
        Type = normalizeString(a1.type),
    }
end

local function normalizeBundledItems(a1)
    -- Line: 41
    -- upvalues: normalizeNumber (val), normalizeString (val)
    -- types: a1: table?
    if typeof(a1) ~= "table" then
        return nil
    end

    local v1 = {}

    for i, j in a1 do
        table.insert(
            v1,
            {
                Id = normalizeNumber(j.id),
                Name = normalizeString(j.name),
                Type = normalizeString(j.type),
            }
        )
    end

    return v1
end

local function normalizeTimedOptions(a1) -- Line: 54; upvalues: normalizeNumber (val), normalizeBoolean (val)
    local v1 = nil

    if a1.timedOptions then
        v1 = {}
        local v2 = nil
        local v3 = nil

        for i, j in a1.timedOptions, v2, v3 do
            table.insert(
                v1,
                {
                    days = normalizeNumber(j.days),
                    price = normalizeNumber(j.price),
                    selected = if not j.selected then nil else normalizeBoolean(j.selected),
                    discountInformation = j.discountInformation,
                }
            )
        end
    end

    return v1
end

local function normalizeItem(a1)
    -- Line: 70
    -- upvalues: ASSET_TYPE_ID_STRING_TO_NAME (val), u34 (val), getRawItemLicensingInfo (val), normalizeString (val)
    -- upvalues: normalizeBundledItems (val), normalizeBoolean (val), normalizeNumber (val), normalizeTimedOptions (val)
    -- upvalues: FFlagAXMarketplaceLicensing (val), convertToPascalCase (val)
    local bundleType_3

    if type(a1) ~= "table" then
        return nil, "Item must be a table"
    end

    local v1 = if not a1.assetType then
        nil
    else
        ASSET_TYPE_ID_STRING_TO_NAME[tostring(a1.assetType)]

    if type(a1.bundleType) ~= "number" then
        bundleType_3 = a1.bundleType
    else
        bundleType_3 = u34[a1.bundleType] or tostring(a1.bundleType)
    end

    local v2 = getRawItemLicensingInfo(a1)
    local v3 = {
        assetType = normalizeString(v1),
        bundleType = normalizeString(bundleType_3),
        bundledItems = normalizeBundledItems(a1.bundledItems),
        collectibleItemId = normalizeString(a1.collectibleItemId),
        creatorHasVerifiedBadge = normalizeBoolean(a1.creatorHasVerifiedBadge),
        creatorName = normalizeString(a1.creatorName),
        creatorTargetId = normalizeNumber(a1.creatorTargetId),
        creatorType = normalizeString(a1.creatorType),
        description = normalizeString(a1.description),
        favoriteCount = normalizeNumber(a1.favoriteCount),
        hasResellers = normalizeBoolean(a1.hasResellers),
        id = normalizeNumber(a1.id),
        isRecolorable = normalizeBoolean(a1.isRecolorable),
    }
    local itemRestrictions = a1.itemRestrictions or {}
    v3.itemRestrictions = itemRestrictions
    local itemStatus = a1.itemStatus or {}
    v3.itemStatus = itemStatus
    v3.itemType = normalizeString(a1.itemType)
    v3.lowestPrice = normalizeNumber(a1.lowestPrice)
    v3.lowestResalePrice = normalizeNumber(a1.lowestResalePrice)
    v3.name = normalizeString(a1.name)
    v3.price = normalizeNumber(a1.price)
    v3.productId = normalizeNumber(a1.productId)
    v3.priceStatus = normalizeString(a1.priceStatus)
    v3.saleLocationType = normalizeString(a1.saleLocationType)
    v3.totalQuantity = normalizeNumber(a1.totalQuantity)
    v3.unitsAvailableForConsumption = normalizeNumber(a1.unitsAvailableForConsumption)
    v3.offSaleDeadline = normalizeString(a1.offSaleDeadline)
    v3.quantityLimitPerUser = normalizeNumber(a1.quantityLimitPerUser)
    v3.isOffSale = normalizeBoolean(a1.isOffSale)
    v3.timedOptions = normalizeTimedOptions(a1)
    v3.itemLicensingInfo = if not FFlagAXMarketplaceLicensing then nil else v2

    return (convertToPascalCase(v3)), nil
end

return (makeNormalizeTableFn({
    data = function(a1) -- Line: 125; upvalues: normalizeItem (val); types: a1: table
        local v1, v2

        if typeof(a1) ~= "table" then
            return nil, nil
        end

        local v3 = {}
        local v4 = {}

        for i, j in a1 do
            v1, v2 = normalizeItem(j)
            table.insert(v4, v2)

            v3[i] = v1
        end

        local v5 = nil

        if next(v4) then
            v5 = table.concat(v4, " ")
        end

        return v3, v5
    end,
    nextPageCursor = normalizeString,
}))