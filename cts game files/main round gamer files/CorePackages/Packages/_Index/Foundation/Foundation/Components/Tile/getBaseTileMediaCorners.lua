-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Tile.getBaseTileMediaCorners
-- Decompile time: 0.69 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Providers.Style.Tokens)

local u13 = UDim.new(0, 0)

return function(a1, a2) -- Line: 16; upvalues: u13 (val); types: a2: boolean?
    local v1
    local v2 = UDim.new(0, a1.Radius.Medium)

    return {
        TopLeftRadius = v2,
        TopRightRadius = v2,
        BottomLeftRadius = if not a2 then v2 else u13,
        BottomRightRadius = v1,
    }
end