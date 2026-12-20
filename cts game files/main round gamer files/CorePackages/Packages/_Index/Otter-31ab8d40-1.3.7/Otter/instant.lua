-- Script path: game:GetService("CorePackages").Packages._Index["Otter-31ab8d40-1.3.7"].Otter.instant
-- Decompile time: 0.58 ms

require(script.Parent.types)
return function(a1) -- Line: 5
    return {
        step = function() -- Line: 7; upvalues: a1 (val)
            return {complete = true, value = a1}
        end,
        startingValue = a1,
    }
end