-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.SduiEventDetailsPage.useEventDetailsSheetFocusNavigation
-- Decompile time: 3.39 ms

local Parent = script:FindFirstAncestor("VirtualEvents").Parent
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)

require(Parent.ReactFocusNavigation)

local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local u21 = {}
u21[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u21[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1, a2)
    -- Line: 28
    -- upvalues: React (val), FocusNavigationEventNameEnum (val), InputHandlers (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u21 (val)
    -- types: a1: function, a2: boolean
    return useFocusRoot({
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        eventMap = u21,
        eventHandlers = React.useMemo(
            function() -- Line: 29; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), a1 (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1_2) -- Line: 32; upvalues: a1 (upval)
                        a1()
                        a1_2:cancel()
                    end),
                }

                return v1
            end,
            {a1}
        ),
        isFocusable = a2,
    })
end