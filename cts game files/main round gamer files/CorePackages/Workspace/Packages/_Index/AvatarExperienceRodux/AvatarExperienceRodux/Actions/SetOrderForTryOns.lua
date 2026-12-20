-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.SetOrderForTryOns
-- Decompile time: 0.34 ms

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local Rodux = require(Parent.Rodux)

require(Parent.AvatarExperienceCommon)

return Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 20
        return {itemIdToOrderMap = a1}
    end
)