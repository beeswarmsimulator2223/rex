-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SduiCompat.SduiCompat.mapServerBindingProps
-- Decompile time: 2.19 ms

local u0 = {}

local function isPascalCase(a1) -- Line: 7; upvalues: u0 (val); types: a1: string
    local v1

    if u0[a1] then
        return true
    end

    if typeof(a1) ~= "string" then
        return false
    end

    local v2 = a1:sub(1, 1)

    if v2 == v2:upper() then
        u0[a1] = true
    end

    return v1
end

return function(a1, a2) -- Line: 34; upvalues: u0 (val); types: a1: table, a2: table
    local v1, v2, v3, v4
    local v5 = nil
    local v6 = nil
    local v7 = nil
    local v8 = nil

    for i, j in a1, v7, v8 do
        v4 = a2[i]

        if v4 == nil then
            if u0[i] then
                v1 = true
            elseif typeof(i) == "string" then
                v2 = i:sub(1, 1)

                if v2 == v2:upper() then
                    u0[i] = true
                end

                v1 = v3
            else
                v1 = false
            end

            if v1 then
                v6 = v6 or {}
                table.insert(v6, i)
            end
        else
            v5 = v5 or {}
            v5[v4] = j
        end
    end

    return v5, v6
end