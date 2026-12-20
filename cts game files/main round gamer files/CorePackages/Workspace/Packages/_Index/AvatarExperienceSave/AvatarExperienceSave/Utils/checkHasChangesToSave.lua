-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSave.AvatarExperienceSave.Utils.checkHasChangesToSave
-- Decompile time: 0.44 ms

local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")
require(AvatarExperienceSave.Context.AvatarSaveContext)

local getSaveDict = require(script.Parent.getSaveDict)

return function(a1, a2) -- Line: 6; upvalues: getSaveDict (val)
    for i, j in (getSaveDict(a1, a2)) do
        if j then
            return true
        end
    end

    return false
end