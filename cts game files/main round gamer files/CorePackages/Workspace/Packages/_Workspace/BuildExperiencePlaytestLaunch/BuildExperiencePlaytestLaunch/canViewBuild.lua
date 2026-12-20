-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperiencePlaytestLaunch.BuildExperiencePlaytestLaunch.canViewBuild
-- Decompile time: 0.81 ms

local Parent = script:FindFirstAncestor("BuildExperiencePlaytestLaunch").Parent
local AppCommonLib = require(Parent.AppCommonLib)
local SharedFlags = require(Parent.SharedFlags)

require(Parent.UniversalAppPolicy)

local IsVRAppBuild = AppCommonLib.IsVRAppBuild
local isTenFootInterface = AppCommonLib.isTenFootInterface
local FFlagAppNavMyStatsTab = SharedFlags.FFlagAppNavMyStatsTab
local FFlagEnableBuildTabOverride = SharedFlags.FFlagEnableBuildTabOverride

return function(a1)
    -- Line: 13
    -- upvalues: FFlagEnableBuildTabOverride (val), FFlagAppNavMyStatsTab (val), IsVRAppBuild (val)
    -- upvalues: isTenFootInterface (val)
    return if FFlagEnableBuildTabOverride then
        not IsVRAppBuild() and not isTenFootInterface()
    else
        FFlagAppNavMyStatsTab
            and a1.getCanViewBuild() and not IsVRAppBuild() and not isTenFootInterface()
end