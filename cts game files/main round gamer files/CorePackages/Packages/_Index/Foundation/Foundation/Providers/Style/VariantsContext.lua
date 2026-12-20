-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Style.VariantsContext
-- Decompile time: 1.72 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)

function getOrSet(a1, a2, a3, ...) -- Line: 7; types: a1: table, a3: function
    local v1 = a1[a2]

    if not v1 then
        a1[a2] = (a3(...))
    end

    return v1
end

function useVariantsState() -- Line: 22; upvalues: React (val)
    local u3 = React.useRef({})
    local u7 = React.useRef(nil)

    return React.useCallback(
        function(a1, a2, a3) -- Line: 26; upvalues: u7 (val), u3 (val); types: a1: string, a2: function
            if u7.current ~= a3 then
                table.clear(u3.current)

                u7.current = a3
            end

            return getOrSet(u3.current, a1, a2, a3)
        end,
        {}
    )
end

local u13 = React.createContext(nil)

function useVariants(a1, a2, a3) -- Line: 39; upvalues: React (val), u13 (val); types: a1: string, a2: function
    local v1 = React.useContext(u13)

    if v1 == nil then
        error("VariantsContext hasn't been instantiated")
    end

    return v1(a1, a2, a3)
end

return {useVariants = useVariants, useVariantsState = useVariantsState, Provider = u13.Provider}