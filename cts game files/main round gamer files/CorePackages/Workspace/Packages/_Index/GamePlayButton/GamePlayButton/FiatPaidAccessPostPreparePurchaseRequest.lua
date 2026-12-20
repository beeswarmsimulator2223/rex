-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.FiatPaidAccessPostPreparePurchaseRequest
-- Decompile time: 0.70 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local HttpService = game:GetService("HttpService")
local Parent = GamePlayButton.Parent
local Url = require(Parent.Http).Url

return function(a1, a2, a3) -- Line: 21; upvalues: Url (val), HttpService (val)
    return a1(
        string.format("%s/fiat-paid-access-service/v1/purchase", Url.APIS_URL),
        "POST",
        {postBody = HttpService:JSONEncode({expected_base_price_id = a3, root_place_id = a2})}
    )
end