-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Utils.TryOns.getTryOnItemsContainsOnlyMakeupTypes
-- Decompile time: 1.08 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCatalog")).Parent
local Constants = require(Parent.AvatarExperienceCommon).Constants

function getTryOnItemsContainsOnlyMakeupTypes(a1) -- Line: 8; upvalues: Constants (val); types: a1: table
    if #a1 == 0 then
        return false
    end

    for i, j in a1 do
        if not Constants.MAKEUP_LOOK_ASSET_TYPES[j.itemSubType] then
            return false
        end
    end

    return true
end

return getTryOnItemsContainsOnlyMakeupTypes