-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.blendColors
-- Decompile time: 1.50 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Components.Types)

return function(a1, a2) -- Line: 14; types: a2: table
    local v1 = 1 - (a2.Transparency or 0)
    local v2 = 1 - (a1.Transparency or 0)

    if v1 ~= 1 and v2 ~= 0 and a1.Color3 ~= nil then
        if v1 == 0 then
            return a1
        end

        local v3 = 1 - v1
        local v4 = v1 + v2 * v3
        local v5 = v4 > 0 and 1 / v4 or 0

        return {
            Color3 = Color3.new((a2.Color3.R * v1 + a1.Color3.R * (v2 * v3)) * v5, (a2.Color3.G * v1 + a1.Color3.G * (v2 * v3)) * v5, (a2.Color3.B * v1 + a1.Color3.B * (v2 * v3)) * v5),
            Transparency = 1 - v4,
        }
    end

    return a2
end