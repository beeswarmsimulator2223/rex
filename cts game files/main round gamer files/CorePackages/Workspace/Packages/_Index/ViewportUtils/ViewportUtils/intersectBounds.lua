-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ViewportUtils.ViewportUtils.intersectBounds
-- Decompile time: 2.16 ms

local u4 = table.freeze({min = Vector2.zero, max = Vector2.zero})
return function(a1, a2) -- Line: 8; upvalues: u4 (val); types: a1: table, a2: table
    local v1 = {
        min = Vector2.new(math.max(a1.min.X, a2.min.X), (math.max(a1.min.Y, a2.min.Y))),
        max = Vector2.new(math.min(a1.max.X, a2.max.X), (math.min(a1.max.Y, a2.max.Y))),
    }

    if v1.max.X <= v1.min.X or v1.max.Y <= v1.min.Y then
        return u4
    end

    return v1
end