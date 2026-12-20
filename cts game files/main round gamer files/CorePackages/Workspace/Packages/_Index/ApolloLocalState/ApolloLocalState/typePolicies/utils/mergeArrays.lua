-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ApolloLocalState.ApolloLocalState.typePolicies.utils.mergeArrays
-- Decompile time: 1.09 ms

local Parent = (script:FindFirstAncestor("ApolloLocalState")).Parent
local Array = require(Parent.LuauPolyfill).Array

return function(a1, a2, a3) -- Line: 6; upvalues: Array (val)
    local v1 = a2 or {}
    local v2 = a3 or {}

    if #v2 == 0 then
        return v1
    end

    if #v1 == 0 then
        return v2
    end

    return Array.concat(table.clone(v1), v2)
end