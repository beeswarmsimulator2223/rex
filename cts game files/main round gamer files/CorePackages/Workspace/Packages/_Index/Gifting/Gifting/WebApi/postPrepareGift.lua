-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.WebApi.postPrepareGift
-- Decompile time: 0.86 ms

local Gifting = script:FindFirstAncestor("Gifting")
local PrepareGiftResponseModel = require(Gifting.Models.PrepareGiftResponseModel)
local fetchGifting = require(Gifting.WebApi.fetchGifting)
local Urls = require(Gifting.WebApi.Urls)

require(Gifting.Types)

return function(a1, a2)
    -- Line: 22
    -- upvalues: fetchGifting (val), Urls (val), PrepareGiftResponseModel (val)
    -- types: a1: table
    return fetchGifting({
        method = "POST",
        analyticsKey = "gifting.prepare",
        network = a2,
        url = Urls.prepare(),
        body = a1,
        decode = PrepareGiftResponseModel.format,
    })
end