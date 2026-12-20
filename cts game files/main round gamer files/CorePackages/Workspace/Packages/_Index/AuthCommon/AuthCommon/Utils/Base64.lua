-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.Base64
-- Decompile time: 9.01 ms

local u0 = {}

function u0.MakeEncoder(a1, a2, a3) -- Line: 8; types: a1: string?, a2: string?, a3: string?
    local v1 = {}

    for k, v in pairs({
        [0] = "A",
        "B",
        "C",
        "D",
        "E",
        "F",
        "G",
        "H",
        "I",
        "J",
        "K",
        "L",
        "M",
        "N",
        "O",
        "P",
        "Q",
        "R",
        "S",
        "T",
        "U",
        "V",
        "W",
        "X",
        "Y",
        "Z",
        "a",
        "b",
        "c",
        "d",
        "e",
        "f",
        "g",
        "h",
        "i",
        "j",
        "k",
        "l",
        "m",
        "n",
        "o",
        "p",
        "q",
        "r",
        "s",
        "t",
        "u",
        "v",
        "w",
        "x",
        "y",
        "z",
        "0",
        "1",
        "2",
        "3",
        "4",
        "5",
        "6",
        "7",
        "8",
        "9",
        a1 or "+",
        a2 or "/",
        a3 or "=",
    }) do
        v1[k] = (v:byte())
    end

    return v1
end

function u0.MakeDecoder(a1, a2, a3) -- Line: 82; upvalues: u0 (val); types: a1: string?, a2: string?, a3: string?
    local v1 = {}

    for k, v in pairs(u0.MakeEncoder(a1, a2, a3)) do
        v1[v] = k
    end

    return v1
end

local u4 = u0.MakeEncoder()
local u6 = u0.MakeDecoder()
local char = string.char
local concat = table.concat
local extract = bit32.extract

function u0.Encode(a1, a2, a3)
    -- Line: 97
    -- upvalues: u4 (val), extract (val), char (val), concat (val)
    -- types: a1: string, a2: table?, a3: boolean?
    local v1, v2, v3, v4, v5, v6
    local v7 = a2 or u4
    local v8 = {}
    local v9 = 1
    local v10 = #a1
    local v11 = v10 % 3
    local v12 = {}
    local v13 = v10 - v11
    local v14, v15 = a1, a3

    for i = 1, v13, 3 do
        v5 = i + 2
        v2, v3, v4 = v14:byte(i, v5)
        v5 = v2 * 65536 + v3 * 256 + v4

        if not v15 then
            v6 = char(v7[extract(v5, 18, 6)], v7[extract(v5, 12, 6)], v7[extract(v5, 6, 6)], v7[extract(v5, 0, 6)])
        else
            v6 = v12[v5]

            if not v6 then
                v12[v5] = (char(v7[extract(v5, 18, 6)], v7[extract(v5, 12, 6)], v7[extract(v5, 6, 6)], v7[extract(v5, 0, 6)]))
            end
        end

        v8[v9] = v6
        v9 = v9 + 1
    end

    if v11 == 2 then
        v13, v1 = v14:byte(v10 - 1, v10)
        local v16 = v13 * 65536 + v1 * 256
        v8[v9] = (char(v7[extract(v16, 18, 6)], v7[extract(v16, 12, 6)], v7[extract(v16, 6, 6)], v7[64]))
    elseif v11 == 1 then
        v1 = v14:byte(v10) * 65536
        v8[v9] = (char(v7[extract(v1, 18, 6)], v7[extract(v1, 12, 6)], v7[64], v7[64]))
    end

    return concat(v8)
end

function u0.EncodeUrl(a1, a2) -- Line: 152; upvalues: u0 (val); types: a1: string, a2: boolean?
    return u0.ToUrlSafeBase64((u0.Encode(a1, nil, a2)))
end

function u0.Decode(a1, a2, a3)
    -- Line: 158
    -- upvalues: u6 (val), char (val), extract (val), concat (val)
    -- types: a1: string, a2: table?, a3: boolean?
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local v11 = a2 or u6
    local v12 = nil
    local v13 = nil

    for k, v in pairs(v11) do
        if v == 62 then
            v12 = k
        elseif v == 63 then
            v13 = k
        end
    end

    local v14 = a1:gsub(("[^%%w%%%s%%%s%%=]"):format(char(v12), (char(v13))), "")
    local v15 = {}
    local v16 = {}
    local v17 = 1
    local v18 = #v14

    for i = 1, if not (0 < (if v14:sub(-2) ~= "==" then if v14:sub(-1) ~= "=" then 0 else 1 else 2)) then
        v18
    else
        v18 - 4, 4 do
        v7 = i + 3
        v4, v5, v6, v7 = v14:byte(i, v7)

        if not a3 then
            v9 = v11[v4] * 262144 + v11[v5] * 4096 + v11[v6] * 64 + v11[v7]
            v8 = char(extract(v9, 16, 8), extract(v9, 8, 8), (extract(v9, 0, 8)))
        else
            v9 = v4 * 16777216 + v5 * 65536 + v6 * 256 + v7
            v8 = v15[v9]

            if not v8 then
                v10 = v11[v4] * 262144 + v11[v5] * 4096 + v11[v6] * 64 + v11[v7]
                v15[v9] = (char(extract(v10, 16, 8), extract(v10, 8, 8), (extract(v10, 0, 8))))
            end
        end

        v16[v17] = v8
        v17 = v17 + 1
    end

    if v1 == 1 then
        local v19
        v2, v3, v19 = v14:byte(v18 - 3, v18 - 1)
        v4 = v11[v2] * 262144 + v11[v3] * 4096 + v11[v19] * 64
        v16[v17] = (char(extract(v4, 16, 8), (extract(v4, 8, 8))))
    elseif v1 == 2 then
        v2, v3 = v14:byte(v18 - 3, v18 - 2)
        v16[v17] = (char((extract(v11[v2] * 262144 + v11[v3] * 4096, 16, 8))))
    end

    return concat(v16)
end

function u0.DecodeUrl(a1, a2) -- Line: 213; upvalues: u0 (val); types: a1: string, a2: boolean?
    return u0.Decode(u0.FromUrlSafeBase64(a1), nil, a2)
end

function u0.ToUrlSafeBase64(a1) -- Line: 218; types: a1: string
    return (string.gsub(string.gsub(string.gsub(a1, "+", "-"), "/", "_"), "=", ""))
end

function u0.FromUrlSafeBase64(a1) -- Line: 225; types: a1: string
    local v1 = a1:gsub("[^%w%-_]", "")
    v1 = v1 .. string.rep("=", (4 - #v1 % 4) % 4)
    v1 = string.gsub(v1, "_", "/")

    return (string.gsub(v1, "-", "+"))
end

return u0