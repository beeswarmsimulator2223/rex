-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Utility.IsFTUXExperience
-- Decompile time: 1.17 ms

local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent.Parent
local IsVRAppBuild = require(CorePackages.Workspace.Packages.AppCommonLib).IsVRAppBuild
local PlatformEnum = require(Parent.Enums.PlatformEnum)
local FTUXConstants = require(Parent.Resources.FTUXConstants)

function IsFTUXExperience(a1) -- Line: 10; upvalues: PlatformEnum (val), IsVRAppBuild (val), FTUXConstants (val)
    if a1 ~= PlatformEnum.QuestVR then
        return false
    end

    return IsVRAppBuild()
        and (tostring(game.PlaceId))
            == FTUXConstants[PlatformEnum.QuestVR].ExperienceIds.PlaceId
end

return IsFTUXExperience