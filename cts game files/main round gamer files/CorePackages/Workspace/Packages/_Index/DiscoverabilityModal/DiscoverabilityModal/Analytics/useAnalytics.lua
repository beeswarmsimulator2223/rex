-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoverabilityModal.DiscoverabilityModal.Analytics.useAnalytics
-- Decompile time: 0.69 ms

local Parent_2 = script.Parent.Parent
local React = (require(Parent_2.dependencies)).React
local DiscoverabilityModalAnalyticsContext = require(script.Parent.DiscoverabilityModalAnalyticsContext)

return function() -- Line: 6; upvalues: React (val), DiscoverabilityModalAnalyticsContext (val)
    return React.useContext(DiscoverabilityModalAnalyticsContext)
end