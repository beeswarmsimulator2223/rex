-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.count
-- Decompile time: 0.71 ms

local function alwaysTrue() -- Line: 2
    return true
end

return function(a1, a2) -- Line: 6; upvalues: alwaysTrue (val)
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = a2 or alwaysTrue
    local v4 = 0
    local v5 = #a1

    for i = 1, v5 do
        if v3(a1[i], i) then
            v4 = v4 + 1
        end
    end

    return v4
end