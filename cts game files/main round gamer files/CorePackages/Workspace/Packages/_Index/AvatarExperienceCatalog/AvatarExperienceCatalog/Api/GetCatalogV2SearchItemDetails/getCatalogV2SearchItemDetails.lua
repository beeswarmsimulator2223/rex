-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.GetCatalogV2SearchItemDetails.getCatalogV2SearchItemDetails
-- Decompile time: 3.19 ms

local HttpService = game:GetService("HttpService")
local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Url = require(Parent.Http).Url

require(Parent.LuauPolyfill)
require(AvatarExperienceCatalog.Models.CatalogV2SearchItemDetails)

local makeAXResponseHandler = require(AvatarExperienceCatalog.Utils.makeAXResponseHandler)
local normalizeCatalogV2SearchItemDetails = require(script.Parent.normalizeCatalogV2SearchItemDetails)
local constants = require(script.Parent.constants)
local u40 = {assetTypeIds = true, bundleTypeIds = true}

if require(Parent.AvatarExperienceFlags).FFlagAXCatalogSpecialFeaturesFilter then
    u40.requiredPropertyFilters = true
end

local function buildQueryStringWithArrayParams(a1) -- Line: 24; upvalues: u40 (val), HttpService (val)
    local v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        if not u40[i] then
            if not u40[i] then
                v1 = HttpService:UrlEncode((tostring(j)))
                table.insert(v3, (("%*=%*"):format(i, v1)))
            end
        elseif type(j) == "table" then
            for k, n in j do
                v2 = HttpService:UrlEncode((tostring(n)))
                table.insert(v3, (("%*=%*"):format(i, v2)))
            end
        elseif not u40[i] then
            v1 = HttpService:UrlEncode((tostring(j)))
            table.insert(v3, (("%*=%*"):format(i, v1)))
        end
    end

    return table.concat(v3, "&")
end

return {
    getCatalogV2SearchItemDetails = function(a1, a2)
        -- Line: 42
        -- upvalues: buildQueryStringWithArrayParams (val), Url (val), makeAXResponseHandler (val)
        -- upvalues: normalizeCatalogV2SearchItemDetails (val), constants (val)
        -- types: a1: function
        local v1, v2 = a1(("%*v2/search/items/details?%*"):format(Url.CATALOG_URL, (buildQueryStringWithArrayParams(a2))), "GET")
        return makeAXResponseHandler(
            v1,
            normalizeCatalogV2SearchItemDetails,
            {
                modelMismatchCounter = constants.FETCH_CATALOG_V2_SEARCH_ITEM_DETAILS_MODEL_MISMATCH_COUNTER_NAME,
                latencyCounter = constants.FETCH_CATALOG_V2_SEARCH_ITEM_DETAILS_LATENCY_COUNTER_NAME,
            }
        ), v2
    end,
    buildQueryStringWithArrayParams = buildQueryStringWithArrayParams,
}