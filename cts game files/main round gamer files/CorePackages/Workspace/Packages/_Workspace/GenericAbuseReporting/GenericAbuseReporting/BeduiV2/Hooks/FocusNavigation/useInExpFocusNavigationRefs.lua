-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Hooks.FocusNavigation.useInExpFocusNavigationRefs
-- Decompile time: 2.49 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useDefaultFocusBehavior = require(Parent.ReactFocusNavigation).useDefaultFocusBehavior
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local composeRefs = require(script.Parent.composeRefs)
local useScrollNavigationBindings = require(script.Parent.useScrollNavigationBindings)
local u31 = {}
u31[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u31[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1, a2, a3, a4)
    -- Line: 37
    -- upvalues: useDefaultFocusBehavior (val), useScrollNavigationBindings (val), FocusNavigationEventNameEnum (val)
    -- upvalues: InputHandlers (val), useFocusRoot (val), u31 (val), React (val), composeRefs (val)
    -- types: a3: boolean?, a4: boolean?
    local u5 = useDefaultFocusBehavior()
    local u7 = useScrollNavigationBindings()
    local v1 = {}
    v1[FocusNavigationEventNameEnum.NavigateBack] = {handler = InputHandlers.onRelease(a2)}
    local u30 = useFocusRoot({
        surfaceIdentifier = a1,
        eventHandlers = v1,
        eventMap = u31,
        isFocusable = if a4 ~= nil then a4 else true,
        isAutoFocusRoot = if a3 ~= nil then a3 else true,
    })

    return (React.useMemo(
        function() -- Line: 60; upvalues: composeRefs (upval), u30 (val), u5 (val), u7 (val)
            return composeRefs(u30, u5, u7)
        end,
        {u30, u5, u7}
    ))
end