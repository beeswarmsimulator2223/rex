-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.populate.populateListFromIds
-- Decompile time: 0.57 ms

local populateListFromIds

function populateListFromIds(a1, a2) -- Line: 5; upvalues: populateListFromIds (val)
    local v1 = {}

    for i, v in ipairs(a1) do
        if type(v) ~= "table" then
            table.insert(v1, a2[v])
        else
            table.insert(v1, (populateListFromIds(v, a2)))
        end
    end

    return v1
end

return populateListFromIds