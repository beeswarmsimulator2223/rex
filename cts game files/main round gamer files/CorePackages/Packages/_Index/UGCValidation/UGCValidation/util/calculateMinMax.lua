-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.calculateMinMax
-- Decompile time: 1.42 ms

local function compare(a1, a2, a3) -- Line: 5; types: a1: vector?, a2: vector?, a3: function
    if a1 and a2 then
        return (Vector3.new(a3(a1.X, a2.X), a3(a1.Y, a2.Y), (a3(a1.Z, a2.Z))))
    end

    return a1 or a2
end

return function(a1, a2, a3, a4) -- Line: 14; types: a1: vector?, a2: vector?, a3: vector?, a4: vector?
    local min = math.min
    local v1 = if not a1 or not a3 then
        a1 or a3
    else
        Vector3.new(min(a1.X, a3.X), min(a1.Y, a3.Y), (min(a1.Z, a3.Z)))
    local max = math.max

    if a2 and a4 then
        return v1,
            (Vector3.new(max(a2.X, a4.X), max(a2.Y, a4.Y), (max(a2.Z, a4.Z))))
    end

    return v1, a2 or a4
end