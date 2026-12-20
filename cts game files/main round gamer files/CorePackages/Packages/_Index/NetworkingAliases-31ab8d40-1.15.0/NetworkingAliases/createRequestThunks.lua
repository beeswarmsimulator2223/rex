-- Script path: game:GetService("CorePackages").Packages._Index["NetworkingAliases-31ab8d40-1.15.0"].NetworkingAliases.createRequestThunks
-- Decompile time: 0.88 ms

local networkRequests = script.Parent.networkRequests
local createGetTagsFromUserIds = require(networkRequests.createGetTagsFromUserIds)
local createSetUserTag = require(networkRequests.createSetUserTag)

require(script.Parent.networkingAliasesTypes)

return function(a1) -- Line: 6; upvalues: createGetTagsFromUserIds (val), createSetUserTag (val)
    return {GetTagsFromUserIds = createGetTagsFromUserIds(a1), SetUserTag = createSetUserTag(a1)}
end