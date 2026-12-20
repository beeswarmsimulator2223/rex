-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.AvatarCompatibility.getAvatarCompatibilityState
-- Decompile time: 1.74 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local DataHydration = require(Parent.DataHydration)
local AvatarCompatibilityState = require(AvatarWorkshop.Enums.AvatarCompatibilityState)
local ExperienceAvatarSupportType = require(AvatarWorkshop.Enums.ExperienceAvatarSupportType)
local getEffectiveRigType = require(script.Parent.getEffectiveRigType)

require(AvatarWorkshop.Utils.ExperienceAvatarSettings.ExperienceAvatarSettingsTypes)

local DataStatus = DataHydration.DataStatus

return function(a1, a2, a3, a4)
    -- Line: 24
    -- upvalues: DataStatus (val), ExperienceAvatarSupportType (val), AvatarCompatibilityState (val)
    -- upvalues: getEffectiveRigType (val)
    -- types: a2: table?
    if a1 == DataStatus.Ready and a2 ~= nil then
        if a2.supportType == ExperienceAvatarSupportType.NoSupport then
            return AvatarCompatibilityState.PresetAvatars
        end

        if (getEffectiveRigType(a2.forcedRigType, a3)) == Enum.HumanoidRigType.R6
            and a4 ~= Enum.HumanoidRigType.R6 then
            return AvatarCompatibilityState.Modified
        end

        if next(a3.assetOverrides) ~= nil then
            return AvatarCompatibilityState.Modified
        end

        if a2.supportType == ExperienceAvatarSupportType.UnknownSupport then
            return AvatarCompatibilityState.Unpredictable
        end

        return AvatarCompatibilityState.FullySupported
    end

    return nil
end