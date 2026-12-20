-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.Base64
-- Decompile time: 8.31 ms

local v1 = {
    MakeEncoder = function(a1, a2, a3) -- Line: 8; types: a1: string?, a2: string?, a3: string?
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
    end,
}
local u3 = v1.MakeEncoder()
local char = string.char
local concat = table.concat
local extract = bit32.extract

function v1.Encode(a1, a2, a3)
    -- Line: 88
    -- upvalues: u3 (val), extract (val), char (val), concat (val)
    -- types: a1: string, a2: table?, a3: boolean?
    local v1, v2, v3, v4, v5, v6
    local v7 = a2 or u3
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

return v1