-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.blendTransparencies
-- Decompile time: 0.38 ms

return function(a1, a2) -- Line: 1; types: a1: number?, a2: number?
    if a1 == nil then
        return a2 or 0
    end

    if a2 == nil then
        return a1 or 0
    end

    return 1 - (1 - a1) * (1 - a2)
end