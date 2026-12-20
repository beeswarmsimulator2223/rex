-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.AvatarCompatibility.getAppliedExperienceAvatarSupport
-- Decompile time: 0.91 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local FFlagAvatarWorkshopDisableExperienceAvatarClassification = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopDisableExperienceAvatarClassification)

require(AvatarWorkshop.Stores.Creators.createExperienceAvatarSupportStore)

return function(a1) -- Line: 11; upvalues: FFlagAvatarWorkshopDisableExperienceAvatarClassification (val)
    if a1 and FFlagAvatarWorkshopDisableExperienceAvatarClassification then
        return {supportType = a1.supportType, forcedRigType = a1.forcedRigType}
    end

    return a1
end