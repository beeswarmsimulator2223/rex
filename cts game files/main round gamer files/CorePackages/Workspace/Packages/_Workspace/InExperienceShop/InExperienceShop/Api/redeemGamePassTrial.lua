-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.redeemGamePassTrial
-- Decompile time: 1.50 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Url = (require(Parent.Http)).Url
local HttpClient = require(Parent.HttpClient)
local asPromise = HttpClient.asPromise
local createRequest = HttpClient.createRequest
local createRequestInternalNetwork = HttpClient.createRequestInternalNetwork
local decodeJson = HttpClient.decodeJson
local encodeRaw = HttpClient.encodeRaw
local getShopPurchasePayload = require(InExperienceShop.Utils.getShopPurchasePayload)

return {
    redeemGamePassTrial = function(a1)
        -- Line: 18
        -- upvalues: createRequest (val), createRequestInternalNetwork (val), Url (val), getShopPurchasePayload (val)
        -- upvalues: encodeRaw (val), decodeJson (val), asPromise (val)
        -- types: a1: number
        return asPromise(
            (createRequest({
                method = "POST",
                analyticsKey = "game-passes.redeem-trial",
                networkImpl = createRequestInternalNetwork(),
                url = ("%*game-passes/v1/game-passes/%*/trial:redeem"):format(Url.APIS_URL, a1),
                body = getShopPurchasePayload(),
                headers = {},
                encode = encodeRaw("application/json"),
                decode = decodeJson(function(a1) -- Line: 26
                    return a1
                end),
            }))
        )
    end,
}