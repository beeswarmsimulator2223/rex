-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.all
-- Decompile time: 0.70 ms

local function u0(a1) -- Line: 3
    return a1
end

return function(a1, a2) -- Line: 17; upvalues: u0 (val); types: a1: table, a2: function?
    local v1 = a2 or u0

    for i, j in a1 do
        if not v1(j, i) then
            return false
        end
    end

    return true
end