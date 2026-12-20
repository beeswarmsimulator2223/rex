-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.luaUtils.deepEqual
-- Decompile time: 2.60 ms

local deepEqual
local Number = require(script.Parent.Parent.Parent.LuauPolyfill).Number
local null = require(script.Parent.null)

function deepEqual(a1, a2) -- Line: 13; upvalues: Number (val), null (val), deepEqual (val)
    if (typeof(a1)) ~= typeof(a2) then
        return false, (("{1}: value of type '%s'\n{2}: value of type '%s'"):format(typeof(a1), (typeof(a2))))
    end

    if Number.isNaN(a1) and Number.isNaN(a2) then
        return true
    end

    if a1 == a2 then
        return true
    end

    if a1 ~= null and a2 ~= null and typeof(a1) == "table" then
        local v1, v2
        local v3 = {}

        for k, v in pairs(a1) do
            v3[k] = true
            v1, v2 = deepEqual(v, a2[k])

            if not v1 then
                return false,
                    ((v2:gsub("{1}", (("{1}[%s]"):format((tostring(k)))))):gsub("{2}", (("{2}[%s]"):format((tostring(k))))))
            end
        end

        for k2, i in pairs(a2) do
            if not v3[k2] then
                v1, v2 = deepEqual(a1[k2], i)

                if not v1 then
                    return false,
                        ((v2:gsub("{1}", (("{1}[%s]"):format((tostring(k2)))))):gsub("{2}", (("{2}[%s]"):format((tostring(k2))))))
                end
            end
        end

        return true
    end

    return false, string.format("{1} (%s) ~= {2} (%s)", tostring(a1), (tostring(a2)))
end

return deepEqual