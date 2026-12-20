-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.buildFocusedSortWidgetInfo
-- Decompile time: 3.02 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local HttpService = game:GetService("HttpService")
local DataHydration = require(Parent.DataHydration)
local Logging = require(Parent.AppCommonLib).Logging
local FFlagSduiMarketplaceCatalogSortSupport = require(Parent.SharedFlags).FFlagSduiMarketplaceCatalogSortSupport
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXSduiSeeAllPageRequestId = AvatarExperienceFlags.FFlagAXSduiSeeAllPageRequestId
local FFlagAXSduiSeeAllResponsiveColumns = AvatarExperienceFlags.FFlagAXSduiSeeAllResponsiveColumns

require(AvatarExperienceCatalog.Models.WidgetListInfo)

local function mapCardFootersToItemFooters(a1) -- Line: 47; types: a1: table?
    if not a1 then
        return nil
    end

    local v1 = {}

    for i, j in a1 do
        table.insert(
            v1,
            {contentType = j.contentType}
        )
    end

    return v1
end

local function mapCardStyle(a1) -- Line: 60
    if not a1 then
        return nil
    end

    return {thumbnailAspectRatio = a1.thumbnailAspectRatio}
end

local function buildTemplate(a1, a2)
    -- Line: 72
    -- upvalues: FFlagAXSduiSeeAllResponsiveColumns (val), mapCardFootersToItemFooters (val)
    -- types: a2: table
    local title = a2.title or a1.title
    local description = a2.description or a1.description
    local v1 = if not a1.previewColumns then nil else {default = a1.previewColumns}

    if FFlagAXSduiSeeAllResponsiveColumns then
        local previewColumnsByScreenSize = a1.previewColumnsByScreenSize
        v1 = if not previewColumnsByScreenSize then
            nil
        else
            if next(previewColumnsByScreenSize) == nil then nil else previewColumnsByScreenSize
    end

    local v2 = {
        type = "ItemGroup",
        localizedTitle = title,
        localizedDescription = description,
        itemFooters = mapCardFootersToItemFooters(a1.cardFooters),
    }
    local cardStyle = a1.cardStyle
    v2.cardStyle = if cardStyle then {thumbnailAspectRatio = cardStyle.thumbnailAspectRatio} else nil
    v2.previewColumns = v1
    v2.previewRows = {default = 1}

    return v2
end

return function(a1, a2, a3, a4)
    -- Line: 109
    -- upvalues: Logging (val), DataHydration (val), FFlagSduiMarketplaceCatalogSortSupport (val), buildTemplate (val)
    -- upvalues: FFlagAXSduiSeeAllPageRequestId (val), HttpService (val)
    -- types: a1: string, a2: string, a3: table, a4: string?
    if a1 ~= nil and a1 ~= "" then
        if a2 ~= nil and a2 ~= "" then
            local v1
            local v2 = DataHydration.MarketplaceCatalogSort.getMarketplaceCatalogSortStore(false)
            local v3 = if not FFlagSduiMarketplaceCatalogSortSupport then
                v2.getMarketplaceCatalogSort(a1)
            else
                v2.getNormalizedMarketplaceCatalogSort(a1)

            if not (if not v3 then nil else if not v3.data then nil else v3.data(false)) then
                Logging.warn("buildFocusedSortWidgetInfo: sort not in cache for sortId=" .. a1 .. " context=" .. a2)
                return nil
            end

            local v4 = {
                widgetInfo = {
                    [a2] = {
                        id = a1,
                        type = v1.type,
                        content = v1.content,
                        template = buildTemplate(v1, a3),
                        tagId = v1.tagId,
                    },
                },
            }
            v4.requestId = if not FFlagAXSduiSeeAllPageRequestId then
                HttpService:GenerateGUID(true)
            else
                if a4 == nil then
                    HttpService:GenerateGUID(true)
                else
                    if a4 == "" then HttpService:GenerateGUID(true) else a4

            return v4
        end

        Logging.warn("buildFocusedSortWidgetInfo: missing context for sortId=" .. a1 .. "; bailing")

        return nil
    end

    Logging.warn("buildFocusedSortWidgetInfo: missing sortId; bailing")

    return nil
end