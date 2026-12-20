-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Requests.postMomentsUsageHeartbeat
-- Decompile time: 1.08 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)

require(DataHydration.Moments.MomentsStoreTypes)

local constructApiUrl = require(DataHydration.Moments.Util.constructApiUrl)
local decodeMomentsUsage = require(DataHydration.Moments.Util.decodeMomentsUsage)

return function(a1) -- Line: 18; upvalues: constructApiUrl (val), HttpClient (val), decodeMomentsUsage (val)
    local v1, v2 = constructApiUrl("content-captures-api/v2/moments/usage/heartbeat")
    return HttpClient.fetch({
        method = "POST",
        analyticsKey = "moments.post-moments-usage-heartbeat",
        retry = false,
        url = v1,
        headers = v2,
        body = {},
        network = a1,
        decode = decodeMomentsUsage,
    })
end