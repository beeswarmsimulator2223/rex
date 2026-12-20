-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.getEquippedLayeredMakeupAssets
-- Decompile time: 1.02 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Constants = require(AvatarExperienceCommon.Constants)

return function(a1) -- Line: 5; upvalues: Constants (val); types: a1: table?
    if a1 == nil then
        return {}
    end

    local v1 = {}
    local v2 = nil
    local v3 = nil
    local v4 = a1

    for i, j in Constants.ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE, v2, v3 do
        if v4[i] then
            for k, n in v4[i] do
                table.insert(v1, n)
            end
        end
    end

    return v1
end