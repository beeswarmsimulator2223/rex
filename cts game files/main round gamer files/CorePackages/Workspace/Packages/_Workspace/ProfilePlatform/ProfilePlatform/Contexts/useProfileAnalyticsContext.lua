-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Contexts.useProfileAnalyticsContext
-- Decompile time: 0.76 ms

local Parent = (script:FindFirstAncestor("ProfilePlatform")).Parent
local ProfileAnalyticsContext = require(script.Parent.ProfileAnalyticsContext)
local React = require(Parent.React)

return function() -- Line: 6; upvalues: React (val), ProfileAnalyticsContext (val)
    return React.useContext(ProfileAnalyticsContext)
end