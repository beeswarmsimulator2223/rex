-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.utils.throwServerError
-- Decompile time: 1.00 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Error = (require(Parent.LuauPolyfill)).Error

require(Parent_2.luaUtils.Response)

return {
    throwServerError = function(a1, a2, a3) -- Line: 31; upvalues: Error (val); types: a3: string
        local v1 = Error.new(a3)
        v1.name = "ServerError"
        v1.response = a1
        v1.statusCode = a1.status
        v1.result = a2

        error(v1)
    end,
}