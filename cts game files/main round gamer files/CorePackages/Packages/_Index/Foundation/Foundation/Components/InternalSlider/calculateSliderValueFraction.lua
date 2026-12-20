-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.calculateSliderValueFraction
-- Decompile time: 0.33 ms

return function(a1, a2) -- Line: 1; types: a1: number, a2: userdata
    return (math.clamp((a1 - a2.Min) / (a2.Max - a2.Min), 0, 1))
end