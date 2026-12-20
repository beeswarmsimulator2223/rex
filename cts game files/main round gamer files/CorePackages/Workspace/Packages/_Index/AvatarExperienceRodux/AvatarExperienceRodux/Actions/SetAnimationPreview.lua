-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.SetAnimationPreview
-- Decompile time: 0.88 ms

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local ArgCheck = require(Parent.ArgCheck)

return (require(Parent.Rodux)).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 12; upvalues: ArgCheck (val); types: a1: string, a2: string
        ArgCheck.isType(a1, "string", "SetAnimationPreview: assetId")
        ArgCheck.isType(a2, "string", "SetAnimationPreview: assetTypeIdString")

        return {assetId = a1, assetTypeIdString = a2}
    end
)