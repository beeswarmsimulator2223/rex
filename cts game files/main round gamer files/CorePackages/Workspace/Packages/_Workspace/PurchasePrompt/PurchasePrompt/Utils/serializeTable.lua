-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.serializeTable
-- Decompile time: 2.56 ms

local serializeTable

function serializeTable(a1, a2, a3, a4) -- Line: 3; upvalues: serializeTable (val)
    local v1 = a3 or false
    local v2 = a4 or 0
    local v3 = string.rep(" ", v2)

    if a2 then
        v3 = v3 .. a2 .. " = "
    end

    if type(a1) == "table" then
        local v4
        v3 = v3 .. "{" .. (if v1 then "" else "\n")

        for k, v in pairs(a1) do
            v4 = if v1 then "" else "\n"
            v3 = v3 .. (serializeTable(v, k, v1, v2 + 1)) .. "," .. v4
        end

        return v3 .. (string.rep(" ", v2)) .. "}"
    end

    if type(a1) == "number" then
        return v3 .. tostring(a1)
    end

    if type(a1) == "string" then
        return v3 .. string.format("%q", a1)
    end

    if type(a1) == "boolean" then
        return v3 .. (if not a1 then "false" else "true")
    end

    return v3 .. "\"[inserializeable datatype:" .. (type(a1)) .. "]\""
end

return serializeTable