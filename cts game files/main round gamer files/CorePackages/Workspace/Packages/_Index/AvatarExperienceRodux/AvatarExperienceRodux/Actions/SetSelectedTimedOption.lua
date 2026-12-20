-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.SetSelectedTimedOption
-- Decompile time: 0.34 ms

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local Rodux = require(Parent.Rodux)

require(Parent.AvatarExperienceModel)

return Rodux.makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 13; types: a1: string, a2: number?
        return {itemId = a1, selectedTimedOptionIndex = a2, itemType = a3}
    end
)