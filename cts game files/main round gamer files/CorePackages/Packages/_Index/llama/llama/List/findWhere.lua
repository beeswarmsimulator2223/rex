-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.findWhere
-- Decompile time: 0.62 ms

return function(a1, a2, a3) -- Line: 2
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = type(a2)
    local v4 = "expected a function for second argument, got " .. v3

    assert(v3 == "function", v4)

    local v5 = #a1

    for i = a3 or 1, v5 do
        if a2(a1[i], i) then
            return i
        end
    end

    return nil
end