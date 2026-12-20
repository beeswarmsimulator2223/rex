-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.prettyPrintVector3
-- Decompile time: 0.98 ms

local u0 = {}
return function(a1, a2) -- Line: 7; upvalues: u0 (val); types: a1: vector, a2: number?
    local v1 = a2 or 2

    if not u0[v1] then
        local v2 = string.format("%%.%df", v1)
        u0[v1] = (string.format("%s, %s, %s", v2, v2, v2))
    end

    return string.format(u0[v1], a1.X, a1.Y, a1.Z)
end