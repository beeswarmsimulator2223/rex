-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react.components.Mutation
-- Decompile time: 1.29 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Boolean = (require(Parent.LuauPolyfill)).Boolean

require(Parent_2.core)
require(script.Parent.types)

local useMutation = require(script.Parent.Parent.hooks).useMutation

function v1.Mutation(a1) -- Line: 31; upvalues: useMutation (val), Boolean (val)
    local v1, v2 = table.unpack(useMutation(a1.mutation, a1), 1, 2)

    if Boolean.toJSBoolean(a1.children) then
        return a1.children(v1, v2)
    end

    return nil
end

return v1