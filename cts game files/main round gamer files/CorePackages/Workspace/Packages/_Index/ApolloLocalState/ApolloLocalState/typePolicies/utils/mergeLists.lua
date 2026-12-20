-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ApolloLocalState.ApolloLocalState.typePolicies.utils.mergeLists
-- Decompile time: 0.70 ms

local Parent = (script:FindFirstAncestor("ApolloLocalState")).Parent
local Array = require(Parent.LuauPolyfill).Array

return function(a1, a2) -- Line: 4; upvalues: Array (val)
    local v1 = a1 or {}
    local v2 = a2 or {}

    if #v2 == 0 then
        return v1
    end

    if #v1 == 0 then
        return v2
    end

    return Array.concat(table.clone(v1), v2)
end