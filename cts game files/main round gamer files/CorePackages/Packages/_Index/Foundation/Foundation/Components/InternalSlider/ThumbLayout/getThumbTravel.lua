-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.ThumbLayout.getThumbTravel
-- Decompile time: 0.36 ms

return function(a1, a2, a3) -- Line: 4; types: a1: number, a2: number, a3: boolean?
    local v1 = 1 - (if not a3 then a1 - 1 else a1) * a2

    if v1 > 0 then
        return v1
    end

    return nil
end