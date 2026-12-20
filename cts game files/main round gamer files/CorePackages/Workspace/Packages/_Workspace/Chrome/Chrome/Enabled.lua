-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Chrome.Chrome.Enabled
-- Decompile time: 1.67 ms

local Parent = script:FindFirstAncestor("Chrome").Parent
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagExperienceMenuGamepadExposureEnabled = SharedFlags.FFlagExperienceMenuGamepadExposureEnabled

game:DefineFastFlag("EnableInGameMenuChrome", false)

local u22 = game:DefineFastFlag("DebugEnableChromeOnUnsupportedDevices", false)
local VRService = game:GetService("VRService")
local u32 = (require(Parent.AppCommonLib)).isTenFootInterface()
local isInExperienceUIVREnabled = (require(Parent.SharedExperimentDefinition)).isInExperienceUIVREnabled

return function()
    -- Line: 16
    -- upvalues: u22 (val), VRService (val), isInExperienceUIVREnabled (val)
    -- upvalues: FFlagExperienceMenuGamepadExposureEnabled (val), u32 (val), FFlagEnableConsoleExpControls (val)
    if u22 then
        return true
    end

    if VRService.VREnabled then
        if isInExperienceUIVREnabled then
            return true
        end

        return false
    end

    if FFlagExperienceMenuGamepadExposureEnabled then
        return true
    end

    if u32 and not FFlagEnableConsoleExpControls then
        return false
    end

    return game:GetFastFlag("EnableInGameMenuChrome")
end