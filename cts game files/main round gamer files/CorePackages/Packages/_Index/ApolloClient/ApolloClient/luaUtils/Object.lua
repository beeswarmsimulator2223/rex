-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.luaUtils.Object
-- Decompile time: 1.29 ms

local Parent_3 = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent_3.LuauPolyfill)

return (LuauPolyfill.Object.assign(
    {},
    LuauPolyfill.Object,
    {
        getPrototypeOf = function(a1) -- Line: 12
            local v1 = getmetatable(a1)
            return not (v1 == false) and v1 or nil
        end,
        create = function(a1, a2) -- Line: 16
            if a2 == nil then
                a2 = {}
            end

            return (setmetatable(a2, a1))
        end,
    }
))