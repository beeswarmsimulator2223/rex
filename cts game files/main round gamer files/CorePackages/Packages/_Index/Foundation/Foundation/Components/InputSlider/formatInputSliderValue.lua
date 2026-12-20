-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InputSlider.formatInputSliderValue
-- Decompile time: 0.44 ms

return function(a1) -- Line: 3; types: a1: number
    local v1 = math.floor(a1 * 1000 + 0.5) / 1000

    if v1 == 0 then
        v1 = 0
    end

    return (tostring(v1))
end