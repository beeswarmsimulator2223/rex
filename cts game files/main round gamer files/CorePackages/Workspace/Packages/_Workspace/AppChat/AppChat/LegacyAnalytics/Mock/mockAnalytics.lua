-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.LegacyAnalytics.Mock.mockAnalytics
-- Decompile time: 0.86 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Roact = require(Parent.Roact)
local MockAnalyticsProvider = require(script.Parent.MockAnalyticsProvider)

return function(a1) -- Line: 7; upvalues: Roact (val), MockAnalyticsProvider (val)
    return Roact.createElement(
        MockAnalyticsProvider,
        {},
        {AnalyticsElement = a1}
    )
end