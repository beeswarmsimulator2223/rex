-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.Inputs.Moo
-- Decompile time: 2.14 ms

local v1 = {}

local function getKeyByte(a1, a2) -- Line: 3
    return a1:byte((a2 - 1) % #a1 + 1)
end

function v1.encryptString(a1, a2) -- Line: 7
    local v1, v2
    local v3 = {}
    local v4 = #a1

    for i = 1, v4 do
        v1 = a1:sub(i, i)
        v2 = a2:byte((i - 1) % #a2 + 1)

        table.insert(v3, (string.char(((v1:byte()) - 32 + v2) % 95 + 32)))
    end

    return table.concat(v3)
end

function v1.decryptString(a1, a2) -- Line: 18
    local v1, v2
    local v3 = {}
    local v4 = #a1

    for i = 1, v4 do
        v1 = a1:sub(i, i)
        v2 = a2:byte((i - 1) % #a2 + 1)

        table.insert(v3, (string.char(((v1:byte()) - 32 - v2) % 95 + 32)))
    end

    return table.concat(v3)
end

return v1