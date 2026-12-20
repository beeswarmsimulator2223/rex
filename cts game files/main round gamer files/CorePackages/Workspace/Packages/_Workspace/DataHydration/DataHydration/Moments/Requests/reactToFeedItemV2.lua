-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Requests.reactToFeedItemV2
-- Decompile time: 0.95 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)

require(Parent.MomentsTypes)
require(DataHydration.Moments.MomentsStoreTypes)

local constructApiUrl = require(DataHydration.Moments.Util.constructApiUrl)

return function(a1, a2) -- Line: 20; upvalues: constructApiUrl (val), HttpClient (val)
    local v1, v2 = constructApiUrl("content-captures-api/v2/moments/react-to-feed-item-v2")
    return HttpClient.fetch({
        method = "POST",
        analyticsKey = "moments.react-to-feed-item-v2",
        url = v1,
        headers = v2,
        body = a1,
        network = a2,
        decode = function(a1) -- Line: 33
            return a1 or {}
        end,
    })
end