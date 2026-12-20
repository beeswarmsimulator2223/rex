-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.AgentCard.AgentCardActions
-- Decompile time: 0.82 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View

return function(a1) -- Line: 14; upvalues: React (val), View (val); types: a1: table
    return React.createElement(
        View,
        {tag = "row gap-small size-full-0 auto-y", LayoutOrder = a1.layoutOrder or 3},
        a1.children
    )
end