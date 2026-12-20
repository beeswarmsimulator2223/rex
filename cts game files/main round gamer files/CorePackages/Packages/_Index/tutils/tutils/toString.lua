-- Script path: game:GetService("CorePackages").Packages._Index.tutils.tutils.toString
-- Decompile time: 0.87 ms

local recursiveToString
local checkListConsistency = require(script.Parent.checkListConsistency)

function recursiveToString(a1, a2) -- Line: 6; upvalues: checkListConsistency (val), recursiveToString (val)
    local v1 = a2 or ""

    if type(a1) ~= "table" then
        return (tostring(a1))
    end

    local v2 = ""

    if not checkListConsistency(a1) then
        v2 = v2 .. "-- WARNING: this table fails the list consistency test\n"
    end

    v2 = v2 .. "{\n"

    for k, v in pairs(a1) do
        if type(k) == "string" then
            v2 = v2
                .. "  "
                    .. v1 .. (tostring(k)) .. " = " .. (recursiveToString(v, "  " .. v1)) .. ";\n"
        end

        if type(k) == "number" then
            v2 = v2 .. "  " .. v1 .. (recursiveToString(v, "  " .. v1)) .. ",\n"
        end
    end

    return v2 .. v1 .. "}"
end

return recursiveToString