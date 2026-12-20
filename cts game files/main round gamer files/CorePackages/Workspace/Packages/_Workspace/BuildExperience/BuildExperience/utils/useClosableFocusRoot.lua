-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.useClosableFocusRoot
-- Decompile time: 1.44 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)

require(Parent.ReactFocusNavigation)

local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local u20 = {}
u20[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u20[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 30
    -- upvalues: React (val), FocusNavigationEventNameEnum (val), InputHandlers (val), useFocusRoot (val), u20 (val)
    -- types: a1: table
    local onClose = a1.onClose
    return useFocusRoot({
        isAutoFocusRoot = true,
        surfaceIdentifier = a1.surfaceIdentifier,
        isFocusable = a1.isOpen,
        shouldRestoreFocus = a1.shouldRestoreFocus,
        eventMap = u20,
        eventHandlers = React.useMemo(
            function()
                -- Line: 32
                -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onClose (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 35; upvalues: onClose (upval)
                        onClose()
                        a1:cancel()
                    end),
                }

                return v1
            end,
            {onClose}
        ),
    })
end