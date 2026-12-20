-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.TryOns.removeMakeupAssetsFromTryOnsIfOverLimit
-- Decompile time: 1.45 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
require(AvatarExperienceCommon.Parent.AvatarExperienceModel)

local Constants = require(AvatarExperienceCommon.Constants)

function removeMakeupAssetsFromTryOnsIfOverLimit(a1) -- Line: 6; upvalues: Constants (val); types: a1: table
    local v1 = 0
    local v2 = (1 / 0)

    for i, j in a1 do
        if Constants.ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE[j.itemSubType] then
            v1 = v1 + 1
            v2 = math.min(j.itemRecency, v2)
        end
    end

    if Constants.MAX_MAKEUP_LAYERS < v1 then
        for k, n in a1 do
            if n.itemRecency == v2 then
                a1[k] = nil
            end
        end
    end

    return a1
end

return removeMakeupAssetsFromTryOnsIfOverLimit