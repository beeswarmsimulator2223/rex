-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.optimism.helpers
-- Decompile time: 0.78 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent

require(Parent.LuauPolyfill)
require(script.Parent.helpers_types)

return {
    hasOwnProperty = require(Parent_2.luaUtils.hasOwnProperty),
    toArray = function(a1) -- Line: 23
        if a1._array then
            return table.clone(a1._array)
        end

        local u5 = {}
        a1:forEach(function(a1) -- Line: 31; upvalues: u5 (val)
            table.insert(u5, a1)
        end)

        return u5
    end,
    maybeUnsubscribe = function(a1) -- Line: 41
        local unsubscribe = a1.unsubscribe

        if type(unsubscribe) == "function" then
            a1.unsubscribe = nil
            unsubscribe()
        end
    end,
}