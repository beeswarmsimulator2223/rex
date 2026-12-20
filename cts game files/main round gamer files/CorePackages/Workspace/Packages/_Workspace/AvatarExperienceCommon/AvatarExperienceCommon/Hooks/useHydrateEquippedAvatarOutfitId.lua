-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Hooks.useHydrateEquippedAvatarOutfitId
-- Decompile time: 1.26 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local React = require(Parent.React)
local getEquippedAvatarOutfitIdStore = require(AvatarExperienceCommon.Stores.EquippedAvatarOutfitIdStore.getEquippedAvatarOutfitIdStore)

return function() -- Line: 8; upvalues: getEquippedAvatarOutfitIdStore (val), React (val)
    local u2 = getEquippedAvatarOutfitIdStore(false)
    local v1 = {u2}

    React.useEffect(
        function() -- Line: 11; upvalues: u2 (val)
            u2.fetchCurrentlyWearingSavedOutfitId()
        end,
        v1
    )
end