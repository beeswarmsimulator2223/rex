-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.TimeLimit.MomentsTimeLimitContainer
-- Decompile time: 0.93 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)
local MomentsTimeLimitView = require(script.Parent.MomentsTimeLimitView)
local useMomentsTimeLimitViewModel = require(script.Parent.useMomentsTimeLimitViewModel)

return function() -- Line: 10; upvalues: useMomentsTimeLimitViewModel (val), React (val), MomentsTimeLimitView (val)
    return React.createElement(MomentsTimeLimitView, (useMomentsTimeLimitViewModel()))
end