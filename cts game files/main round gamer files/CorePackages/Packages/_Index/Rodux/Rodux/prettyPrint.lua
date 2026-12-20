-- Script path: game:GetService("CorePackages").Packages._Index.Rodux.Rodux.prettyPrint
-- Decompile time: 1.80 ms

local prettyPrint

function prettyPrint(a1, a2) -- Line: 3; upvalues: prettyPrint (val)
    local v1 = a2 or 0
    local v2 = {}

    if typeof(a1) == "table" then
        local v3
        table.insert(v2, "{\n")

        for k, v in pairs(a1) do
            table.insert(v2, (("    "):rep(v1 + 1)))
            table.insert(v2, (tostring(k)))
            table.insert(v2, " = ")

            v3 = v1 + 1
            table.insert(v2, (prettyPrint(v, v3)))
            table.insert(v2, "\n")
        end

        table.insert(v2, (("    "):rep(v1)))
        table.insert(v2, "}")
    elseif typeof(a1) ~= "string" then
        table.insert(v2, (tostring(a1)))
        table.insert(v2, " (")
        table.insert(v2, (typeof(a1)))
        table.insert(v2, ")")
    else
        table.insert(v2, (string.format("%q", a1)))
        table.insert(v2, " (string)")
    end

    return table.concat(v2, "")
end

return prettyPrint