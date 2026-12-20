-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.WebApi.postRejectGift
-- Decompile time: 0.49 ms

local Gifting = script:FindFirstAncestor("Gifting")
local fetchGifting = require(Gifting.WebApi.fetchGifting)
local Urls = require(Gifting.WebApi.Urls)

require(Gifting.Types)

return function(a1, a2) -- Line: 17; upvalues: fetchGifting (val), Urls (val)
    return fetchGifting({
        method = "POST",
        analyticsKey = "gifting.reject",
        network = a2,
        url = Urls.reject(),
        body = a1,
        decode = function() -- Line: 24
            return {}
        end,
    })
end