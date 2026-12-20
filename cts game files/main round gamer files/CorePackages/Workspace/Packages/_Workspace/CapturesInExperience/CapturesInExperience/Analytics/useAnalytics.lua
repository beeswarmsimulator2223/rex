-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Analytics.useAnalytics
-- Decompile time: 1.19 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local CapturesContext = require(Parent_2.Context.CapturesContext)

return function() -- Line: 10; upvalues: React (val), CapturesContext (val)
    return {fireEvent = (React.useContext(CapturesContext)).fireAnalyticsEvent}
end