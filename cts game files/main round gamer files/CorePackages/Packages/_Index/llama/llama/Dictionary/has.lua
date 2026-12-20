-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Dictionary.has
-- Decompile time: 0.63 ms

return function(a1, a2) -- Line: 2
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)
    assert(a2 ~= nil, "expected second argument to be anything but nil, got nil")

    return a1[a2] ~= nil
end