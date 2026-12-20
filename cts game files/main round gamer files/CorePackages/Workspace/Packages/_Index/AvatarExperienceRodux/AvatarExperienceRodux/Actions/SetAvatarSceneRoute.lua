-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.SetAvatarSceneRoute
-- Decompile time: 0.61 ms

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local Rodux = require(Parent.Rodux)
local ArgCheck = require(Parent.ArgCheck)

require(Parent.AvatarExperienceNavigation)

return Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 9; upvalues: ArgCheck (val)
        ArgCheck.isType(a1, "table", "avatarRoute")
        return {avatarRoute = a1}
    end
)