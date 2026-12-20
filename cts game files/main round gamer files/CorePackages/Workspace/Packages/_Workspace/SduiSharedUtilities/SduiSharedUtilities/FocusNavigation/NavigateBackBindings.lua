-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.FocusNavigation.NavigateBackBindings
-- Decompile time: 2.36 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local InputHandlers = require(Parent.InputHandlers)
local FocusNavigationEventNameEnum = (require(Parent.FocusNavigationUtils)).FocusNavigationEventNameEnum
local v1 = {}

local function useOnNavigateBack(a1, a2)
    -- Line: 21
    -- upvalues: React (val), InputHandlers (val), ReactFocusNavigation (val), FocusNavigationEventNameEnum (val)
    -- types: a1: function
    return ReactFocusNavigation.useEventHandler(
        FocusNavigationEventNameEnum.NavigateBack,
        React.useCallback(
            InputHandlers.onRelease(function(a1_2) -- Line: 23; upvalues: a1 (val)
                a1_2:cancel()
                a1()
            end),
            {a1}
        ),
        nil,
        a2
    )
end

v1.useOnNavigateBack = useOnNavigateBack

function v1.OnNavigateBackWrapper(a1) -- Line: 40; upvalues: useOnNavigateBack (val), React (val); types: a1: table
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ref = useOnNavigateBack(a1.onNavigateBack),
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        a1.children
    )
end

return v1