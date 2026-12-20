-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.TurnStepListContainer
-- Decompile time: 0.72 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local TurnStepList = require(script.Parent.TurnStepList)
local useTurnStepListViewModel = require(script.Parent.useTurnStepListViewModel)

return function(a1) -- Line: 13; upvalues: useTurnStepListViewModel (val), React (val), TurnStepList (val)
    return React.createElement(
        TurnStepList,
        {LayoutOrder = a1.LayoutOrder, rows = (useTurnStepListViewModel(a1)).rows}
    )
end