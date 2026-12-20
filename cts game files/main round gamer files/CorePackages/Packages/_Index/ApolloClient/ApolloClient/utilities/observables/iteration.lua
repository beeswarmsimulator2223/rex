-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.observables.iteration
-- Decompile time: 0.89 ms

local Parent = script.Parent.Parent.Parent.Parent
local Array = (require(Parent.LuauPolyfill)).Array
local v1 = {}

require(script.Parent.Observable)

function v1.iterateObserversSafely(a1, a2, a3) -- Line: 26; upvalues: Array (val); types: a2: string
    local u3 = {}
    a1:forEach(function(a1) -- Line: 37; upvalues: a2 (val), u3 (val)
        if a1[a2] ~= nil then
            table.insert(u3, a1)
        end
    end)

    Array.forEach(
        u3,
        function(a1) -- Line: 43; upvalues: a2 (val), a3 (val)
            a1[a2](a1, a3)
        end
    )
end

return v1