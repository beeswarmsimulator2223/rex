-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.LegacyAnalytics.Mock.MockAnalyticsProvider
-- Decompile time: 1.32 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Roact = require(Parent.Roact)
local Analytics = require(Parent.Analytics).Analytics
local RoactChatAnalytics = require(script.Parent.Parent.RoactChatAnalytics)
local AnalyticsContext = require(script.Parent.Parent.AnalyticsContext)

return function(a1)
    -- Line: 9
    -- upvalues: Analytics (val), Roact (val), AnalyticsContext (val), RoactChatAnalytics (val)
    return Roact.createElement(
        AnalyticsContext.Provider,
        {
            value = RoactChatAnalytics.new(Analytics.mock(), (tostring((math.random(999999999))))),
        },
        Roact.oneChild(a1[Roact.Children])
    )
end