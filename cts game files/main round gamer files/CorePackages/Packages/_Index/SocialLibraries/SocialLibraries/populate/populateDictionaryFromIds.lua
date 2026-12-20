-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.populate.populateDictionaryFromIds
-- Decompile time: 1.19 ms

local populateDictionaryFromIds

function populateDictionaryFromIds(a1, a2) -- Line: 5; upvalues: populateDictionaryFromIds (val)
    local v1 = {}

    for k, v in pairs(a1) do
        if type(v) ~= "table" then
            v1[k] = a2[v]
        else
            v1[k] = (populateDictionaryFromIds(v, a2))
        end
    end

    return v1
end

return populateDictionaryFromIds