-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Impressions.Impressions.ImpressionsTracker
-- Decompile time: 0.72 ms

local Parent = script:FindFirstAncestor("Impressions").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local useRouteName = require(Parent.Navigation).useRouteName

require(script.Parent.ImpressionsVisualizer)

local ImpressionsTrackerWithoutNavigation = require(script.Parent.ImpressionsTrackerWithoutNavigation)

return function(a1)
    -- Line: 31
    -- upvalues: useRouteName (val), Cryo (val), React (val), ImpressionsTrackerWithoutNavigation (val)
    -- types: a1: table
    return React.createElement(
        ImpressionsTrackerWithoutNavigation,
        (Cryo.Dictionary.join(
            a1,
            {routeName = useRouteName()}
        ))
    )
end