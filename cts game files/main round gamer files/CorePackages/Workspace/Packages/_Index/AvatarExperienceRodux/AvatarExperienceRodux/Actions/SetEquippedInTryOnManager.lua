-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.SetEquippedInTryOnManager
-- Decompile time: 0.36 ms

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local Rodux = require(Parent.Rodux)

require(Parent.AvatarExperienceModel)

return Rodux.makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 13; types: a1: string, a2: boolean
        return {itemId = a1, selectedInTryOnManager = a2, itemType = a3}
    end
)