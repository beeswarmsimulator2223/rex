-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.HeaderText.HeaderText
-- Decompile time: 0.70 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Text = Foundation.Text

return function(a1) -- Line: 14; upvalues: React (val), Text (val); types: a1: table
    return React.createElement(
        Text,
        {
            tag = "fill auto-y text-heading-medium text-align-x-left text-truncate-end content-emphasis",
            testId = "build-header-text",
            Text = a1.text,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end