-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildPillMenu.StopPlaytestButton
-- Decompile time: 1.02 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local IconButton = Foundation.IconButton
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 19
    -- upvalues: React (val), IconButton (val), IconName (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    return React.createElement(
        IconButton,
        {
            isCircular = true,
            testId = "build-header-stop-playtest-button",
            LayoutOrder = a1.layoutOrder,
            icon = IconName.StopSmall,
            isDisabled = a1.isDisabled,
            onActivated = a1.onActivated,
            size = InputSize.Medium,
            variant = ButtonVariant.Utility,
        }
    )
end