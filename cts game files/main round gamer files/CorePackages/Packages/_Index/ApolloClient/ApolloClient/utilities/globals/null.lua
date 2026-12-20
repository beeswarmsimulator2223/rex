-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.globals.null
-- Decompile time: 1.14 ms

local Parent = script.Parent.Parent.Parent.Parent
local Boolean = (require(Parent.LuauPolyfill)).Boolean
local u9 = {__value = "null"}

return {
    NULL = u9,
    toJSBoolean = function(a1) -- Line: 19; upvalues: Boolean (val), u9 (val)
        return Boolean.toJSBoolean(a1) and a1 ~= u9
    end,
}