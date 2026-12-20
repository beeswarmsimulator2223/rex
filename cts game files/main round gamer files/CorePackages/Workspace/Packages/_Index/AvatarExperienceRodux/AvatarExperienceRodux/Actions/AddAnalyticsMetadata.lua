-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.AddAnalyticsMetadata
-- Decompile time: 0.39 ms

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local makeActionCreator = (require(Parent.Rodux)).makeActionCreator

require(Parent.AvatarExperienceModel)

return makeActionCreator(
    script.Name,
    function(a1) -- Line: 8
        return {metadata = a1}
    end
)