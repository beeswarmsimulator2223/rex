-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.createMapMarketplaceCategoryToCatalogCategory
-- Decompile time: 5.51 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
require(Parent.AvatarExperienceCommon)
require(Parent.DataHydration)

local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXM41AllCategoriesToTaxonomy = AvatarExperienceFlags.FFlagAXM41AllCategoriesToTaxonomy
local FFlagAXSduiCatalogSearchShowWidgets = AvatarExperienceFlags.FFlagAXSduiCatalogSearchShowWidgets
local FFlagAXSduiCatalogTaxonomyFromServer = AvatarExperienceFlags.FFlagAXSduiCatalogTaxonomyFromServer
local HttpService = game:GetService("HttpService")
local u23 = {AllAnimations = "AllAnimation", AnimationBundles = "Animation", Emotes = "Emotes"}
local u24 = {
    Recommended = {
        Name = "All",
        CategoryFilter = "Recommended",
        ShowWidgets = if not FFlagAXSduiCatalogSearchShowWidgets then nil else true,
        ShowSponsored = if not FFlagAXSduiCatalogSearchShowWidgets then nil else true,
        ShowTopics = if not FFlagAXSduiCatalogSearchShowWidgets then nil else true,
    },
}
u24.HighDefinition = {CategoryFilter = "HighDefinition"}

local function widgetContextFromName(a1) -- Line: 69; types: a1: string
    return (("catalog-tab:%*"):format((string.lower(((a1:gsub(" ", "-")):gsub("%.", "-"))))))
end

return function()
    -- Line: 74
    -- upvalues: HttpService (val), u24 (val), FFlagAXSduiCatalogSearchShowWidgets (val)
    -- upvalues: FFlagAXSduiCatalogTaxonomyFromServer (val), FFlagAXM41AllCategoriesToTaxonomy (val), u23 (val)
    local mapInternal
    local u0 = {}

    local function getOrCreateSearchUuid(a1) -- Line: 83; upvalues: u0 (val), HttpService (upval); types: a1: string
        local v1 = u0[a1]

        if v1 then
            return v1
        end

        local v2 = HttpService:GenerateGUID(true)
        u0[a1] = v2

        return v2
    end

    function mapInternal(a1, a2, a3, a4)
        -- Line: 100
        -- upvalues: mapInternal (ref), u24 (upval), FFlagAXSduiCatalogSearchShowWidgets (upval), u0 (val)
        -- upvalues: HttpService (upval), FFlagAXSduiCatalogTaxonomyFromServer (upval)
        -- upvalues: FFlagAXM41AllCategoriesToTaxonomy (upval), u23 (upval)
        -- types: a2: table, a3: boolean?, a4: table
        local v1, v2
        a4[a1.id] = true
        local v3 = nil

        if a1.subcategories and #a1.subcategories > 0 then
            v3 = {}

            for i, j in a1.subcategories do
                if not a4[j] then
                    v1 = a2[j]

                    if v1 then
                        table.insert(v3, (mapInternal(v1, a2, true, a4)))
                    end
                end
            end

            if #v3 == 0 then
                v3 = nil
            end
        end

        a4[a1.id] = nil
        local v4 = u24[a1.id]
        local v5 = {Id = a1.id}
        local Name = if not v4 then
            a1.name
        else
            if not v4.Name then a1.name else v4.Name
        v5.Name = Name
        v5.CategoryFilter = if not v4 then nil else v4.CategoryFilter
        v5.ShowWidgets = if not FFlagAXSduiCatalogSearchShowWidgets then
            nil
        else
            if not v4 then nil else v4.ShowWidgets
        v5.ShowSponsored = if not FFlagAXSduiCatalogSearchShowWidgets then
            nil
        else
            if not v4 then nil else v4.ShowSponsored
        v5.ShowTopics = if not FFlagAXSduiCatalogSearchShowWidgets then
            nil
        else
            if not v4 then nil else v4.ShowTopics
        v5.Title = a1.title
        v5.LocalizedTitle = a1.title
        v5.WidgetContext = ("catalog-tab:%*"):format((string.lower(((a1.name:gsub(" ", "-")):gsub("%.", "-")))))
        local id = a1.id
        local v6 = u0[id]

        if not v6 then
            v1 = HttpService:GenerateGUID(true)
            u0[id] = v1
            v2 = v1
        else
            v2 = v6
        end

        v5.SearchUuid = v2
        v5.TaxonomyUuid = if FFlagAXSduiCatalogTaxonomyFromServer then
            if a1.taxonomyId == nil then
                nil
            else
                if a1.taxonomyId == "" then nil else a1.taxonomyId
        else
            if not FFlagAXM41AllCategoriesToTaxonomy then
                nil
            else
                if a1.taxonomyId == nil then
                    nil
                else
                    if a1.taxonomyId == "" then nil else a1.taxonomyId
        v5.AssetTypeIdStrings = a1.assetTypes
        v5.BundleTypes = a1.bundleTypes
        v5.TileType = a1.tileType
        v5.TimeToRefresh = a1.timeToRefresh
        v5.CategoryId = a1.categoryId
        v5.SubcategoryId = a1.subcategoryId
        v5.CameraFocus = a1.cameraFocus
        v5.CameraZoomRadius = a1.cameraZoomRadius
        v5.CanAnimateCameraBasedMood = a1.canAnimateCameraBasedMood
        v5.LooksWidgetContextForOrganicContent = if a1.looksWidgetContextForOrganicContent == nil then
            nil
        else
            if a1.looksWidgetContextForOrganicContent == "" then
                nil
            else
                a1.looksWidgetContextForOrganicContent
        v5.PageType = u23[a1.name]
        v5.Subcategories = v3
        v5.isSubcategory = if not a3 then nil else true

        return v5
    end

    return {
        map = function(a1, a2, a3) -- Line: 191; upvalues: mapInternal (ref); types: a2: table, a3: boolean?
            return mapInternal(
                a1,
                a2,
                a3,
                {}
            )
        end,
        clear = function() -- Line: 199; upvalues: u0 (val)
            table.clear(u0)
        end,
    }
end