-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.LegacyAnalytics.withRoactChatAnalytics
-- Decompile time: 1.10 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Roact = require(Parent.Roact)
local RoactChatAnalyticsConsumer = require(script.Parent.RoactChatAnalyticsConsumer)

return function(a1) -- Line: 12; upvalues: Roact (val), RoactChatAnalyticsConsumer (val)
    assert(type(a1) == "function", "Expect renderCallback to be a function.")
    return Roact.createElement(
        RoactChatAnalyticsConsumer,
        {render = a1}
    )
end