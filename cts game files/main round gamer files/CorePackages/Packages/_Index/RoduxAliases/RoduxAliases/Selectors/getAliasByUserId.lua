-- Script path: game:GetService("CorePackages").Packages._Index.RoduxAliases.RoduxAliases.Selectors.getAliasByUserId
-- Decompile time: 0.39 ms

local Parent = script.Parent.Parent
local getDeepValue = require(Parent.getDeepValue)

require(Parent.RoduxAliasesTypes)

return function(a1) -- Line: 8; upvalues: getDeepValue (val)
    local keyPath = a1.keyPath
    return function(a1, a2) -- Line: 10; upvalues: getDeepValue (upval), keyPath (val)
        return getDeepValue(a1, keyPath .. ".byUserId")[a2]
    end
end