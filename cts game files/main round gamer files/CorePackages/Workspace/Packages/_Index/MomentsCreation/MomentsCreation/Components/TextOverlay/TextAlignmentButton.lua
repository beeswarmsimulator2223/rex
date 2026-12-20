-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.TextOverlay.TextAlignmentButton
-- Decompile time: 1.26 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local IconButton = Foundation.IconButton
local useTextAlignmentButtonState = require(MomentsCreation.Components.TextOverlay.useTextAlignmentButtonState)

require(MomentsCreation.Types.CreationFlowTypes)

return function(a1)
    -- Line: 25
    -- upvalues: useTextAlignmentButtonState (val), React (val), IconButton (val), Foundation (val)
    -- types: a1: table
    local v1 = useTextAlignmentButtonState(a1.controller)
    return React.createElement(
        IconButton,
        {
            LayoutOrder = a1.LayoutOrder,
            icon = v1.icon,
            onActivated = v1.onActivated,
            size = Foundation.Enums.InputSize.Medium,
        }
    )
end