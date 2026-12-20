-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryLeavingOverlay
-- Decompile time: 1.22 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Loading = Foundation.Loading
local View = Foundation.View

return function(a1)
    -- Line: 11
    -- upvalues: Foundation (val), React (val), View (val), Loading (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "size-full row align-x-center align-y-center",
            testId = "Library.Leaving",
            ZIndex = a1.ZIndex,
            backgroundStyle = (Foundation.Hooks.useTokens()).Color.Common.Backdrop,
            onActivated = function() -- Line: 16
            end,
            selection = {Selectable = false},
            stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
        },
        {
            Spinner = React.createElement(
                Loading,
                {}
            ),
        }
    )
end