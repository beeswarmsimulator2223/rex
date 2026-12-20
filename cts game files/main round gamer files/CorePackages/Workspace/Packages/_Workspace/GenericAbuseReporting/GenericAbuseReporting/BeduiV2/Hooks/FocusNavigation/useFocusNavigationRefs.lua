-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Hooks.FocusNavigation.useFocusNavigationRefs
-- Decompile time: 1.43 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useDefaultFocusBehavior = require(Parent.ReactFocusNavigation).useDefaultFocusBehavior
local useAppFocusRoot = FocusNavigationUtils.useAppFocusRoot
local composeRefs = require(script.Parent.composeRefs)
local useScrollNavigationBindings = require(script.Parent.useScrollNavigationBindings)

return function(a1, a2)
    -- Line: 26
    -- upvalues: useDefaultFocusBehavior (val), useScrollNavigationBindings (val), useAppFocusRoot (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), React (val), composeRefs (val)
    local u3 = useDefaultFocusBehavior()
    local u6 = useScrollNavigationBindings({includeDiscreteScroll = false})
    local v1 = {isAutoFocusRoot = true, surfaceIdentifier = a1}
    local v2 = {}
    v2[FocusNavigationEventNameEnum.NavigateBack] = {handler = InputHandlers.onRelease(a2)}
    v1.customEventHandlers = v2
    local u17 = useAppFocusRoot(v1)

    return (React.useMemo(
        function() -- Line: 41; upvalues: composeRefs (upval), u17 (val), u3 (val), u6 (val)
            return composeRefs(u17, u3, u6)
        end,
        {u17, u3, u6}
    ))
end