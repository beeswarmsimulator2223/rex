-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.http.selectURI
-- Decompile time: 1.25 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
local Boolean = (require(Parent_4.LuauPolyfill)).Boolean
local v1 = {}

require(script.Parent.Parent.core.types)

function v1.selectURI(a1, a2) -- Line: 19; upvalues: Boolean (val)
    local uri = a1:getContext().uri

    if Boolean.toJSBoolean(uri) then
        return uri
    end

    if typeof(a2) == "function" then
        return a2(a1)
    end

    return Boolean.toJSBoolean(a2) and a2 or "/graphql"
end

return v1