-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Utils.buildBodySlotViewportProps
-- Decompile time: 1.01 ms

local BodyAssetTypes = require(script.Parent.Parent.Constants).BodyAssetTypes
return function(a1, a2) -- Line: 18; upvalues: BodyAssetTypes (val); types: a1: userdata, a2: table
    local v1, v2, v3
    local v4 = {}
    local v5 = a1:ToHex()
    local v6 = nil
    local v7 = nil

    for i, j in BodyAssetTypes, v6, v7 do
        v3 = tostring(j.Value)
        v1 = a2[v3]

        if v1 then
            for k, n in v1 do
                v2 = {quantityOwned = 1, id = k, assetType = tonumber(v3)}
                v4[k] = v2
            end
        end
    end

    return {
        lookDetails = {
            lookAssetInfos = v4,
            lookBundleInfos = {},
            avatarProperties = {
                playerAvatarType = "R15",
                bodyColor3s = {
                    headColor3 = v5,
                    leftArmColor3 = v5,
                    leftLegColor3 = v5,
                    rightArmColor3 = v5,
                    rightLegColor3 = v5,
                    torsoColor3 = v5,
                },
            },
        },
    }
end