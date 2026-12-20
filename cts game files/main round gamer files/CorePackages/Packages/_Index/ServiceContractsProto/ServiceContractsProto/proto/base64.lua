-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.proto.base64
-- Decompile time: 6.70 ms

local v1, v2
local u0 = {}
local u1 = {}

for i = 1, 64 do
    v1 = i - 1
    v2 = string.byte("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", i)
    u0[v1] = v2
    u1[v2] = v1
end

u1[61] = 0

local function buildStringFromCodes(a1) -- Line: 46; types: a1: table
    local v1
    local v2 = {}
    local v3 = #a1

    for i = 1, v3, 4096 do
        v1 = math.min(i + 4096 - 1, #a1)
        table.insert(v2, (string.char((unpack(a1, i, v1)))))
    end

    return table.concat(v2, "")
end

return {
    encode = function(a1) -- Line: 56; upvalues: u0 (val), buildStringFromCodes (val); types: a1: string
        local v1, v2, v3, v4
        local v5 = #a1
        local v6 = math.ceil(v5 / 3) * 4
        local v7 = v5 % 3

        if v7 == 0 then
            a1 = a1 .. "\000"
        end

        local v8 = table.create(v6, 0)
        local v9 = v6 / 4
        local v10 = v9 - (if v7 ~= 0 then 2 else 1)

        for i = 0, v10 do
            v9 = i * 3 + 1
            v4 = i * 4 + 1
            v1 = bit32.rshift(string.unpack(">J", a1, v9), 8)
            v8[v4] = u0[bit32.rshift(v1, 18)]
            v2 = v4 + 1
            v8[v2] = u0[bit32.band(bit32.rshift(v1, 12), 63)]
            v2 = v4 + 2
            v8[v2] = u0[bit32.band(bit32.rshift(v1, 6), 63)]
            v8[v4 + 3] = u0[bit32.band(v1, 63)]
        end

        if v7 == 1 then
            v10 = string.byte(a1, v5)
            v8[v6 - 3] = u0[bit32.rshift(v10, 2)]
            v3 = v6 - 2
            v8[v3] = u0[bit32.band(bit32.lshift(v10, 4), 63)]
            v8[v6 - 1] = 61
            v8[v6] = 61
        elseif v7 == 2 then
            v10 = string.unpack(">H", a1, v5 - 1)
            v8[v6 - 3] = u0[bit32.rshift(v10, 10)]
            v3 = v6 - 2
            v8[v3] = u0[bit32.band(bit32.rshift(v10, 4), 63)]
            v3 = v6 - 1
            v8[v3] = u0[bit32.band(bit32.lshift(v10, 2), 63)]
            v8[v6] = 61
        end

        return buildStringFromCodes(v8)
    end,
    decode = function(a1) -- Line: 102; upvalues: u1 (val), buildStringFromCodes (val); types: a1: string
        local v1, v2, v3, v4, v5, v6, v7, v8
        local v9 = #a1
        local v10 = math.ceil(v9 / 4) * 3
        local v11 = 0

        if string.byte(a1, v9 - 1) == 61 then
            v11 = 2
        elseif string.byte(a1, v9) == 61 then
            v11 = 1
        end

        local v12 = table.create(v10 - v11, 0)
        local v13 = v10 / 3 - 1

        for i = 0, v13 do
            v7 = i * 4 + 1
            v8 = i * 3 + 1
            v1, v2, v3, v4 = string.byte(a1, v7, v7 + 3)
            v5 = bit32.bor(bit32.lshift(u1[v1], 18), bit32.lshift(u1[v2], 12), bit32.lshift(u1[v3], 6), u1[v4])
            v12[v8] = (bit32.rshift(v5, 16))
            v6 = v8 + 1
            v12[v6] = (bit32.band(bit32.rshift(v5, 8), 255))
            v12[v8 + 2] = (bit32.band(v5, 255))
        end

        if v11 >= 1 then
            v12[v10] = nil

            if v11 >= 2 then
                v12[v10 - 1] = nil
            end
        end

        return buildStringFromCodes(v12)
    end,
}