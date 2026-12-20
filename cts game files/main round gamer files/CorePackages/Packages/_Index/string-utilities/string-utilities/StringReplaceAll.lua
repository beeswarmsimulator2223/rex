-- Script path: game:GetService("CorePackages").Packages._Index["string-utilities"]["string-utilities"].StringReplaceAll
-- Decompile time: 0.50 ms

return function(a1, a2) -- Line: 9
    if type(a1) ~= "string" then
        return ""
    end

    if type(a2) ~= "table" then
        return a1
    end

    local v1 = a1

    for k, v in pairs(a2) do
        if type(k) == "string" and type(v) == "string" then
            v1 = string.gsub(v1, k, v)
        end
    end

    return v1
end