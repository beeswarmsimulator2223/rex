-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Dictionary.count
-- Decompile time: 0.74 ms

local function alwaysTrue() -- Line: 2
    return true
end

return function(a1, a2) -- Line: 6; upvalues: alwaysTrue (val)
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = 0
    local v4 = a2 or alwaysTrue

    for k, v in pairs(a1) do
        if v4(v, k) then
            v3 = v3 + 1
        end
    end

    return v3
end