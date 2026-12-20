-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalDrawer.useSurfaceWidth
-- Decompile time: 0.77 ms

local Foundation = script:FindFirstAncestor("Foundation")
local useScreenSize = require(Foundation.Components.Sheet.useScreenSize)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1, a2, a3)
    -- Line: 8
    -- upvalues: useTokens (val), useScreenSize (val)
    -- types: a1: number, a2: number, a3: number?
    local v1 = useTokens()
    local v2 = math.min(a1, (math.max(useScreenSize().X - v1.Size.Size_1200 - a2, 0)))

    return v2, v2 + a2 + (a3 or 0)
end