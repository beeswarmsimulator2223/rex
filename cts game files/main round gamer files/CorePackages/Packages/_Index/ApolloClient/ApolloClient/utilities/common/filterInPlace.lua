-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.common.filterInPlace
-- Decompile time: 1.05 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
local Array = require(Parent_4.LuauPolyfill).Array

return {
    filterInPlace = function(a1, a2, a3) -- Line: 23; upvalues: Array (val); types: a2: function
        local u3 = 1
        Array.forEach(
            a1,
            function(a1_2, a2_2) -- Line: 25; upvalues: a2 (val), a1 (val), u3 (ref)
                if a2(a1_2, a2_2, a1) then
                    a1[u3] = a1_2
                    u3 = u3 + 1
                end
            end,
            a3
        )

        a1[u3] = nil

        return a1
    end,
}