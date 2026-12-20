-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.jsutils.promiseReduce
-- Decompile time: 1.14 ms

local Parent_3 = script.Parent
local Parent_2 = Parent_3.Parent.Parent
local Array = (require(Parent_2.LuauPolyfill)).Array

require(Parent_3.PromiseOrValue)

local isPromise = (require(Parent_3.isPromise)).isPromise

return {
    promiseReduce = function(a1, a2, a3) -- Line: 26; upvalues: Array (val), isPromise (val); types: a2: function
        return Array.reduce(
            a1,
            function(a1, a2_2) -- Line: 31; upvalues: isPromise (upval), a2 (val)
                if isPromise(a1) then
                    return a1:andThen(function(a1) -- Line: 33; upvalues: a2 (upval), a2_2 (val)
                        return a2(a1, a2_2)
                    end)
                end

                return a2(a1, a2_2)
            end,
            a3
        )
    end,
}