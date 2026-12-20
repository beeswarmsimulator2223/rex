-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.Timing.useLoadingTimers
-- Decompile time: 2.70 ms

local Parent = (script:FindFirstAncestor("SocialLuaAnalytics")).Parent
local React = require(Parent.React)
local Timers = require(script.Parent.Timers)

require(script.Parent.SimpleTimer)

return function(a1) -- Line: 9; upvalues: React (val), Timers (val)
    return React.useRef(Timers(a1)).current
end