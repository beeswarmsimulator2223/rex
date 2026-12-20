-- Script path: game:GetService("CorePackages").Packages._Index.SignalsExperimental.SignalsExperimental.onDisposed
-- Decompile time: 0.85 ms

local Parent_2 = script.Parent.Parent
require(Parent_2.Signals)

return function(a1, a2) -- Line: 7
    a1(function(a1, a2_2) -- Line: 8; upvalues: a2 (val); types: a2_2: boolean?
        if a2_2 then
            a2()
        end

        return 0
    end)
end