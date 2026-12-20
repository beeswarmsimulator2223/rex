-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.isScrollingFrameOverflowingY
-- Decompile time: 0.56 ms

return function(a1, a2) -- Line: 1; types: a1: userdata, a2: number?
    local v1 = if a2 == nil then 1 else a2
    local Y = a1.AbsoluteCanvasSize.Y

    return a1.AbsoluteWindowSize.Y + v1 < Y
end