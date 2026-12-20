-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.TurnWorkHeaderContainer
-- Decompile time: 0.88 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local TurnWorkHeader = require(script.Parent.TurnWorkHeader)
local useTurnWorkHeaderViewModel = require(script.Parent.useTurnWorkHeaderViewModel)

return function(a1) -- Line: 16; upvalues: useTurnWorkHeaderViewModel (val), React (val), TurnWorkHeader (val)
    return React.createElement(
        TurnWorkHeader,
        {
            LayoutOrder = a1.LayoutOrder,
            text = (useTurnWorkHeaderViewModel(a1)).text,
            isExpanded = a1.isExpanded,
            onActivated = a1.onActivated,
            summaryRef = a1.summaryRef,
        }
    )
end