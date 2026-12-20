-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.port.Utf8
-- Decompile time: 3.93 ms

local byte = string.byte
local v1 = {INVALID = -1}

local function isContinuation(a1) -- Line: 15; types: a1: number?
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1 >= 128 then
            v1 = a1 <= 191
        end
    end

    return v1
end

local function decode(a1, a2) -- Line: 20; upvalues: byte (val); types: a1: string, a2: number
    local v1, v2, v3, v4, v5
    local v6 = byte(a1, a2 + 1)

    if v6 < 128 then
        return v6, 1
    end

    if v6 >= 194 and v6 <= 223 then
        v3 = v6 - 192
        v4 = 1

        for i = 1, v4 do
            v5 = byte(a1, a2 + 1 + i)
            v1 = false

            if v5 ~= nil then
                v1 = false

                if v5 >= 128 then
                    v1 = v5 <= 191
                end
            end

            if not v1 then
                return -1, 1
            end

            v3 = v3 * 64 + (v5 - 128)
        end

        if not (v3 < 128) and not (v3 > 1114111) then
            if v3 >= 55296 and v3 <= 57343 then
                return -1, 1
            end

            return v3, v2
        end

        return -1, 1
    end

    if v6 >= 224 and v6 <= 239 then
        v3 = v6 - 224
        v4 = 2

        for j = 1, v4 do
            v5 = byte(a1, a2 + 1 + j)
            v1 = false

            if v5 ~= nil then
                v1 = false

                if v5 >= 128 then
                    v1 = v5 <= 191
                end
            end

            if not v1 then
                return -1, 1
            end

            v3 = v3 * 64 + (v5 - 128)
        end

        if not (v3 < 2048) and not (v3 > 1114111) then
            if v3 >= 55296 and v3 <= 57343 then
                return -1, 1
            end

            return v3, v2
        end

        return -1, 1
    end

    if v6 >= 240 and v6 <= 244 then
        v3 = v6 - 240
        v4 = 3

        for k = 1, v4 do
            v5 = byte(a1, a2 + 1 + k)
            v1 = false

            if v5 ~= nil then
                v1 = false

                if v5 >= 128 then
                    v1 = v5 <= 191
                end
            end

            if not v1 then
                return -1, 1
            end

            v3 = v3 * 64 + (v5 - 128)
        end

        if not (v3 < 65536) and not (v3 > 1114111) then
            if v3 >= 55296 and v3 <= 57343 then
                return -1, 1
            end

            return v3, v2
        end

        return -1, 1
    end

    return -1, 1
end

function v1.codePointAt(a1, a2) -- Line: 52; upvalues: decode (val); types: a1: string, a2: number
    return (decode(a1, a2))
end

function v1.codePointBefore(a1, a2) -- Line: 58; upvalues: byte (val), decode (val); types: a1: string, a2: number
    local v1, v2
    local v3 = a2 - 1
    local v4, v5 = a2, a1

    while v3 > 0 do
        if not (v4 - 4 < v3) then
            break
        end

        v2 = byte(v5, v3 + 1)
        v1 = false

        if v2 ~= nil then
            v1 = false

            if v2 >= 128 then
                v1 = v2 <= 191
            end
        end

        if not v1 then
            break
        end

        v3 = v3 - 1
    end

    v1, v2 = decode(v5, v3)

    if v3 + v2 ~= v4 then
        return -1
    end

    return v1
end

return v1