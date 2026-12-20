-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.SetSpawnEffectPreview
-- Decompile time: 0.71 ms

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local ArgCheck = require(Parent.ArgCheck)

return (require(Parent.Rodux)).makeActionCreator(
    script.Name,
    function(a1) -- Line: 12; upvalues: ArgCheck (val); types: a1: string?
        if a1 ~= nil then
            ArgCheck.isType(a1, "string", "SetSpawnEffectPreview: assetId")
        end

        return {assetId = a1}
    end
)