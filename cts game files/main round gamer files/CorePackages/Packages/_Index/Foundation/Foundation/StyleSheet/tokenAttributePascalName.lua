-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.StyleSheet.tokenAttributePascalName
-- Decompile time: 0.87 ms

local colorScopeKeepPrefix = require(script.Parent.colorScopeKeepPrefix)

local function kebabToPascal(a1) -- Line: 3; types: a1: string
    return ((a1:gsub(
        "^%-?(.)",
        function(a1) -- Line: 4
            return a1:upper()
        end
    )):gsub(
        "%-(.)",
        function(a1) -- Line: 7
            return a1:upper()
        end
    ))
end

return function(a1, a2)
    -- Line: 15
    -- upvalues: kebabToPascal (val), colorScopeKeepPrefix (val)
    -- types: a1: string, a2: string
    local v1 = kebabToPascal(a2)

    if colorScopeKeepPrefix[a1] and string.sub(v1, 1, #a1) == a1 then
        return (string.sub(v1, #a1 + 1))
    end

    return v1
end