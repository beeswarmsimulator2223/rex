-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.luaUtils.deepContains
-- Decompile time: 1.60 ms

local deepContains
local Number = require(script.Parent.Parent.Parent.LuauPolyfill).Number
local null = require(script.Parent.null)

function deepContains(a1, a2) -- Line: 4; upvalues: Number (val), null (val), deepContains (val)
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

        for k, v in pairs(a2) do
            v1, v2 = deepContains(a1[k], v)

            if not v1 then
                return false,
                    ((v2:gsub("{1}", (("{1}[%s]"):format((tostring(k)))))):gsub("{2}", (("{2}[%s]"):format((tostring(k))))))
            end
        end

        return true
    end

    return false, string.format("{1} (%s) ~= {2} (%s)", tostring(a1), (tostring(a2)))
end

return deepContains