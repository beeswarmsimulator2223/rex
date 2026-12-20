-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.Humanoid.setMakeupDescriptions
-- Decompile time: 2.17 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE = require(AvatarExperienceCommon.Constants).ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE
local destroyMakeupDescriptions = require(AvatarExperienceCommon.Utils.Humanoid.destroyMakeupDescriptions)

return function(a1, a2)
    -- Line: 17
    -- upvalues: destroyMakeupDescriptions (val), ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE (val)
    -- types: a1: userdata, a2: table
    local MakeupDescription
    destroyMakeupDescriptions(a1)

    local v1 = nil
    local v2 = nil

    for i, j in a2, v1, v2 do
        if ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE[i] then
            for k, n in j do
                MakeupDescription = Instance.new("MakeupDescription")
                MakeupDescription.MakeupType = ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE[i]
                MakeupDescription.AssetId = tonumber(k) or 0
                MakeupDescription.Parent = a1

                if n.order then
                    MakeupDescription.Order = n.order
                end
            end
        end
    end
end