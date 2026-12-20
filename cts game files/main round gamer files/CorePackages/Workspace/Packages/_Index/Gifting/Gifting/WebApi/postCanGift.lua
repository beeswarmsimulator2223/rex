-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.WebApi.postCanGift
-- Decompile time: 1.33 ms

local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local Promise = require(Parent.Promise)
local t = require(Parent.t)
local CanGiftResponseModel = require(Gifting.Models.CanGiftResponseModel)
local GiftErrorModel = require(Gifting.Models.GiftErrorModel)
local fetchGifting = require(Gifting.WebApi.fetchGifting)
local Urls = require(Gifting.WebApi.Urls)

require(Gifting.Types)

local u40 = t.strictInterface({
    items = t.array(
        t.strictInterface({itemType = t.string, itemId = t.string})
    ),
})

return function(a1, a2)
    -- Line: 29
    -- upvalues: u40 (val), Promise (val), GiftErrorModel (val), fetchGifting (val), Urls (val)
    -- upvalues: CanGiftResponseModel (val)
    -- types: a1: table
    local v1, v2 = u40(a1)

    if not v1 then
        return Promise.reject(GiftErrorModel.invalidRequest(v2))
    end

    return fetchGifting({
        method = "POST",
        analyticsKey = "gifting.can-gift",
        network = a2,
        url = Urls.canGift(),
        body = a1,
        decode = CanGiftResponseModel.format,
    })
end