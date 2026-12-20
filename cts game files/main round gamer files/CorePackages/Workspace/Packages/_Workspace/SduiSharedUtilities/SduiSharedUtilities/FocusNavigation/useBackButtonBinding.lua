-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.FocusNavigation.useBackButtonBinding
-- Decompile time: 4.17 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local useOnNavigateBack = (require(script.Parent.NavigateBackBindings)).useOnNavigateBack
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local u22 = {}
u22[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u22[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 27
    -- upvalues: React (val), ReactFocusNavigation (val), u22 (val), useOnNavigateBack (val)
    -- types: a1: function
    local u4, v1 = React.useState(nil)
    local u13 = useOnNavigateBack(a1, (ReactFocusNavigation.useEventMap(u22)))
    local v2 = {u13, u4}

    React.useEffect(
        function() -- Line: 33; upvalues: u13 (val), u4 (val)
            if u13 then
                u13(u4)
            end
        end,
        v2
    )

    return v1
end