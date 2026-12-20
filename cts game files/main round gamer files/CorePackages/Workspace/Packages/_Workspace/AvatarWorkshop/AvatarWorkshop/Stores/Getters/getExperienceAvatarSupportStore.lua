-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Stores.Getters.getExperienceAvatarSupportStore
-- Decompile time: 0.94 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Signals = require(Parent.Signals)
local createExperienceAvatarSupportStore = require(AvatarWorkshop.Stores.Creators.createExperienceAvatarSupportStore)

return Signals.createComputed(function() -- Line: 9; upvalues: createExperienceAvatarSupportStore (val)
    return createExperienceAvatarSupportStore()
end)