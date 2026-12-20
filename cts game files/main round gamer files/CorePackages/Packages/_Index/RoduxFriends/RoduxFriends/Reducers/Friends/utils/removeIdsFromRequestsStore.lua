-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Reducers.Friends.utils.removeIdsFromRequestsStore
-- Decompile time: 0.67 ms

local Parent = (script:FindFirstAncestor("RoduxFriends")).Parent
local llama = require(Parent.llama)

return function(a1, a2) -- Line: 5; upvalues: llama (val); types: a2: table
    local v1 = {}

    for k, v in pairs(a2) do
        v1[v] = llama.None
    end

    return llama.Dictionary.join(a1, v1)
end