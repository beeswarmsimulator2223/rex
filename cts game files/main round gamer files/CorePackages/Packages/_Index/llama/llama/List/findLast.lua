-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.findLast
-- Decompile time: 1.00 ms

return function(a1, a2, a3) -- Line: 2
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    for i = a3 or #a1, 1, -1 do
        if a1[i] == a2 then
            return i
        end
    end

    return nil
end