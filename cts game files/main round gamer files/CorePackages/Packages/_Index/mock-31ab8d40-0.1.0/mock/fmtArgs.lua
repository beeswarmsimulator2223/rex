-- Script path: game:GetService("CorePackages").Packages._Index["mock-31ab8d40-0.1.0"].mock.fmtArgs
-- Decompile time: 0.79 ms

return function(a1) -- Line: 1
    local v1 = {}
    local v2 = a1

    for i = 1, a1.n do
        if type(v2[i]) ~= "string" then
            table.insert(v1, (tostring(v2[i])))
        else
            table.insert(v1, "\"" .. v2[i] .. "\"")
        end
    end

    return "{" .. (table.concat(v1, ", ")) .. "}"
end