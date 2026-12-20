-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.LegacyAnalytics.withAnalytics
-- Decompile time: 1.04 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Roact = require(Parent.Roact)
local AnalyticsConsumer = require(script.Parent.AnalyticsConsumer)

return function(a1) -- Line: 11; upvalues: Roact (val), AnalyticsConsumer (val)
    assert(type(a1) == "function", "Expect renderCallback to be a function.")
    return Roact.createElement(
        AnalyticsConsumer,
        {render = a1}
    )
end