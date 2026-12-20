-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.calculateSliderFraction
-- Decompile time: 1.36 ms

return function(a1, a2, a3) -- Line: 1; types: a1: userdata, a2: userdata, a3: boolean
    local AbsolutePosition = a2.AbsolutePosition
    local AbsoluteSize = a2.AbsoluteSize
    local v1 = AbsolutePosition + AbsoluteSize * 0.5
    local v2 = math.rad(a2.AbsoluteRotation)

    return (math.clamp(((a1 - v1):Dot(if not a3 then Vector2.new(math.cos(v2), (math.sin(v2))) else Vector2.new(math.sin(v2), -math.cos(v2)))) / (if not a3 then AbsoluteSize.X else AbsoluteSize.Y) + 0.5, 0, 1))
end