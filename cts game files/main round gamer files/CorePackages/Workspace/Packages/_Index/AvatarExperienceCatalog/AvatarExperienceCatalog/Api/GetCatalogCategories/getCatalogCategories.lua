-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.GetCatalogCategories.getCatalogCategories
-- Decompile time: 1.58 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent

require(Parent.AvatarExperienceCommon)

local Url = (require(Parent.Http)).Url
require(Parent.LuauPolyfill)

local makeAXResponseHandler = require(AvatarExperienceCatalog.Utils.makeAXResponseHandler)
local normalizeCatalogCategories = require(script.Parent.normalizeCatalogCategories)
local constants = require(script.Parent.constants)

return {
    getCatalogCategories = function(a1, a2)
        -- Line: 15
        -- upvalues: Url (val), makeAXResponseHandler (val), normalizeCatalogCategories (val), constants (val)
        -- types: a1: function, a2: number
        local v1, v2 = a1(
            ("%*marketplace-widgets/v1/pills?%*"):format(
                Url.APIS_URL,
                (Url:makeQueryString({versionId = a2}))
            ),
            "GET"
        )
        return makeAXResponseHandler(
            v1,
            normalizeCatalogCategories,
            {
                modelMismatchCounter = constants.FETCH_CATALOG_CATEGORIES_MODEL_MISMATCH_COUNTER_NAME,
                latencyCounter = constants.FETCH_CATALOG_CATEGORIES_LATENCY_COUNTER_NAME,
            }
        ), v2
    end,
}