-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.getResponseKeyFromInfo
-- Decompile time: 0.74 ms

local Parent_2 = script.Parent.Parent
local v1 = {}

require(Parent_2.GraphQL)

function v1.getResponseKeyFromInfo(a1) -- Line: 14
    if a1.fieldNodes[1] and a1.fieldNodes[1].alias ~= nil then
        return a1.fieldNodes[1].alias.value
    end

    return a1.fieldName
end

return v1