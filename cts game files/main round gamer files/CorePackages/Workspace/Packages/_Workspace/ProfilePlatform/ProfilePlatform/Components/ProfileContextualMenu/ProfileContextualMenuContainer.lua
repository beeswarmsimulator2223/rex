-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfileContextualMenu.ProfileContextualMenuContainer
-- Decompile time: 13.69 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Navigation = require(Parent.Navigation)
local InputHandlers = require(Parent.InputHandlers)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local ProfileContextualMenu = require(script.Parent.ProfileContextualMenu)
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local useProfileActions = require(ProfilePlatform.Hooks.useProfileActions)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useNavigation = Navigation.useNavigation
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useAppFocusRoot = FocusNavigationUtils.useAppFocusRoot
local Constants = require(ProfilePlatform.Common.Constants)
local Enums = require(ProfilePlatform.Common.Enums)
local FFlagProfilePlatformAddTC = require(Parent.SharedFlags).FFlagProfilePlatformAddTC
local FFlagProfileContextualMenuDisableFix = require(Parent.SharedFlags).FFlagProfileContextualMenuDisableFix
local FFlagProfileFixMenuNavigation = (require(Parent.SharedFlags)).FFlagProfileFixMenuNavigation

return function(a1)
    -- Line: 24
    -- upvalues: useScreenSize (val), useNavigation (val), Constants (val), useProfileJsonComponent (val), Enums (val)
    -- upvalues: useProfileActions (val), React (val), FFlagProfileFixMenuNavigation (val), useAppFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: FFlagProfileContextualMenuDisableFix (val), FFlagProfilePlatformAddTC (val)
    -- upvalues: ProfileContextualMenu (val), FocusNavigableSurfaceWrapper (val)
    local v1
    local v2 = useScreenSize()
    local u4 = useNavigation()
    local u9 = u4.getParam(Constants.Navigation.ON_CLOSE)
    local v3 = u4.getParam(Constants.Navigation.GET_ROOT_ELEMENT_REF)
    local u19 = u4.getParam(Constants.Navigation.ON_DISMISS_REF)
    local v4 = v3()
    local AbsolutePosition = if not v4 then Vector2.new(0, 0) else v4.AbsolutePosition
    local v5 = useProfileJsonComponent(Enums.Components.Actions) or {}
    local u37 = useProfileActions(Enums.ButtonSurface.ContextualMenu)
    local contextual = v5.contextual
    local v6, u44 = React.useState(true)
    local v7 = {u4, u9}
    local u55 = React.useCallback(
        function() -- Line: 42; upvalues: u44 (val), u4 (val), u9 (val)
            u44(false)
            u4.pop()
            u9()
        end,
        v7
    )

    if not FFlagProfileFixMenuNavigation then
        v1 = nil
    else
        v7 = {
            isAutoFocusRoot = true,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
        }
        local v8 = {}
        v8[FocusNavigationEventNameEnum.NavigateBack] = {
            handler = InputHandlers.onRelease(function() -- Line: 54; upvalues: u55 (val)
                u55()
            end),
        }
        v7.customEventHandlers = v8
        v7.isFocusable = v6
        v1 = useAppFocusRoot(v7)
    end

    local v9 = {u55}
    React.useEffect(
        function() -- Line: 64; upvalues: u19 (val), u55 (val)
            if not u19 then
                return
            end

            u19.current = u55

            return function() -- Line: 69; upvalues: u19 (upval)
                u19.current = nil
            end
        end,
        v9
    )

    v9 = {contextual, u55, u37}
    v7 = React.useMemo(
        function()
            -- Line: 74
            -- upvalues: contextual (val), u37 (val), FFlagProfileContextualMenuDisableFix (upval)
            -- upvalues: FFlagProfilePlatformAddTC (upval), u55 (val)
            if not contextual then
                return {}
            end

            local v1 = {}
            local v2 = nil
            local v3 = nil

            for i, j in contextual, v2, v3 do
                local u15 = u37[j]

                if u15 then
                    table.insert(
                        v1,
                        {
                            text = u15.text,
                            disabled = if not FFlagProfileContextualMenuDisableFix then
                                if not FFlagProfilePlatformAddTC then nil else u15.isDisabled
                            else
                                nil,
                            isDisabled = if not FFlagProfileContextualMenuDisableFix then nil else u15.isDisabled,
                            onActivated = function() -- Line: 90; upvalues: u55 (upval), u15 (val)
                                u55()
                                u15.onActivated()
                            end,
                        }
                    )
                end
            end

            return v1
        end,
        v9
    )

    if FFlagProfileFixMenuNavigation then
        return React.createElement(
            ProfileContextualMenu,
            {
                buttonProps = v7,
                screenSize = v2,
                onDismiss = u55,
                rootElementPosition = AbsolutePosition,
                rootElementRef = {current = v4},
                isOpen = v6,
                menuRef = v1,
            }
        )
    end

    local createElement_2 = React.createElement
    local v10 = {isIsolated = true, surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp}
    local v11 = {}
    v11[FocusNavigationEventNameEnum.NavigateBack] = {
        handler = InputHandlers.onRelease(function(a1) -- Line: 116; upvalues: u55 (val)
            u55()
            a1:cancel()
        end),
    }
    v10.customEventHandlers = v11

    return (createElement_2(
        FocusNavigableSurfaceWrapper,
        v10,
        {
            React.createElement(
                ProfileContextualMenu,
                {
                    buttonProps = v7,
                    screenSize = v2,
                    onDismiss = u55,
                    rootElementPosition = AbsolutePosition,
                    rootElementRef = {current = v4},
                    isOpen = v6,
                }
            ),
        }
    ))
end