-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.calculateSliderStepValue
-- Decompile time: 0.84 ms

return function(a1, a2, a3) -- Line: 1; types: a1: number, a2: number, a3: userdata
    if a2 > 0 then
        return (math.clamp(a3.Min + (math.floor((a1 - a3.Min) / a2 + 0.5)) * a2, a3.Min, a3.Max))
    end

    return a1
end