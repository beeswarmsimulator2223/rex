-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NumberInput.calculateNumberInputValueFromPositions
-- Decompile time: 0.52 ms

return function(a1, a2, a3, a4, a5) -- Line: 5; types: a1: number, a2: number, a3: number, a4: number, a5: number?
    return a1 + math.floor((a3 - a2) * (a5 or 1)) * a4
end