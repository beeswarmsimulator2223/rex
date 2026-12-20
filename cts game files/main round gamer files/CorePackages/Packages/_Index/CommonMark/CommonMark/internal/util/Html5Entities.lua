-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.util.Html5Entities
-- Decompile time: 2.37 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local HtmlEntities = require(CommonMark.internal.data.HtmlEntities)
local byte = string.byte
local find = string.find
local sub = string.sub

local function parseInt(a1, a2)
    -- Line: 29
    -- upvalues: byte (val), sub (val), find (val)
    -- types: a1: string, a2: number
    local v1, v2
    local v3 = byte(a1, 1)

    if find(if v3 == 45 then sub(a1, 2) else if v3 ~= 43 then a1 else sub(a1, 2), if a2 ~= 16 then "^[0-9]+$" else "^[0-9A-Fa-f]+$")
        == nil then
        return nil
    end

    local v4 = find(v2, "[^0]")
    v2 = if not v4 then "" else sub(v2, v4)

    if #v2 > 10 then
        return nil
    end

    local v5 = tonumber(v2, a2) or 0
    local v6 = if not v1 then v5 else -v5

    if not (v6 < -2147483648) and not (v6 > 2147483647) then
        return v6
    end

    return nil
end

return {
    entityToString = function(a1) -- Line: 54; upvalues: byte (val), sub (val), parseInt (val), HtmlEntities (val); types: a1: string
        if byte(a1, 1) == 38 and byte(a1, #a1) == 59 then
            local v1
            local v2 = sub(a1, 2, #a1 - 1)

            if byte(v2, 1) ~= 35 then
                v1 = HtmlEntities[v2]

                if v1 ~= nil then
                    return v1
                end

                return a1
            end

            v2 = sub(v2, 2)
            v1 = 10
            local v3 = byte(v2, 1)

            if v3 == 120 or v3 == 88 then
                v2 = sub(v2, 2)
                v1 = 16
            end

            local v4 = parseInt(v2, v1)

            if v4 == 0 then
                return "�"
            end

            if v4 ~= nil and not (v4 < 0) and not (v4 > 1114111) then
                if v4 >= 55296 and v4 <= 57343 then
                    return "�"
                end

                return utf8.char(v4)
            end

            return "�"
        end

        return a1
    end,
}