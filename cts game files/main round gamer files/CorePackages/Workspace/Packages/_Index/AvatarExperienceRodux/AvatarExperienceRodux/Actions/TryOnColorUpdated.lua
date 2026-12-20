-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.TryOnColorUpdated
-- Decompile time: 0.48 ms

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local Rodux = require(Parent.Rodux)

require(Parent.AvatarExperienceCommon)

return Rodux.makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 16
        return {colors = a1, bodyPartColorRangeIds = a2}
    end
)