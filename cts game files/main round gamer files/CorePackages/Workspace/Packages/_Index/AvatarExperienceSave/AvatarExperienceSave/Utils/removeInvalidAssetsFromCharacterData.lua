-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSave.AvatarExperienceSave.Utils.removeInvalidAssetsFromCharacterData
-- Decompile time: 0.78 ms

local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")
local Parent = AvatarExperienceSave.Parent
local tutils = require(Parent.tutils)

require(AvatarExperienceSave.Context.AvatarSaveContext)

return function(a1, a2) -- Line: 8; upvalues: tutils (val); types: a2: table
    local v1
    local v2 = false

    for i, j in a2 do
        if a1.equipped.EquippedAssets[j] and a1.equipped.EquippedAssets[j][i] then
            v2 = true
            v1 = a1.equipped.EquippedAssets[j]
            v1[i] = nil

            if tutils.fieldCount(a1.equipped.EquippedAssets[j]) == 0 then
                a1.equipped.EquippedAssets[j] = nil
            end
        end
    end

    return a1, v2
end