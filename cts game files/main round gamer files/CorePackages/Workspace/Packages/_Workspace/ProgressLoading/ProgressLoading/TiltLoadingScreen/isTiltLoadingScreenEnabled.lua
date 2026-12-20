-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.TiltLoadingScreen.isTiltLoadingScreenEnabled
-- Decompile time: 0.74 ms

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local FFlagEnableTiltLoadingScreen = require(Parent.SharedFlags).FFlagEnableTiltLoadingScreen
local isPioneerLaunch = (require(Parent.PioneerUtils)).isPioneerLaunch

return function() -- Line: 7; upvalues: FFlagEnableTiltLoadingScreen (val), isPioneerLaunch (val)
    return FFlagEnableTiltLoadingScreen or isPioneerLaunch()
end