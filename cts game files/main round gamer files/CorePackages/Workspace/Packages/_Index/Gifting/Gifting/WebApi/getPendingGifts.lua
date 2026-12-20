-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.WebApi.getPendingGifts
-- Decompile time: 1.00 ms

local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local Promise = require(Parent.Promise)
local t = require(Parent.t)
local GiftErrorModel = require(Gifting.Models.GiftErrorModel)
local PendingGiftsResponseModel = require(Gifting.Models.PendingGiftsResponseModel)
local fetchGifting = require(Gifting.WebApi.fetchGifting)
local Urls = require(Gifting.WebApi.Urls)

require(Gifting.Types)

local u36 = t.optional(t.intersection(t.integer, t.numberPositive))

return function(a1, a2, a3)
    -- Line: 22
    -- upvalues: u36 (val), Promise (val), GiftErrorModel (val), fetchGifting (val), Urls (val)
    -- upvalues: PendingGiftsResponseModel (val)
    -- types: a1: number?, a2: string?
    local v1, v2 = u36(a1)

    if not v1 then
        return Promise.reject(GiftErrorModel.invalidRequest((("limit: %*"):format(v2))))
    end

    return fetchGifting({
        method = "GET",
        analyticsKey = "gifting.pending",
        network = a3,
        url = Urls.pending(a1, a2),
        decode = PendingGiftsResponseModel.format,
    })
end