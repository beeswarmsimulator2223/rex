-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Dictionary.includes
-- Decompile time: 0.61 ms

return function(a1, a2) -- Line: 2
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    for k, v in pairs(a1) do
        if v == a2 then
            return true
        end
    end

    return false
end