-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.GetFaeStatus.getFaeStatus
-- Decompile time: 0.95 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Url = (require(Parent.Http)).Url

require(Parent.LuauPolyfill)

local makeAXResponseHandler = require(AvatarExperienceCatalog.Utils.makeAXResponseHandler)
local normalizeFaeStatus = require(script.Parent.normalizeFaeStatus)
local constants = require(script.Parent.constants)

return {
    getFaeStatus = function(a1)
        -- Line: 14
        -- upvalues: Url (val), makeAXResponseHandler (val), normalizeFaeStatus (val), constants (val)
        -- types: a1: function
        local v1, v2 = a1(
            ("%*access-management/v1/feature-access?%*"):format(
                Url.APIS_URL,
                (Url:makeQueryString({
                    featureNames = "ShowFaeUpsellInMarketplace,AllowFaeItemToBeClaimed",
                    nameSpace = "avatar_marketplace_user_journey/MarketplaceUserJourney",
                }))
            ),
            "GET"
        )
        return makeAXResponseHandler(
            v1,
            normalizeFaeStatus,
            {
                modelMismatchCounter = constants.FETCH_FAE_STATUS_MODEL_MISMATCH_COUNTER_NAME,
                latencyCounter = constants.FETCH_FAE_STATUS_LATENCY_COUNTER_NAME,
            }
        ), v2
    end,
}