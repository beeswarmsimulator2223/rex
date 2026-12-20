-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react.components.Query
-- Decompile time: 1.70 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object

require(Parent_2.core)
require(script.Parent.types)

local useQuery = (require(script.Parent.Parent.hooks)).useQuery

function v1.Query(a1) -- Line: 27; upvalues: Object (val), useQuery (val), Boolean (val)
    local children = a1.children
    local v1 = useQuery(
        a1.query,
        (Object.assign(
            {},
            a1,
            {children = Object.None, query = Object.None}
        ))
    )

    if Boolean.toJSBoolean(v1) then
        return children(v1)
    end

    return nil
end

return v1