-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Requests.PurchaseItems
-- Decompile time: 1.77 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local Http = require(Parent.Http)
local FFlagAXMISEnableMultiShoppingUnifiedEvents = (require(Parent.AvatarExperienceFlags)).FFlagAXMISEnableMultiShoppingUnifiedEvents
local u24 = ("%*cloud/v2/avatar-marketplace-orders"):format(Http.Url.APIS_URL)

return function(a1)
    -- Line: 31
    -- upvalues: FFlagAXMISEnableMultiShoppingUnifiedEvents (val), HttpService (val), u24 (val)
    -- types: a1: table
    local v1 = {}

    if FFlagAXMISEnableMultiShoppingUnifiedEvents then
        if a1.lookId then
            table.insert(v1, a1.lookId)
        end

        if a1.makeupLookId then
            table.insert(v1, a1.makeupLookId)
        end
    end

    return a1.networkImpl(
        ("%*?idempotencyKey.key=%*"):format(u24, (HttpService:GenerateGUID(false))),
        "POST",
        {
            postBody = HttpService:JSONEncode({
                purchasingUser = ("users/%*"):format(a1.userId),
                context = {
                    productSurface = "MARKETPLACE_UA",
                    lookId = a1.lookId,
                    lookContext = if not FFlagAXMISEnableMultiShoppingUnifiedEvents then nil else {lookIds = v1},
                },
                fulfillmentGroups = {{strategy = "BEST_EFFORT", lineItems = a1.lineItems}},
            }),
        }
    )
end