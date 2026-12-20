-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.Humanoid.getAssetIdToAssetTypeIdFromHumanoidDescription
-- Decompile time: 2.37 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Constants = require(AvatarExperienceCommon.Constants)

return function(a1) -- Line: 5; upvalues: Constants (val); types: a1: userdata
    local AccessoryType, v1, v2, v3
    local v4 = {}
    local v5 = nil
    local v6 = nil
    local v7 = a1

    for i, j in Constants.ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP, v5, v6 do
        if Constants.ASSET_TYPE_TO_ACCESSORY_TYPE[tostring(i)] == nil then
            v1 = v7[j]

            if typeof(v1) ~= "number" then
                if typeof(v1) == "string" and v1 ~= "" then
                    for k in v1:gmatch("([%d]+),?") do
                        v4[k] = (tostring(i))
                    end
                end
            elseif v1 > 0 then
                v2 = tostring(v1)
                v4[v2] = (tostring(i))
            elseif typeof(v1) == "string" and v1 ~= "" then
                for n in v1:gmatch("([%d]+),?") do
                    v4[n] = (tostring(i))
                end
            end
        end
    end

    for m, i5 in (v7:GetAccessories(true)) do
        AccessoryType = i5.AccessoryType
        v3 = tostring(i5.AssetId)
        v4[v3] = Constants.ACCESSORY_TYPE_TO_ASSET_TYPE[AccessoryType]
    end

    return v4
end