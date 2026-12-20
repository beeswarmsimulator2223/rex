-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Object.isFrozen
-- Decompile time: 0.63 ms

local __DEV__ = _G.__DEV__
local Parent_3 = script.Parent.Parent.Parent

require(Parent_3.ES7Types)

return function(a1) -- Line: 24; upvalues: __DEV__ (val)
    if __DEV__ then
        print("Luau now has a direct table.isfrozen call that can save the overhead of this library function call")
    end

    return table.isfrozen(a1)
end