-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateTags
-- Decompile time: 0.93 ms

local CollectionService = game:GetService("CollectionService")
local Parent = script.Parent.Parent
local Analytics = require(Parent.Analytics)

require(Parent.util.Types)

return function(a1, a2) -- Line: 8; upvalues: CollectionService (val), Analytics (val); types: a1: userdata
    local Descendants = a1:GetDescendants()
    table.insert(Descendants, a1)

    local v1 = {}

    for i, v in ipairs(Descendants) do
        if #CollectionService:GetTags(v) > 0 then
            table.insert(v1, v)
        end
    end

    if not (#v1 > 0) then
        return true
    end

    Analytics.reportFailure(Analytics.ErrorType.validateTags, nil, a2)

    return false, {}
end