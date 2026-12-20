-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Image.ImageSet.getScaledSlice
-- Decompile time: 0.90 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Foundation.Components.Types)

local FoundationImages = require(Parent.FoundationImages)

return function(a1, a2) -- Line: 9; upvalues: FoundationImages (val); types: a1: userdata?, a2: number?
    local v1 = FoundationImages.getResolutionScale()

    if a1 then
        local v2 = a1.Min * v1
        local v3 = a1.Max * v1
        a1 = Rect.new(v2, v3)
        a2 = (a2 or 1) / v1
    end

    return {center = a1, scale = a2}
end