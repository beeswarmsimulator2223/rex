-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.SetCameraButtonStatus
-- Decompile time: 0.58 ms

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local ArgCheck = require(Parent.ArgCheck)

return (require(Parent.Rodux)).makeActionCreator(
    script.Name,
    function(a1) -- Line: 11; upvalues: ArgCheck (val)
        ArgCheck.isType(a1, "boolean", "Actions.SetCameraButton.status")
        return {status = a1}
    end
)