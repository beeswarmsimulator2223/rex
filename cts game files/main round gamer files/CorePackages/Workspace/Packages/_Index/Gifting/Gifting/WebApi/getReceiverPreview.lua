-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.WebApi.getReceiverPreview
-- Decompile time: 1.01 ms

local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local Promise = require(Parent.Promise)
local GiftErrorModel = require(Gifting.Models.GiftErrorModel)
local GiftModelUtils = require(Gifting.Models.GiftModelUtils)
local ReceiverPreviewResponseModel = require(Gifting.Models.ReceiverPreviewResponseModel)
local fetchGifting = require(Gifting.WebApi.fetchGifting)
local Urls = require(Gifting.WebApi.Urls)

require(Gifting.Types)

return function(a1, a2)
    -- Line: 17
    -- upvalues: GiftModelUtils (val), Promise (val), GiftErrorModel (val), fetchGifting (val), Urls (val)
    -- upvalues: ReceiverPreviewResponseModel (val)
    -- types: a1: string
    local v1, v2 = GiftModelUtils.nonEmptyString(a1)

    if not v1 then
        return Promise.reject(GiftErrorModel.invalidRequest((("giftId: %*"):format(v2))))
    end

    return fetchGifting({
        method = "GET",
        analyticsKey = "gifting.receiver-preview",
        network = a2,
        url = Urls.receiverPreview(a1),
        decode = ReceiverPreviewResponseModel.format,
    })
end