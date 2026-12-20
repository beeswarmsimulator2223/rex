-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Analytics.useAnalytics
-- Decompile time: 0.66 ms

local Parent = (script:FindFirstAncestor("EditProfile")).Parent
local EditProfileAnalyticsContext = require(script.Parent.EditProfileAnalyticsContext)
local React = require(Parent.React)

return function() -- Line: 8; upvalues: React (val), EditProfileAnalyticsContext (val)
    return React.useContext(EditProfileAnalyticsContext)
end