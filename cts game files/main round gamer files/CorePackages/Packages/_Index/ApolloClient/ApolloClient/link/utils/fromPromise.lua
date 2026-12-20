-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.utils.fromPromise
-- Decompile time: 1.31 ms

local v1 = {}
local Parent = script.Parent.Parent.Parent.Parent

require(Parent.LuauPolyfill)

local Observable = require(script.Parent.Parent.Parent.utilities).Observable

function v1.fromPromise(a1) -- Line: 21; upvalues: Observable (val)
    return Observable.new(function(a1_2) -- Line: 22; upvalues: a1 (val)
        (a1:andThen(function(a1) -- Line: 24; upvalues: a1_2 (val); types: a1: userdata
            a1_2:next(a1)
            a1_2:complete()
        end)):catch(function(a1) -- Line: 28; upvalues: a1_2 (val)
            a1_2.error(a1_2, a1)
        end)
    end)
end

return v1