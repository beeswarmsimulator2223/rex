-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.TryOnLooksOutfit
-- Decompile time: 0.35 ms

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local Rodux = require(Parent.Rodux)

require(Parent.AvatarExperienceCommon)

return Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 57; types: a1: table
        return a1
    end
)