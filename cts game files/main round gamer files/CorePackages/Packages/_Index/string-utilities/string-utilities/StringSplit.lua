-- Script path: game:GetService("CorePackages").Packages._Index["string-utilities"]["string-utilities"].StringSplit
-- Decompile time: 1.70 ms

local StringSplit

function StringSplit(a1, a2, a3) -- Line: 7; upvalues: StringSplit (val)
    local v1, v2

    if #a1 == 0 then
        if string.find(a1, a2) then
            return {}
        end

        return {""}
    end

    if not a3 then
        a3 = -1
    end

    if a3 == 1 then
        return {a1}
    end

    local v3 = if a2 then a2 else "%s+"
    local v4, v5 = string.find(a1, v3)

    if not v4 then
        return {a1}
    end

    if v5 < 1 then
        v1, v2 = string.find(string.sub(a1, 2), v3)
        v4 = v1 + 1
        v5 = v2 + 1
    end

    v1 = string.sub(a1, 1, v4 - 1)
    v2 = string.sub(a1, v5 + 1)

    if #v2 == 0 and v4 <= v5 then
        return {v1, v2}
    end

    local v6 = StringSplit(v2, v3, a3 - 1)
    table.insert(v6, 1, v1)

    return v6
end

return StringSplit