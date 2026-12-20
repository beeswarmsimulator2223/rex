-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Icon.migrateFontSize
-- Decompile time: 0.97 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Providers.Style.Tokens)

return function(a1, a2) -- Line: 6; types: a1: number
    local Size_100 = a2.Size.Size_100
    local Size_600 = a2.Size.Size_600
    local Size_900 = a2.Size.Size_900

    if Size_600 <= a1 and a1 <= Size_900 then
        a1 = Size_600
    end

    return math.round(a1 / Size_100) * Size_100
end