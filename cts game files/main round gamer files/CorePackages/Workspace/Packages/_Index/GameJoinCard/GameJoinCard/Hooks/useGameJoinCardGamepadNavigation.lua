-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Hooks.useGameJoinCardGamepadNavigation
-- Decompile time: 2.67 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusOnMount = FocusNavigationUtils.useFocusOnMount
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useMostRecentOrDefaultFocusBehavior = ReactFocusNavigation.useMostRecentOrDefaultFocusBehavior

require(GameJoinCard.Components.Actions.Types)

local u28 = {}
u28[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u28[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return {
    useGameJoinCardGamepadNavigation = function(a1, a2)
        -- Line: 32
        -- upvalues: React (val), FocusNavigationEventNameEnum (val), InputHandlers (val), useFocusRoot (val)
        -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u28 (val), useMostRecentOrDefaultFocusBehavior (val)
        -- upvalues: useFocusOnMount (val)
        -- types: a1: function, a2: boolean
        local v1
        local v2 = {a1}
        v2, v1 = useMostRecentOrDefaultFocusBehavior(
            (useFocusRoot({
                isAutoFocusRoot = true,
                shouldRestoreFocus = false,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
                eventMap = u28,
                eventHandlers = React.useMemo(
                    function()
                        -- Line: 33
                        -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), a1 (val)
                        local v1 = {}
                        v1[FocusNavigationEventNameEnum.NavigateBack] = {
                            handler = InputHandlers.onRelease(function(a1_2) -- Line: 36; upvalues: a1 (upval)
                                a1()
                                a1_2:cancel()
                            end),
                        }

                        return v1
                    end,
                    v2
                ),
                isFocusable = a2,
            }))
        )
        local v3 = useFocusOnMount(v2)

        return {rootRef = v1, primaryButtonFocusRef = if not a2 then v2 else v3}
    end,
    assignPrimaryFocusRef = function(a1, a2) -- Line: 63; types: a1: table?
        if a1 ~= nil and a2 ~= nil and a1[1] ~= nil then
            local v1 = table.clone(a1)
            local v2 = table.clone(a1[1])
            v2.focusRef = a2
            v1[1] = v2

            return v1
        end

        return a1
    end,
}