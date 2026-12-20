-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.common.errorHandling
-- Decompile time: 0.82 ms

local v1 = {}
local Parent = script.Parent.Parent.Parent.Parent
local Boolean = (require(Parent.LuauPolyfill)).Boolean

require(Parent.GraphQL)

function v1.graphQLResultHasError(a1) -- Line: 18; upvalues: Boolean (val)
    local v1

    if not Boolean.toJSBoolean(a1.errors) then
        v1 = false
    else
        v1 = true

        if not (#a1.errors > 0) then
            v1 = false
        end
    end

    return v1
end

return v1