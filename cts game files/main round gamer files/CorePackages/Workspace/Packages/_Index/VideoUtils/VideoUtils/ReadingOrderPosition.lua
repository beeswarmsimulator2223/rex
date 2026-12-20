-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.ReadingOrderPosition
-- Decompile time: 0.55 ms

local u0 = {}

function u0.getOffset(a1, a2, a3) -- Line: 6; types: a1: number, a2: number, a3: number
    return a1 / a3 * a2
end

function u0.get(a1, a2, a3, a4)
    -- Line: 10
    -- upvalues: u0 (val)
    -- types: a1: number, a2: number, a3: number, a4: number
    return a1 + u0.getOffset(a2, a3, a4)
end

return u0