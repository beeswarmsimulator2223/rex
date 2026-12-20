-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.LegallySensitiveContent.LegallySensitiveContent.Utils.CryptoUtils
-- Decompile time: 2.06 ms

local function imul32(a1, a2) -- Line: 29; types: a1: number, a2: number
    local v1 = bit32.rshift(a1, 16)
    local v2 = bit32.band(a1, 65535)
    local v3 = bit32.rshift(a2, 16)
    local v4 = bit32.band(a2, 65535)
    local v5 = v2 * v4
    local v6 = v1 * v4 + v2 * v3
    local v7 = v1 * v3
    v5 = v5 + bit32.lshift(bit32.band(v6, 65535), 16)
    v7 = v7 + bit32.rshift(v6, 16)

    return (bit32.band(v5, 4294967295))
end

return {
    textEncode = function(a1) -- Line: 10; types: a1: string
        local v1 = {}
        local v2 = #a1

        for i = 1, v2 do
            table.insert(v1, (string.byte(a1, i)))
        end

        return v1
    end,
    hashStringWithFnv1a32 = function(a1) -- Line: 50; types: a1: string
        local v1, v2, v3, v4, v5, v6
        local v7 = {}
        local v8 = #a1

        for i = 1, v8 do
            table.insert(v7, (string.byte(a1, i)))
        end

        v8 = 2166136261

        for i2, v in ipairs(v7) do
            v5 = bit32.bxor(v8, v)
            v6 = bit32.rshift(v5, 16)
            v1 = bit32.band(v5, 65535)
            v2 = v1 * 403
            v3 = v6 * 403 + v1 * 256
            v4 = v6 * 256
            v2 = v2 + bit32.lshift(bit32.band(v3, 65535), 16)
            v4 = v4 + bit32.rshift(v3, 16)
            v8 = bit32.band(v2, 4294967295)
        end

        return (string.format("%08x", v8))
    end,
}