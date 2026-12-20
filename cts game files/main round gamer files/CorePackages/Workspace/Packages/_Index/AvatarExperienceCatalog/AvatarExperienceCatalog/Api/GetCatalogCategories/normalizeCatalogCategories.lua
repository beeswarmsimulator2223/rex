-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.GetCatalogCategories.normalizeCatalogCategories
-- Decompile time: 34.11 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local normalize = require(Parent.AvatarExperienceCommon).Utils.normalize
local normalizeBoolean = normalize.normalizeBoolean
local normalizeString = normalize.normalizeString
local normalizeNumber = normalize.normalizeNumber
local makeNormalizeTableFn = normalize.makeNormalizeTableFn
local normalizeNotEmptyString = normalize.normalizeNotEmptyString
local HttpService = game:GetService("HttpService")

require(AvatarExperienceCatalog.Models.CatalogCategories)

local FFlagAXCatalogCategoriesSDUI = require(Parent.AvatarExperienceFlags).FFlagAXCatalogCategoriesSDUI

local function SearchUuid() -- Line: 19; upvalues: HttpService (val)
    return HttpService:GenerateGUID(true)
end

local function extractShowCatalogContentActionRequestParams(a1) -- Line: 37
    if a1.props and a1.props.OnActivated then
        for i, j in a1.props.OnActivated do
            if j.componentType == "ShowCatalogContentAction" then
                return j.props and j.props.requestParams
            end
        end
    end

    return nil
end

local function extractWidgetContext(a1) -- Line: 51
    if a1.props and a1.props.OnActivated then
        for i, j in a1.props.OnActivated do
            if j.componentType == "ShowWidgetContentAction" then
                return j.props
                    and j.props.requestParams and j.props.requestParams.context
            end
        end
    end

    return nil
end

local function stringToBoolean(a1) -- Line: 67
    if type(a1) == "boolean" then
        return a1, nil
    end

    if type(a1) ~= "string" then
        return nil, "Expected boolean or string"
    end

    if a1 == "True" then
        return true, nil
    end

    if a1 == "False" then
        return false, nil
    end

    return nil, "Invalid boolean string value, expected \"True\" or \"False\""
end

local function splitCommaSeparatedString(a1) -- Line: 86; types: a1: string?
    if a1 and a1 ~= "" then
        local v1 = {}

        for i, j in (string.split(a1, ",")) do
            if j ~= "" then
                table.insert(v1, j)
            end
        end

        return #v1 > 0 and v1 or nil
    end

    return nil
end

local function normalizeAssetTypeIdStrings(a1)
    -- Line: 103
    -- upvalues: extractShowCatalogContentActionRequestParams (val), normalizeString (val)
    -- upvalues: splitCommaSeparatedString (val)
    local v1 = extractShowCatalogContentActionRequestParams(a1)
    local assetTypeIds = v1 and v1.assetTypeIds

    if assetTypeIds ~= nil and assetTypeIds ~= "" then
        local v2, v3 = normalizeString(assetTypeIds)

        if v3 then
            return nil, v3
        end

        return splitCommaSeparatedString(v2), nil
    end

    return nil, nil
end

local function normalizeBundleTypes(a1)
    -- Line: 121
    -- upvalues: extractShowCatalogContentActionRequestParams (val), normalizeString (val)
    -- upvalues: splitCommaSeparatedString (val)
    local v1 = extractShowCatalogContentActionRequestParams(a1)
    local bundleTypeIds = v1 and v1.bundleTypeIds

    if bundleTypeIds ~= nil and bundleTypeIds ~= "" then
        local v2, v3 = normalizeString(bundleTypeIds)

        if v3 then
            return nil, v3
        end

        return splitCommaSeparatedString(v2), nil
    end

    return nil, nil
end

local function normalizeTaxonomy(a1)
    -- Line: 139
    -- upvalues: extractShowCatalogContentActionRequestParams (val), normalizeNotEmptyString (val)
    local v1 = extractShowCatalogContentActionRequestParams(a1)
    local v2, v3 = normalizeNotEmptyString(v1 and v1.taxonomyId)

    return v2, v3
end

local function normalizeWidgetContext(a1) -- Line: 148; upvalues: extractWidgetContext (val)
    return extractWidgetContext(a1), nil
end

local function normalizeSearchUuid() -- Line: 154; upvalues: HttpService (val)
    return HttpService:GenerateGUID(true), nil
end

local function normalizePillTitle(a1)
    -- Line: 160
    -- upvalues: FFlagAXCatalogCategoriesSDUI (val), normalizeNotEmptyString (val), normalizeString (val)
    local v1, v2
    local props = a1.props and a1.props.pillTitle

    if FFlagAXCatalogCategoriesSDUI then
        v1, v2 = normalizeNotEmptyString(props)
        return v1, v2
    end

    v1, v2 = normalizeString(props)

    return v1, v2
end

local function normalizePillId(a1)
    -- Line: 172
    -- upvalues: FFlagAXCatalogCategoriesSDUI (val), normalizeNotEmptyString (val), normalizeString (val)
    local v1, v2
    local props = a1.props and a1.props.pillId

    if FFlagAXCatalogCategoriesSDUI then
        v1, v2 = normalizeNotEmptyString(props)
        return v1, v2
    end

    v1, v2 = normalizeString(props)

    return v1, v2
end

local function normalizeTimeToRefresh(a1) -- Line: 184; upvalues: normalizeNumber (val)
    local props = a1.props and a1.props.timeToRefresh

    if props ~= nil and props ~= "" then
        if type(props) == "string" then
            props = tonumber(props)
        end

        if props == nil then
            return nil, nil
        end

        local v1, v2 = normalizeNumber(props)

        return v1, v2
    end

    return nil, nil
end

local function normalizeCameraFocus(a1) -- Line: 202; upvalues: normalizeNotEmptyString (val)
    local v1, v2 = normalizeNotEmptyString(a1.props and a1.props.cameraFocus)
    return v1, v2
end

local function normalizeCameraZoomRadius(a1) -- Line: 209; upvalues: normalizeNumber (val)
    local props = a1.props and a1.props.cameraZoomRadius

    if props ~= nil and props ~= "" then
        if type(props) == "string" then
            props = tonumber(props)
        end

        if props == nil then
            return nil, nil
        end

        local v1, v2 = normalizeNumber(props)

        return v1, v2
    end

    return nil, nil
end

local function normalizeCanAnimateCameraBasedMood(a1) -- Line: 227; upvalues: normalizeBoolean (val)
    local props = a1.props and a1.props.canAnimateCameraBasedMood

    if props ~= nil and props ~= "" then
        local v1, v2

        if type(props) == "boolean" then
            v1 = props
            v2 = nil
        elseif type(props) ~= "string" then
            v1 = nil
            v2 = "Expected boolean or string"
        elseif props == "True" then
            v1 = true
            v2 = nil
        elseif props ~= "False" then
            v1 = nil
            v2 = "Invalid boolean string value, expected \"True\" or \"False\""
        else
            v1 = false
            v2 = nil
        end

        if v2 then
            return nil, v2
        end

        local v3, v4 = normalizeBoolean(v1)

        return v3, v4
    end

    return nil, nil
end

local function normalizeDisableFilters(a1) -- Line: 243; upvalues: normalizeBoolean (val)
    local props = a1.props and a1.props.disableFilters

    if props ~= nil and props ~= "" then
        local v1, v2

        if type(props) == "boolean" then
            v1 = props
            v2 = nil
        elseif type(props) ~= "string" then
            v1 = nil
            v2 = "Expected boolean or string"
        elseif props == "True" then
            v1 = true
            v2 = nil
        elseif props ~= "False" then
            v1 = nil
            v2 = "Invalid boolean string value, expected \"True\" or \"False\""
        else
            v1 = false
            v2 = nil
        end

        if v2 then
            return nil, v2
        end

        local v3, v4 = normalizeBoolean(v1)

        return v3, v4
    end

    return nil, nil
end

local function normalizePageType(a1) -- Line: 259; upvalues: normalizeNotEmptyString (val)
    local v1, v2 = normalizeNotEmptyString(a1.props and a1.props.pageType)
    return v1, v2
end

local function normalizeLooksWidgetContextForOrganicContent(a1)
    -- Line: 266
    -- upvalues: extractShowCatalogContentActionRequestParams (val), normalizeString (val)
    local v1 = extractShowCatalogContentActionRequestParams(a1)
    local context = v1 and v1.context

    if context ~= nil and context ~= "" then
        local v2, v3 = normalizeString(context)
        return v2, v3
    end

    return nil, nil
end

local function normalizeTooltipKey(a1) -- Line: 279; upvalues: normalizeNotEmptyString (val)
    local v1, v2 = normalizeNotEmptyString(a1.props and a1.props.tooltipKey)
    return v1, v2
end

local function normalizeTooltipBody(a1) -- Line: 286; upvalues: normalizeNotEmptyString (val)
    local v1, v2 = normalizeNotEmptyString(a1.props and a1.props.tooltipBody)
    return v1, v2
end

local function normalizeTileType(a1) -- Line: 293; upvalues: normalizeNotEmptyString (val)
    local v1, v2 = normalizeNotEmptyString(a1.props and a1.props.tileType)
    return v1, v2
end

local u51 = nil

local function u53(a1) -- Line: 304; upvalues: u51 (ref)
    if a1.props and a1.props.Configs and type(a1.props.Configs) == "table" then
        local v1, v2
        local v3 = {}
        local v4 = {}
        local v5 = nil
        local v6 = nil

        for i, j in a1.props.Configs, v5, v6 do
            v1, v2 = u51(j)

            if v2 then
                table.insert(v4, v2)
            end

            if v1 and not v2 then
                table.insert(v3, v1)
            end
        end

        local v7 = nil

        if next(v4) then
            v7 = table.concat(v4, " ")
        end

        return v3, v7
    end

    return nil, nil
end

local function normalizeCategoryOrSubcategory(a1, a2)
    -- Line: 332
    -- upvalues: FFlagAXCatalogCategoriesSDUI (val), normalizeNotEmptyString (val), normalizeString (val)
    -- upvalues: HttpService (val), extractShowCatalogContentActionRequestParams (val), splitCommaSeparatedString (val)
    -- upvalues: extractWidgetContext (val), normalizeNumber (val), u53 (ref), normalizeBoolean (val)
    -- types: a2: table
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23,
        v24, v25, v26, v27, v28, v29, v30, v31

    if type(a1) ~= "table" then
        return nil, "Config must be a table"
    end

    local v32 = {}
    local props = a1.props and a1.props.pillId

    if not FFlagAXCatalogCategoriesSDUI then
        v30, v31 = normalizeString(props)
    else
        v30, v31 = normalizeNotEmptyString(props)
    end

    local v33 = v30
    local v34 = v31

    if v34 then
        table.insert(v32, "Id: " .. v34)
    end

    local props_2 = a1.props and a1.props.pillTitle

    if not FFlagAXCatalogCategoriesSDUI then
        v1, v2 = normalizeString(props_2)
    else
        v1, v2 = normalizeNotEmptyString(props_2)
    end

    local v35 = v1
    local v36 = v2

    if v36 then
        table.insert(v32, "Name: " .. v36)
    end

    local props_3 = a1.props and a1.props.pillTitle

    if not FFlagAXCatalogCategoriesSDUI then
        v3, v4 = normalizeString(props_3)
    else
        v3, v4 = normalizeNotEmptyString(props_3)
    end

    local v37 = v3
    v30 = v4

    if v30 then
        table.insert(v32, "LocalizedTitle: " .. v30)
    end

    local props_4 = a1.props and a1.props.pillTitle

    if not FFlagAXCatalogCategoriesSDUI then
        v5, v6 = normalizeString(props_4)
    else
        v5, v6 = normalizeNotEmptyString(props_4)
    end

    v31 = v5
    v1 = v6

    if v1 then
        table.insert(v32, "Title: " .. v1)
    end

    v2 = HttpService:GenerateGUID(true)
    v3 = nil

    if v3 then
        table.insert(v32, "SearchUuid: " .. v3)
    end

    v6 = extractShowCatalogContentActionRequestParams(a1)
    local assetTypeIds = v6 and v6.assetTypeIds

    if assetTypeIds == nil then
        v4 = nil
        v5 = nil
    elseif assetTypeIds ~= "" then
        v8, v9 = normalizeString(assetTypeIds)

        if not v9 then
            v4 = splitCommaSeparatedString(v8)
            v5 = nil
        else
            v4 = nil
            v5 = v9
        end
    else
        v4 = nil
        v5 = nil
    end

    if v5 then
        table.insert(v32, "AssetTypeIdStrings: " .. v5)
    end

    v8 = extractShowCatalogContentActionRequestParams(a1)
    local bundleTypeIds = v8 and v8.bundleTypeIds

    if bundleTypeIds == nil then
        v6 = nil
        v7 = nil
    elseif bundleTypeIds ~= "" then
        v10, v11 = normalizeString(bundleTypeIds)

        if not v11 then
            v6 = splitCommaSeparatedString(v10)
            v7 = nil
        else
            v6 = nil
            v7 = v11
        end
    else
        v6 = nil
        v7 = nil
    end

    if v7 then
        table.insert(v32, "BundleTypes: " .. v7)
    end

    v8 = nil

    if FFlagAXCatalogCategoriesSDUI then
        v12 = extractShowCatalogContentActionRequestParams(a1)
        v14, v15 = normalizeNotEmptyString(v12 and v12.taxonomyId)
        v8 = v14
        v9 = v15

        if v9 then
            table.insert(v32, "Taxonomy: " .. v9)
        end
    end

    v10 = extractWidgetContext(a1)
    v11 = nil

    if v11 then
        table.insert(v32, "WidgetContext: " .. v11)
    end

    local props_5 = a1.props and a1.props.timeToRefresh

    if props_5 == nil then
        v12 = nil
        v13 = nil
    elseif props_5 ~= "" then
        if type(props_5) == "string" then
            props_5 = tonumber(props_5)
        end

        if props_5 ~= nil then
            v15, v16 = normalizeNumber(props_5)
            v12 = v15
            v13 = v16
        else
            v12 = nil
            v13 = nil
        end
    else
        v12 = nil
        v13 = nil
    end

    if v13 then
        table.insert(v32, "TimeToRefresh: " .. v13)
    end

    local v38, v39 = normalizeNotEmptyString(a1.props and a1.props.cameraFocus)
    v14 = v38
    v15 = v39

    if v15 then
        table.insert(v32, "CameraFocus: " .. v15)
    end

    local props_7 = a1.props and a1.props.cameraZoomRadius

    if props_7 == nil then
        v16 = nil
        v38 = nil
    elseif props_7 ~= "" then
        if type(props_7) == "string" then
            props_7 = tonumber(props_7)
        end

        if props_7 ~= nil then
            v17, v18 = normalizeNumber(props_7)
            v16 = v17
            v38 = v18
        else
            v16 = nil
            v38 = nil
        end
    else
        v16 = nil
        v38 = nil
    end

    if v38 then
        table.insert(v32, "CameraZoomRadius: " .. v38)
    end

    v39 = nil

    if not a2.isSubcategory then
        v18, v19 = u53(a1)
        v39 = v18
        v17 = v19

        if v17 then
            table.insert(v32, "Subcategories: " .. v17)
        end
    end

    local props_8 = a1.props and a1.props.canAnimateCameraBasedMood

    if props_8 == nil then
        v18 = nil
        v19 = nil
    elseif props_8 ~= "" then
        if type(props_8) == "boolean" then
            v21 = props_8
            v22 = nil
        elseif type(props_8) ~= "string" then
            v21 = nil
            v22 = "Expected boolean or string"
        elseif props_8 == "True" then
            v21 = true
            v22 = nil
        elseif props_8 ~= "False" then
            v21 = nil
            v22 = "Invalid boolean string value, expected \"True\" or \"False\""
        else
            v21 = false
            v22 = nil
        end

        if not v22 then
            v23, v24 = normalizeBoolean(v21)
            v18 = v23
            v19 = v24
        else
            v18 = nil
            v19 = v22
        end
    else
        v18 = nil
        v19 = nil
    end

    if v19 then
        table.insert(v32, "CanAnimateCameraBasedMood: " .. v19)
    end

    local props_9 = a1.props and a1.props.disableFilters

    if props_9 == nil then
        v20 = nil
        v21 = nil
    elseif props_9 ~= "" then
        if type(props_9) == "boolean" then
            v23 = props_9
            v24 = nil
        elseif type(props_9) ~= "string" then
            v23 = nil
            v24 = "Expected boolean or string"
        elseif props_9 == "True" then
            v23 = true
            v24 = nil
        elseif props_9 ~= "False" then
            v23 = nil
            v24 = "Invalid boolean string value, expected \"True\" or \"False\""
        else
            v23 = false
            v24 = nil
        end

        if not v24 then
            v25, v26 = normalizeBoolean(v23)
            v20 = v25
            v21 = v26
        else
            v20 = nil
            v21 = v24
        end
    else
        v20 = nil
        v21 = nil
    end

    if v21 then
        table.insert(v32, "DisableFilters: " .. v21)
    end

    v25, v26 = normalizeNotEmptyString(a1.props and a1.props.pageType)
    v22 = v25
    v23 = v26

    if v23 then
        table.insert(v32, "PageType: " .. v23)
    end

    v26 = extractShowCatalogContentActionRequestParams(a1)
    local context = v26 and v26.context

    if context == nil then
        v24 = nil
        v25 = nil
    elseif context ~= "" then
        v27, v28 = normalizeString(context)
        v24 = v27
        v25 = v28
    else
        v24 = nil
        v25 = nil
    end

    if v25 then
        table.insert(v32, "LooksWidgetContextForOrganicContent: " .. v25)
    end

    v28, v29 = normalizeNotEmptyString(a1.props and a1.props.tooltipKey)
    v26 = v28
    local v40 = v29

    if v40 then
        table.insert(v32, "TooltipKey: " .. v40)
    end

    local v41, v42 = normalizeNotEmptyString(a1.props and a1.props.tooltipBody)
    v27 = v41
    v28 = v42

    if v28 then
        table.insert(v32, "TooltipBody: " .. v28)
    end

    local v43, v44 = normalizeNotEmptyString(a1.props and a1.props.tileType)
    v41 = v44

    if v41 then
        table.insert(v32, "TileType: " .. v41)
    end

    if #v32 > 0 then
        return nil,
            (if not a2.isSubcategory then "Category" else "Subcategory")
                .. " normalization failed: " .. table.concat(v32, "; ")
    end

    v42 = {
        Id = v33,
        Name = v35,
        LocalizedTitle = v37,
        Title = v31,
        SearchUuid = v2,
        AssetTypeIdStrings = v4,
        BundleTypes = v6,
        TaxonomyUuid = if not FFlagAXCatalogCategoriesSDUI then nil else v8,
        WidgetContext = v10,
        TimeToRefresh = v12,
        CameraFocus = v14,
        CameraZoomRadius = v16,
        CanAnimateCameraBasedMood = v18,
        DisableFilters = v20,
        PageType = v22,
        LooksWidgetContextForOrganicContent = v24,
        TooltipKey = v26,
        TooltipBody = v27,
        TileType = v43,
    }

    if a2.isSubcategory then
        v42.isSubcategory = true
    elseif v39 and #v39 > 0 then
        v42.Subcategories = v39
    end

    return v42, nil
end

function u51(a1) -- Line: 489; upvalues: normalizeCategoryOrSubcategory (val)
    return normalizeCategoryOrSubcategory(
        a1,
        {isSubcategory = true}
    )
end

local function u57(a1) -- Line: 495; upvalues: normalizeCategoryOrSubcategory (val)
    return normalizeCategoryOrSubcategory(
        a1,
        {isSubcategory = false}
    )
end

local u62 = makeNormalizeTableFn({
    Configs = {
        fn = function(a1) -- Line: 500; upvalues: u57 (ref)
            local v1, v2

            if type(a1) ~= "table" then
                return {}, "Configs field must be a table"
            end

            local v3 = {}
            local v4 = {}
            local v5 = nil
            local v6 = nil

            for i, j in a1, v5, v6 do
                v1, v2 = u57(j)

                if v2 then
                    table.insert(v4, v2)
                end

                if v1 and not v2 then
                    table.insert(v3, v1)
                end
            end

            local v7 = nil

            if next(v4) then
                v7 = table.concat(v4, " ")
            end

            return v3, v7
        end,
    },
})

return function(a1) -- Line: 533; upvalues: u62 (val)
    if a1 and type(a1.Configs) == "table" then
        local v1, v2 = u62(a1)
        return v1 and v1.Configs or {}, v2
    end

    return {}, "Configs field is required and must be a table"
end