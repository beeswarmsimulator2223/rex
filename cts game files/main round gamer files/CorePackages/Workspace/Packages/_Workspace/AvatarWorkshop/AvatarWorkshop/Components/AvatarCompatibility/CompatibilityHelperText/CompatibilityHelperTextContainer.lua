-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarCompatibility.CompatibilityHelperText.CompatibilityHelperTextContainer
-- Decompile time: 0.82 ms

local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
local React = require(Parent.React)
local CompatibilityHelperTextView = require(script.Parent.CompatibilityHelperTextView)
local useCompatibilityHelperTextViewModel = require(script.Parent.useCompatibilityHelperTextViewModel)

return function(a1)
    -- Line: 17
    -- upvalues: useCompatibilityHelperTextViewModel (val), React (val), CompatibilityHelperTextView (val)
    -- types: a1: table
    local v1 = useCompatibilityHelperTextViewModel(a1.currentRigType)

    if v1 == nil then
        return nil
    end

    return React.createElement(
        CompatibilityHelperTextView,
        {
            message = v1.message,
            onViewDetails = v1.onViewDetails,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end