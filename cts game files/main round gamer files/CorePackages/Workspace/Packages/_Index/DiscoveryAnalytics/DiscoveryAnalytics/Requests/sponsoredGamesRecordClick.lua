-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Requests.sponsoredGamesRecordClick
-- Decompile time: 0.45 ms

local Parent = (script:FindFirstAncestor("DiscoveryAnalytics")).Parent
local Url = require(Parent.Http).Url

return function(a1, a2) -- Line: 6; upvalues: Url (val); types: a2: string
    return a1(
        string.format("%sv1/sponsored-games/click", Url.ADS_URL),
        "POST",
        {postBody = "\"" .. a2 .. "\""}
    )
end