-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Hooks.useSignUpPageNavigationBindings
-- Decompile time: 2.60 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local FFlagEnableConfirmSignifierOnSignUpPage = (require(Parent.SharedFlags)).FFlagEnableConfirmSignifierOnSignUpPage
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local u23 = {}
u23[Enum.KeyCode.ButtonA] = FocusNavigationEventNameEnum.Confirm
u23[Enum.KeyCode.Return] = FocusNavigationEventNameEnum.Confirm
u23[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u23[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 20
    -- upvalues: React (val), FFlagEnableConfirmSignifierOnSignUpPage (val), ReactFocusNavigation (val), u23 (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- types: a1: function?
    local v1 = if not a1 then {} else {a1}
    local u10 = React.useCallback(
        function(a1_2) -- Line: 22; upvalues: a1 (val)
            a1_2:cancel()

            if a1_2.eventData and a1_2.eventData.KeyCode == Enum.KeyCode.None then
                return
            end

            if a1 then
                a1()
            end
        end,
        v1
    )

    if FFlagEnableConfirmSignifierOnSignUpPage then
        return ReactFocusNavigation.useEventHandlerMap(
            React.useMemo(
                function()
                    -- Line: 35
                    -- upvalues: FocusNavigationEventNameEnum (upval), u10 (val), InputHandlers (upval)
                    local v1 = {[FocusNavigationEventNameEnum.NavigateBack] = {handler = u10}}
                    v1[FocusNavigationEventNameEnum.Confirm] = {
                        handler = InputHandlers.onRelease(function() -- Line: 41
                        end),
                    }

                    return v1
                end,
                {}
            ),
            (ReactFocusNavigation.useEventMap(u23))
        )
    end

    return (ReactFocusNavigation.useEventHandler(FocusNavigationEventNameEnum.NavigateBack, u10))
end