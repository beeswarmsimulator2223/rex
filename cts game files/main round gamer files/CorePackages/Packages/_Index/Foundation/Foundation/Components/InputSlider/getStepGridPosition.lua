-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InputSlider.getStepGridPosition
-- Decompile time: 0.39 ms

return function(a1, a2, a3) -- Line: 8; types: a1: number, a2: number, a3: userdata
    local v1 = (a1 - a3.Min) / a2
    local v2 = math.round(v1)

    if (math.abs(v1 - v2)) < 1e-09 then
        return v2
    end

    return v1
end