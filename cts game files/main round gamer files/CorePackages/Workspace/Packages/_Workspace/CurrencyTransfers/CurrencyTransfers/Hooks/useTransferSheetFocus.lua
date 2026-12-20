-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Hooks.useTransferSheetFocus
-- Decompile time: 2.63 ms

local Parent = script:FindFirstAncestor("CurrencyTransfers").Parent
local React = require(Parent.React)
local InputHandlers = require(Parent.InputHandlers)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useFocusOnMount = FocusNavigationUtils.useFocusOnMount
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useMostRecentOrDefaultFocusBehavior = ReactFocusNavigation.useMostRecentOrDefaultFocusBehavior
local u23 = {}
u23[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u23[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 21
    -- upvalues: React (val), FocusNavigationEventNameEnum (val), InputHandlers (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u23 (val), useMostRecentOrDefaultFocusBehavior (val)
    -- upvalues: useFocusOnMount (val)
    -- types: a1: function
    local v1
    local v2 = {a1}
    v2, v1 = useMostRecentOrDefaultFocusBehavior(
        (useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            eventMap = u23,
            eventHandlers = React.useMemo(
                function()
                    -- Line: 22
                    -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), a1 (val)
                    local v1 = {}
                    v1[FocusNavigationEventNameEnum.NavigateBack] = {
                        handler = InputHandlers.onRelease(function(a1_2) -- Line: 25; upvalues: a1 (upval)
                            a1()
                            a1_2:cancel()
                        end),
                    }

                    return v1
                end,
                v2
            ),
        }))
    )

    return v1, (useFocusOnMount(v2))
end