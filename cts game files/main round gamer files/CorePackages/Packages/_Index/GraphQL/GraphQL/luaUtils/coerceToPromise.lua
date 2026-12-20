-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.luaUtils.coerceToPromise
-- Decompile time: 0.57 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent

require(Parent.LuauPolyfill)

local Promise = require(Parent.Promise)
require(Parent_2.jsutils.PromiseOrValue)

return {
    coerceToPromise = function(a1) -- Line: 10; upvalues: Promise (val)
        if Promise.is(a1) then
            return a1
        end

        return (Promise.resolve(a1))
    end,
}