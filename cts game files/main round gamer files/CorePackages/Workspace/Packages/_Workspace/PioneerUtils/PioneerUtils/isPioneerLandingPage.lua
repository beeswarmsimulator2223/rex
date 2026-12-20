-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PioneerUtils.PioneerUtils.isPioneerLandingPage
-- Decompile time: 0.84 ms

local Parent = (script:FindFirstAncestor("PioneerUtils")).Parent
local FFlagEnablePioneerLandingPageLayout = require(Parent.SharedFlags).FFlagEnablePioneerLandingPageLayout
local isPioneerLaunch = require(script.Parent.isPioneerLaunch)

return function() -- Line: 7; upvalues: FFlagEnablePioneerLandingPageLayout (val), isPioneerLaunch (val)
    return FFlagEnablePioneerLandingPageLayout and isPioneerLaunch()
end