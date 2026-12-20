-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.SetCameraButtonErrorOccurred
-- Decompile time: 0.77 ms

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local ArgCheck = require(Parent.ArgCheck)

return (require(Parent.Rodux)).makeActionCreator(
    script.Name,
    function(a1) -- Line: 11; upvalues: ArgCheck (val)
        ArgCheck.isType(a1, "boolean", "Actions.SetCameraButton.errorOccurred")
        return {errorOccurred = a1}
    end
)