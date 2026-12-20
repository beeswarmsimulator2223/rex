-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.useCreationMenuViewModel
-- Decompile time: 5.53 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local BuilderIcons = require(Parent.BuilderIcons)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)

require(Parent.Foundation)

local InputHandlers = require(Parent.InputHandlers)
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Image = BuilderIcons.Icon.Image
local FrameVideoCamera = BuilderIcons.Icon.FrameVideoCamera
local useLocalization = Localization.Hooks.useLocalization
local useToggleState = MomentsCommon.Hooks.useToggleState
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusOnMount = FocusNavigationUtils.useFocusOnMount
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local u42 = {}
u42[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u42[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
local u47 = {gallery = "Feature.Captures.Title.Gallery", myAvatars = "Feature.Avatar.Label.Title.MyAvatars"}

return function(a1)
    -- Line: 47
    -- upvalues: useLocalization (val), u47 (val), useToggleState (val), React (val), FocusNavigationEventNameEnum (val)
    -- upvalues: InputHandlers (val), useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u42 (val)
    -- upvalues: ReactFocusNavigation (val), useFocusOnMount (val), Image (val), FrameVideoCamera (val)
    -- types: a1: table
    local v1
    local u3 = useLocalization(u47)
    local u5 = useToggleState()
    local disable = u5.disable
    local v2 = {disable}
    v2, v1 = ReactFocusNavigation.useDefaultFocusBehavior(
        (useFocusRoot({
            isAutoFocusRoot = true,
            shouldRestoreFocus = false,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
            isFocusable = u5.enabled,
            eventMap = u42,
            eventHandlers = React.useMemo(
                function()
                    -- Line: 52
                    -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), disable (val)
                    local v1 = {}
                    v1[FocusNavigationEventNameEnum.NavigateBack] = {
                        handler = InputHandlers.onRelease(function(a1) -- Line: 55; upvalues: disable (upval)
                            disable()
                            a1:cancel()
                        end),
                    }

                    return v1
                end,
                v2
            ),
        }))
    )
    local u27 = useFocusOnMount(v2)
    local useCallback = React.useCallback
    local v3 = {a1.onTriggerActivated, u5.enabled, u5.enable, u5.disable}
    local v4 = useCallback(
        function() -- Line: 75; upvalues: a1 (val), u5 (val)
            if a1.onTriggerActivated ~= nil then
                a1.onTriggerActivated()
            end

            if u5.enabled then
                u5.disable()
                return
            end

            u5.enable()
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v5 = {u5.disable, a1.onCreateFromCaptures}
    local u43 = useCallback_2(
        function() -- Line: 93; upvalues: u5 (val), a1 (val)
            u5.disable()
            a1.onCreateFromCaptures()
        end,
        v5
    )
    local useCallback_3 = React.useCallback
    local v6 = {u5.disable, a1.onCreateFromAvatar}
    local u50 = useCallback_3(
        function() -- Line: 98; upvalues: u5 (val), a1 (val)
            u5.disable()
            a1.onCreateFromAvatar()
        end,
        v6
    )
    local v7 = {u3, u43, u50, u27}

    return {
        isOpen = u5.enabled,
        items = React.useMemo(
            function()
                -- Line: 103
                -- upvalues: Image (upval), u27 (val), u3 (val), u43 (val), FrameVideoCamera (upval), u50 (val)
                return {
                    {
                        id = "gallery",
                        icon = Image,
                        ref = u27,
                        text = u3.gallery,
                        onActivated = u43,
                    },
                    {
                        id = "myAvatars",
                        icon = FrameVideoCamera,
                        text = u3.myAvatars,
                        onActivated = u50,
                    },
                }
            end,
            v7
        ),
        menuRef = v1,
        onToggle = v4,
        onPressedOutside = disable,
    }
end