-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.SetFullView
-- Decompile time: 0.57 ms

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local Rodux = require(Parent.Rodux)

require(Parent.AvatarExperienceCommon)

return Rodux.makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 14
        return {avatarScreen = a1, fullViewStatus = a2}
    end
)