-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.DetailsPage.Hooks.useCloseWithBackButton
-- Decompile time: 1.55 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local InputHandlers = require(Parent.InputHandlers)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local React = require(Parent.React)
local u19 = {}
u19[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u19[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1, a2)
    -- Line: 15
    -- upvalues: React (val), InputHandlers (val), ReactFocusNavigation (val), u19 (val)
    -- upvalues: FocusNavigationEventNameEnum (val)
    -- types: a2: function?
    return (ReactFocusNavigation.useEventHandler(
        FocusNavigationEventNameEnum.NavigateBack,
        React.useMemo(
            function() -- Line: 16; upvalues: InputHandlers (upval), a2 (val)
                return InputHandlers.onRelease(function(a1) -- Line: 17; upvalues: a2 (upval)
                    if a2 then
                        a2()
                        a1:cancel()
                    end
                end)
            end,
            {a2}
        ),
        nil,
        (ReactFocusNavigation.useEventMap(u19, a1))
    ))
end