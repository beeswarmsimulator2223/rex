-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSave.AvatarExperienceSave.Utils.checkCharacterDataHasTryOnItems
-- Decompile time: 0.70 ms

local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")
local Parent = AvatarExperienceSave.Parent
local tutils = require(Parent.tutils)

require(AvatarExperienceSave.Context.AvatarSaveContext)

return function(a1) -- Line: 14; upvalues: tutils (val)
    return 0
        < (tutils.fieldCount(
            a1.tryOn.OutfitTryOn and a1.tryOn.OutfitTryOn.TryOnItems or {}
        ))
end