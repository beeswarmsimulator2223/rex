-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Utils.FocusNavigatorWrapper
-- Decompile time: 1.03 ms

local Parent = script:FindFirstAncestor("EditProfile").Parent
local React = require(Parent.React)
local InputHandlers = require(Parent.InputHandlers)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum

return function(a1, a2)
    -- Line: 14
    -- upvalues: React (val), FocusNavigableSurfaceWrapper (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {isIsolated = true, surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp}
    local v2 = {}
    v2[FocusNavigationEventNameEnum.NavigateBack] = {
        handler = InputHandlers.onRelease(function(a1_2) -- Line: 20; upvalues: a1 (val)
            a1.onClose()
            a1_2:cancel()
        end),
    }
    v1.customEventHandlers = v2

    return createElement(FocusNavigableSurfaceWrapper, v1, a2)
end