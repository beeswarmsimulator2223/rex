-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Analytics.useAnalytics
-- Decompile time: 0.50 ms

local Parent = (script:FindFirstAncestor("EditProfileBackground")).Parent
local EditProfileBackgroundAnalyticsContext = require(script.Parent.EditProfileBackgroundAnalyticsContext)
local React = require(Parent.React)

return function() -- Line: 8; upvalues: React (val), EditProfileBackgroundAnalyticsContext (val)
    return React.useContext(EditProfileBackgroundAnalyticsContext)
end