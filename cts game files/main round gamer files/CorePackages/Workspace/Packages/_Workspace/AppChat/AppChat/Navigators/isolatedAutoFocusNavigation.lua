-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Navigators.isolatedAutoFocusNavigation
-- Decompile time: 2.37 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local InputHandlers = require(Parent.InputHandlers)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local autoFocusNavigation = require(script.Parent.autoFocusNavigation)

return function(a1, a2, a3)
    -- Line: 13
    -- upvalues: React (val), FocusNavigationEventNameEnum (val), InputHandlers (val), FocusNavigationUtils (val)
    -- upvalues: autoFocusNavigation (val)
    -- types: a3: function?
    return function(a1_2)
        -- Line: 18
        -- upvalues: React (upval), FocusNavigationEventNameEnum (upval), InputHandlers (upval), a3 (val)
        -- upvalues: FocusNavigationUtils (upval), a2 (val), autoFocusNavigation (upval), a1 (val)
        return React.createElement(
            FocusNavigationUtils.FocusNavigableSurfaceWrapper,
            {
                isIsolated = true,
                shouldRestoreFocus = true,
                isAutoFocusRoot = false,
                isFocusable = true,
                surfaceIdentifier = a2,
                customEventHandlers = if not a3 then
                    nil
                else
                    (React.useMemo(
                        function()
                            -- Line: 19
                            -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), a3 (upval)
                            -- upvalues: a1_2 (val)
                            local v1 = {}
                            v1[FocusNavigationEventNameEnum.NavigateBack] = {
                                handler = InputHandlers.onRelease(function(a1) -- Line: 22; upvalues: a3 (upval), a1_2 (upval)
                                    if a3 then
                                        a3(a1_2)
                                        a1:cancel()
                                    end
                                end),
                            }

                            return v1
                        end,
                        {a3}
                    )),
            },
            {content = React.createElement(autoFocusNavigation(a1), a1_2)}
        )
    end
end