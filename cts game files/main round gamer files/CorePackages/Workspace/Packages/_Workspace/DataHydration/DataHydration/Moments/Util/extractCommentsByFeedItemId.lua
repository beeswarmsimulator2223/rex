-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.extractCommentsByFeedItemId
-- Decompile time: 1.66 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.MomentsTypes)
require(DataHydration.Moments.MomentsStoreTypes)

local convertApiMomentComments = require(DataHydration.Moments.Util.convertApiMomentComments)

return function(a1) -- Line: 14; upvalues: convertApiMomentComments (val); types: a1: table?
    local feedItemId, v1
    local v2 = {}

    if a1 == nil then
        return v2
    end

    for i, j in a1 do
        feedItemId = j.feedItemId

        if type(feedItemId) == "string" and feedItemId ~= "" then
            v1 = convertApiMomentComments(j.comments)

            if v1 ~= nil then
                v2[feedItemId] = v1
            end
        end
    end

    return v2
end