-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.AvatarCompatibility.getEffectiveRigType
-- Decompile time: 0.77 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
require(AvatarWorkshop.Utils.ExperienceAvatarSettings.ExperienceAvatarSettingsTypes)

local u10 = {}
u10[Enum.GameAvatarType.R6] = Enum.HumanoidRigType.R6
u10[Enum.GameAvatarType.R15] = Enum.HumanoidRigType.R15

return function(a1, a2) -- Line: 15; upvalues: u10 (val)
    return (if not a2.avatarType then nil else u10[a2.avatarType]) or a1
end