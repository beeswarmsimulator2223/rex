-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Dictionary.some
-- Decompile time: 0.47 ms

return function(a1, a2) -- Line: 2
    local v1 = type(a2)
    local v2 = "expected a function for second argument, got " .. v1

    assert(v1 == "function", v2)

    for k, v in pairs(a1) do
        if a2(v, k) then
            return true
        end
    end

    return false
end