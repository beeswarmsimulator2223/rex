-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileShareLinks.ProfileShareLinks.Analytics.useAnalytics
-- Decompile time: 0.50 ms

local Parent = (script:FindFirstAncestor("ProfileShareLinks")).Parent
local React = require(Parent.React)
local initializeProfileShareLinksAnalytics = require(script.Parent.initializeProfileShareLinksAnalytics)

return function() -- Line: 7; upvalues: React (val), initializeProfileShareLinksAnalytics (val)
    return React.useMemo(
        function() -- Line: 8; upvalues: initializeProfileShareLinksAnalytics (upval)
            return initializeProfileShareLinksAnalytics()
        end,
        {}
    )
end