-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Http.Requests.PostUpsellTrialOptIn
-- Decompile time: 0.90 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("PhoneUpsell")).Parent
local Url = require(Parent.Http).Url

return function(a1, a2) -- Line: 6; upvalues: Url (val), HttpService (val); types: a2: string
    return a1(
        string.format("%supsellcard/trial-opt-in", Url.APIS_URL),
        "POST",
        {postBody = HttpService:JSONEncode({upsellCardType = a2})}
    )
end