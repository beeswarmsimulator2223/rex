-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.jsutils.promiseForObject
-- Decompile time: 0.92 ms

local Parent = script.Parent.Parent.Parent
local Promise = require(Parent.Promise)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object

require(script.Parent.ObjMap)

return {
    promiseForObject = function(a1) -- Line: 19; upvalues: Object (val), Array (val), Promise (val)
        local u4 = Object.keys(a1)
        local v1 = Array.map(
            u4,
            function(a1_2) -- Line: 21; upvalues: a1 (val), Promise (upval)
                local v1 = a1[a1_2]

                if Promise.is(v1) then
                    return v1
                end

                return Promise.resolve(v1)
            end
        )

        return (Promise.all(v1)):andThen(function(a1) -- Line: 31; upvalues: Array (upval), u4 (val)
            return Array.reduce(
                a1,
                function(a1, a2, a3) -- Line: 32; upvalues: u4 (upval)
                    a1[u4[a3]] = a2
                    return a1
                end,
                {}
            )
        end)
    end,
}