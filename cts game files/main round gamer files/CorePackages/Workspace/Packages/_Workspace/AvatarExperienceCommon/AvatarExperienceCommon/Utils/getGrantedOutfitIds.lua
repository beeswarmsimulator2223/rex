-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.getGrantedOutfitIds
-- Decompile time: 3.72 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local OutfitTypes = require(AvatarExperienceCommon.Enums.OutfitTypes)

require(AvatarExperienceCommon.Types.CategoryTypes.CategoryTypes)

local NON_EDITABLE_MAKEUP_GRANT_KEY = (require(AvatarExperienceCommon.Constants)).NON_EDITABLE_MAKEUP_GRANT_KEY

return function(a1, a2, a3)
    -- Line: 33
    -- upvalues: OutfitTypes (val), NON_EDITABLE_MAKEUP_GRANT_KEY (val)
    -- types: a1: table?, a3: boolean?
    local v1, v2

    if not a1 then
        return {}
    end

    local v3 = if a2 ~= OutfitTypes.Avatar then
        if a2 ~= OutfitTypes.Makeup then
            {a2}
        else
            if a3 == nil then
                {OutfitTypes.Makeup, NON_EDITABLE_MAKEUP_GRANT_KEY}
            else
                if not a3 then {NON_EDITABLE_MAKEUP_GRANT_KEY} else {OutfitTypes.Makeup}
    else
        if a3 == nil then
            {OutfitTypes.EditableAvatar, OutfitTypes.Avatar}
        else
            if not a3 then {OutfitTypes.Avatar} else {OutfitTypes.EditableAvatar}
    local v4 = {}
    local v5 = {}
    local v6 = nil
    local v7 = nil

    for i, j in v3, v6, v7 do
        v1 = a1.grantedOutfitsByType[j]

        if v1 then
            for k, n in v1 do
                v2 = tostring(n)

                if not v5[v2] then
                    v5[v2] = true
                    table.insert(v4, v2)
                end
            end
        end
    end

    return v4
end