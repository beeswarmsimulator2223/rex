-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.PurchaseBulkItems
-- Decompile time: 3.94 ms

local HttpService = game:GetService("HttpService")
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Http = require(Parent.Http)
local myRoduxNetworkingImpl = require(ProfilePlatform.Networking.myRoduxNetworkingImpl)
local u23 = ("%*cloud/v2/avatar-marketplace-orders"):format(Http.Url.APIS_URL)

return function(a1)
    -- Line: 21
    -- upvalues: HttpService (val), u23 (val), myRoduxNetworkingImpl (val)
    -- types: a1: table
    return myRoduxNetworkingImpl(
        ("%*?idempotencyKey.key=%*"):format(u23, (HttpService:GenerateGUID(false))),
        "POST",
        {
            postBody = HttpService:JSONEncode({
                purchasingUser = ("users/%*"):format(a1.userId),
                context = {productSurface = "MARKETPLACE_UA"},
                fulfillmentGroups = {{strategy = "BEST_EFFORT", lineItems = a1.lineItems}},
            }),
        }
    )
end