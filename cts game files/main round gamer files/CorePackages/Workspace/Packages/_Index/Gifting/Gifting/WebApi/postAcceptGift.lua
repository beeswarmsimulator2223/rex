-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.WebApi.postAcceptGift
-- Decompile time: 0.52 ms

local Gifting = script:FindFirstAncestor("Gifting")
local fetchGifting = require(Gifting.WebApi.fetchGifting)
local Urls = require(Gifting.WebApi.Urls)

require(Gifting.Types)

return function(a1, a2) -- Line: 20; upvalues: fetchGifting (val), Urls (val)
    return fetchGifting({
        method = "POST",
        analyticsKey = "gifting.accept",
        network = a2,
        url = Urls.accept(),
        body = a1,
        decode = function() -- Line: 27
            return {}
        end,
    })
end