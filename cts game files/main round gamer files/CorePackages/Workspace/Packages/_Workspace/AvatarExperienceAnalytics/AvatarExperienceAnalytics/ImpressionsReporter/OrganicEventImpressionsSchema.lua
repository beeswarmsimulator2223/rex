-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.ImpressionsReporter.OrganicEventImpressionsSchema
-- Decompile time: 9.20 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceAnalytics")).Parent
local Constants = require(script.Parent.Parent.Constants)
local ImpressionEnums = require(script.Parent.Parent.Enums.ImpressionEnums)
local ImpressionsUtil = require(script.Parent.ImpressionsUtil)
local FFlagAXFixUnifiedPurchaseFieldLanding = (require(Parent.AvatarExperienceFlags)).FFlagAXFixUnifiedPurchaseFieldLanding
local v1 = {}
local v2 = {
    __newindex = function(a1, a2) -- Line: 18
        error("Attempt to insert into impressions schemas: " .. a2)
    end,
    __index = function(a1, a2) -- Line: 22
        if not a2 then
            warn("Nil ImpressionsSchema lookup")
            return
        end

        local v1 = rawget(a1, a2)

        if not v1 then
            warn("No such impressions schema: " .. a2)
        end

        return v1
    end,
}
v1.defaultItem = ImpressionsUtil.buildSchema(
    Constants.IMPRESSIONS_EVENTS.AvatarItems,
    {
        enumMap = {
            contentType = {
                Asset = ImpressionEnums.MarketplaceItemType.ASSET,
                Bundle = ImpressionEnums.MarketplaceItemType.BUNDLE,
                Look = ImpressionEnums.MarketplaceItemType.LOOK,
            },
        },
        surfaceSpecificAnalyticsMetadata = {
            [ImpressionEnums.MarketplaceSurfaceType.HOMEPAGE] = {
                {prop = "sortEnumValue", out = "sort"},
                {prop = "filterSalesTypeEnumValue", out = "filterSalesType"},
                {prop = "filterCreatorsTypeEnumValue", out = "filterCreators"},
                {prop = "filterPriceEnumValue", out = "filterPrice"},
                {prop = "filterUnavailableItemsEnumValue", out = "filterUnavailableItems"},
                {prop = "filterCreatorsName", out = "filterCreatorsName"},
                {prop = "filterPriceMin", out = "filterPriceMin"},
                {prop = "filterPriceMax", out = "filterPriceMax"},
            },
            [ImpressionEnums.MarketplaceSurfaceType.SEARCH] = {},
            [ImpressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY] = {},
        },
        mapping = {
            {prop = "index", out = "absPositions"},
            {prop = "itemId", out = "itemId"},
            {prop = "itemType", out = "contentType"},
            {prop = "impressionsGroup", out = "group"},
            {prop = "impressionsSearch", out = "keyword"},
            {prop = "impressionsCategory", out = "category"},
            {prop = "impressionsSubcategory", out = "subcategory"},
            {prop = "surface", out = "surface"},
            {prop = "sort", out = "sort"},
        },
        groupBy = {"itemId"},
    }
)

if FFlagAXFixUnifiedPurchaseFieldLanding then
    local surfaceSpecificAnalyticsMetadata = v1.defaultItem.surfaceSpecificAnalyticsMetadata

    if surfaceSpecificAnalyticsMetadata then
        surfaceSpecificAnalyticsMetadata[ImpressionEnums.MarketplaceSurfaceType.HOMEPAGE] = {
            {prop = "sort", out = "sort"},
            {prop = "filterSalesType", out = "filterSalesType"},
            {prop = "filterCreators", out = "filterCreators"},
            {prop = "filterPrice", out = "filterPrice"},
            {prop = "filterUnavailableItems", out = "filterUnavailableItems"},
            {prop = "filterCreatorsName", out = "filterCreatorsName"},
            {prop = "filterPriceMin", out = "filterPriceMin"},
            {prop = "filterPriceMax", out = "filterPriceMax"},
        }
    end
end

setmetatable(v1, v2)

return v1