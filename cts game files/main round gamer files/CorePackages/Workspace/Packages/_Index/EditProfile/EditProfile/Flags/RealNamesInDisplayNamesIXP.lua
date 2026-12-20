-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Flags.RealNamesInDisplayNamesIXP
-- Decompile time: 1.95 ms

local Parent = (script:FindFirstAncestor("EditProfile")).Parent
local RoactAppExperiment = require(Parent.RoactAppExperiment)
local u14 = game:DefineFastString("RealNamesInDisplayNamesIXP_v1", "Social.DisplayNameSetting")
local u20 = game:DefineFastString("RealNamesInDisplayNamesExperimentDefinition", "can_see_real_names")
local u26 = game:DefineFastFlag("RealNamesInDisplayNamesEnabledForAll", false)
local useUserExperiment = RoactAppExperiment.useUserExperiment

local function u28(a1) -- Line: 12; upvalues: u26 (val), u14 (val), u20 (val)
    if u26 then
        return true
    end

    local v1 = (a1 or {})[u14] or {}

    return v1[u20] == true
end

return {
    isExperimentEnabled = u28,
    useIsExperimentEnabled = function(a1) -- Line: 25; upvalues: useUserExperiment (val), u14 (val), u28 (val); types: a1: table
        return useUserExperiment(
            {u14},
            u28,
            a1.isExposureEnabled
        )
    end,
}