-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.get
-- Decompile time: 0.65 ms

return function(a1, a2) -- Line: 2
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = type(a2)
    v2 = false

    if v3 == "number" then
        v2 = a2 % 1 == 0
    end

    assert(v2, "expected second argument to be an integer, got " .. v3)

    return a1[a2]
end