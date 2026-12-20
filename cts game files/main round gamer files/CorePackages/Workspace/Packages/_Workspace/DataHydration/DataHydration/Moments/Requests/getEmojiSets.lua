-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Requests.getEmojiSets
-- Decompile time: 1.72 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)

require(Parent.MomentsTypes)
require(DataHydration.Moments.MomentsStoreTypes)

local constructApiUrl = require(DataHydration.Moments.Util.constructApiUrl)
local decodeEmojiSets = require(DataHydration.Moments.Util.decodeEmojiSets)

return function(a1) -- Line: 16; upvalues: constructApiUrl (val), HttpClient (val), decodeEmojiSets (val)
    local v1, v2 = constructApiUrl("emoji-api/v1/get-emoji-sets?product=Moments")
    return HttpClient.fetch({
        method = "GET",
        analyticsKey = "moments.get-emoji-sets",
        url = v1,
        headers = v2,
        network = a1,
        decode = function(a1) -- Line: 25; upvalues: decodeEmojiSets (upval)
            return decodeEmojiSets.decodeGetEmojiSetsResponse(a1)
        end,
    })
end