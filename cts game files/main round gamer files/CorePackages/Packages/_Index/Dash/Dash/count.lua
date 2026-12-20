-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.count
-- Decompile time: 0.98 ms

local function u0() -- Line: 3
    return true
end

return function(a1, a2) -- Line: 39; upvalues: u0 (val); types: a1: table, a2: function?
    local v1 = 0
    local v2 = a2 or u0

    for i, j in a1 do
        if v2(j, i) then
            v1 = v1 + 1
        end
    end

    return v1
end