-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.WebApi.postFindRecipients
-- Decompile time: 0.56 ms

local Gifting = script:FindFirstAncestor("Gifting")
local FindRecipientsResponseModel = require(Gifting.Models.FindRecipientsResponseModel)
local fetchGifting = require(Gifting.WebApi.fetchGifting)
local Urls = require(Gifting.WebApi.Urls)

require(Gifting.Types)

return function(a1, a2)
    -- Line: 24
    -- upvalues: fetchGifting (val), Urls (val), FindRecipientsResponseModel (val)
    -- types: a1: table
    return fetchGifting({
        method = "POST",
        analyticsKey = "gifting.find-recipients",
        network = a2,
        url = Urls.findRecipients(),
        body = a1,
        decode = FindRecipientsResponseModel.format,
    })
end