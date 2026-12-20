-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.WebApi.postPurchaseGift
-- Decompile time: 0.46 ms

local Gifting = script:FindFirstAncestor("Gifting")
local fetchGifting = require(Gifting.WebApi.fetchGifting)
local Urls = require(Gifting.WebApi.Urls)

require(Gifting.Types)

return function(a1, a2) -- Line: 22; upvalues: fetchGifting (val), Urls (val)
    return fetchGifting({
        method = "POST",
        analyticsKey = "gifting.purchase",
        network = a2,
        url = Urls.purchase(),
        body = a1,
        decode = function() -- Line: 29
            return {}
        end,
    })
end