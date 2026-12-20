-- Script path: game:GetService("CoreGui").RobloxGui.Modules.isNewInGameMenuEnabled
-- Decompile time: 2.08 ms

local Players = game:GetService("Players")
local VRService = game:GetService("VRService")
local CorePackages = game:GetService("CorePackages")
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)

game:DefineFastInt("NewInGameMenuPercentRollout3", 0)
game:DefineFastString("NewInGameMenuForcedUserIds", "")
game:DefineFastFlag("NewInGameMenuDisabledInVR", false)
game:GetService("CoreGui"):WaitForChild("RobloxGui")

local isSubjectToDesktopPolicies = SharedFlags.isSubjectToDesktopPolicies
local isInExperienceUIVREnabled = (require(CorePackages.Workspace.Packages.SharedExperimentDefinition)).isInExperienceUIVREnabled

return function() -- Line: 20; upvalues: VRService (val), isInExperienceUIVREnabled (val), Players (val)
    if VRService.VREnabled then
        if isInExperienceUIVREnabled then
            return false
        end

        return true
    end

    local LocalPlayer = Players.LocalPlayer

    while not LocalPlayer do
        Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

        LocalPlayer = Players.LocalPlayer
    end

    for i in game:GetFastString("NewInGameMenuForcedUserIds"):gmatch("%d+") do
        if (tonumber(i)) == LocalPlayer.UserId then
            return true
        end
    end

    local FastInt = game:GetFastInt("NewInGameMenuPercentRollout3")

    if LocalPlayer.UserId % 100 < FastInt then
        return true
    end

    return false
end