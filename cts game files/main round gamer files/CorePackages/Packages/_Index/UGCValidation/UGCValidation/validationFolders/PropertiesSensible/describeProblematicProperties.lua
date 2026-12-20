-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.PropertiesSensible.describeProblematicProperties
-- Decompile time: 1.17 ms

return function(a1, a2) -- Line: 4; types: a1: table, a2: table?
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = a2

    for i, j in a1, v3, v4 do
        v1 = if not v5 then nil else v5[j]

        if v1 == 0 then
            table.insert(v2, (("%* (must be empty)"):format(j)))
        elseif v1 == nil then
            table.insert(v2, j)
        else
            table.insert(v2, (("%* (limit %* bytes)"):format(j, v1)))
        end
    end

    return table.concat(v2, ", ")
end