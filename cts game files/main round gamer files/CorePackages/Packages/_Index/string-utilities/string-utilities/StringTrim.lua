-- Script path: game:GetService("CorePackages").Packages._Index["string-utilities"]["string-utilities"].StringTrim
-- Decompile time: 1.29 ms

return function(a1, a2, a3) -- Line: 3
    local v1

    if not a2 then
        a2 = "%s"
    end

    if #a2 == 0 then
        return a1
    end

    local v2 = if a3 then a3 else {left = true, right = true}
    local v3 = a1

    if v2.left then
        v1 = string.find(v3, "[^" .. a2 .. "]")

        if not v1 then
            return ""
        end

        v3 = string.sub(v3, v1)
    end

    if v2.right then
        v1 = string.find(v3, "[" .. a2 .. "]+$")

        if not v1 then
            return v3
        end

        v3 = string.sub(v3, 1, v1 - 1)
    end

    return v3
end