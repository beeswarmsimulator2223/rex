-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EconomyCommonCoreScriptHooks.EconomyCommonCoreScriptHooks.FocusNavigationModalSurface
-- Decompile time: 1.19 ms

local Parent = script:FindFirstAncestor("EconomyCommonCoreScriptHooks").Parent
local React = require(Parent.React)
local FocusNavigableSurfaceIdentifierEnum = (require(Parent.FocusNavigationUtils)).FocusNavigableSurfaceIdentifierEnum
local useFocusNavigationSurface = require(script.Parent.useFocusNavigationSurface)

return function(a1)
    -- Line: 16
    -- upvalues: useFocusNavigationSurface (val), FocusNavigableSurfaceIdentifierEnum (val), React (val)
    -- types: a1: table
    local v1 = {selectionGroupName = a1.selectionGroupName}
    local surfaceIdentifier = if not a1.surfaceIdentifier then
        FocusNavigableSurfaceIdentifierEnum.CentralOverlay
    else
        a1.surfaceIdentifier
    v1.focusNavigableSurfaceIdentifier = surfaceIdentifier

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ref = useFocusNavigationSurface(v1),
            Size = UDim2.fromScale(1, 1),
            SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
            SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
            SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
            SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
        },
        a1.children
    )
end