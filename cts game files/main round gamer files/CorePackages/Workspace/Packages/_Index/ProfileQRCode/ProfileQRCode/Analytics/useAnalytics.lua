-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Analytics.useAnalytics
-- Decompile time: 0.38 ms

local Parent = (script:FindFirstAncestor("ProfileQRCode")).Parent
local React = require(Parent.React)
local ProfileQRCodeAnalytics = require(script.Parent.ProfileQRCodeAnalytics)

return function() -- Line: 8; upvalues: React (val), ProfileQRCodeAnalytics (val)
    return React.useContext(ProfileQRCodeAnalytics)
end