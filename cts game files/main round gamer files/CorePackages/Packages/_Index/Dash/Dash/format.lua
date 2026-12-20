-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.format
-- Decompile time: 3.48 ms

local Parent = script.Parent
local formatValue = require(Parent.formatValue)
local splitOn = require(Parent.splitOn)
local startsWith = require(Parent.startsWith)
local concat = table.concat
local insert = table.insert

return function(a1, ...)
    -- Line: 43
    -- upvalues: splitOn (val), insert (val), startsWith (val), formatValue (val), concat (val)
    -- types: a1: string
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = {...}
    local v11 = 1
    local v12, v13 = splitOn(a1, "{[^{}]*}")
    local v14 = {}
    local v15 = nil
    local v16 = nil

    for i, j in v12, v15, v16 do
        insert(v14, ((j:gsub("{{", "{")):gsub("}}", "}")))

        v1 = v13[i] and v13[i]:sub(2, -2)

        if v1 then
            v2 = j:gmatch("{+$")()

            if v2 and #v2 % 2 == 1 then
                insert(v14, v1)
            else
                v3 = splitOn(v1, ":")
                v4 = startsWith(v3[1], "#")
                v5 = v4 and v3[1]:sub(2) or v3[1]
                v6 = tonumber(v5)
                v7 = v3[2]
                v8 = "nil"

                if not v6 then
                    v9 = v5:len()

                    if not (v9 > 0) then
                        v8 = v10[v11]
                        v11 = v11 + 1
                    else
                        v9 = v10[1] and v10[1][v5]

                        if v9 ~= nil then
                            v8 = v9
                        end
                    end
                else
                    v8 = v10[v6]
                end

                if v4 then
                    v8 = #v8
                end

                insert(v14, formatValue(v8, v7 or ""))
            end
        end
    end

    return concat(v14, "")
end