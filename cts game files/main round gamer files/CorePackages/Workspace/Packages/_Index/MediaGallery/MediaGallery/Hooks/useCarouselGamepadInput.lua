-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaGallery.MediaGallery.Hooks.useCarouselGamepadInput
-- Decompile time: 4.69 ms

local MediaGallery = script:FindFirstAncestor("MediaGallery")
local Parent = MediaGallery.Parent
local React = require(Parent.React)
local FocusNavigationEventNameEnum = (require(Parent.FocusNavigationUtils)).FocusNavigationEventNameEnum
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local InputHandlers = require(Parent.InputHandlers)
local FFlagLuaAppMediaGalleryGamepadSupport = (require(Parent.SharedFlags)).FFlagLuaAppMediaGalleryGamepadSupport

require(MediaGallery.MediaGalleryTypes)

return function(a1)
    -- Line: 30
    -- upvalues: React (val), FFlagLuaAppMediaGalleryGamepadSupport (val), FocusNavigationEventNameEnum (val)
    -- upvalues: InputHandlers (val), ReactFocusNavigation (val)
    -- types: a1: table
    local useCallback = React.useCallback
    local v1 = {a1.onFullscreenToggle}
    local u6 = useCallback(
        function() -- Line: 31; upvalues: a1 (val)
            if a1.onFullscreenToggle then
                a1.onFullscreenToggle()
            end
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v2 = {a1.toggleMuteSignal, a1.isVideoActive}
    local u13 = useCallback_2(
        function() -- Line: 37; upvalues: a1 (val)
            if a1.isVideoActive then
                a1.toggleMuteSignal:fire()
            end
        end,
        v2
    )

    return (ReactFocusNavigation.useEventHandlerMap(
        React.useMemo(
            function()
                -- Line: 82
                -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u6 (val), u13 (val)
                -- upvalues: FFlagLuaAppMediaGalleryGamepadSupport (upval), a1 (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.Fullscreen] = {handler = InputHandlers.onRelease(u6)}
                v1[FocusNavigationEventNameEnum.ExitFullscreen] = {handler = InputHandlers.onRelease(u6)}
                v1[FocusNavigationEventNameEnum.Mute] = {handler = InputHandlers.onRelease(u13)}
                v1[FocusNavigationEventNameEnum.Unmute] = {handler = InputHandlers.onRelease(u13)}

                if not FFlagLuaAppMediaGalleryGamepadSupport then
                    v1[FocusNavigationEventNameEnum.TabBackward] = {handler = InputHandlers.onRelease(a1.scrollLeft)}
                    v1[FocusNavigationEventNameEnum.TabForward] = {handler = InputHandlers.onRelease(a1.scrollRight)}

                    return v1
                end

                v1[FocusNavigationEventNameEnum.PageBackward] = {handler = InputHandlers.onPress(a1.scrollLeft)}
                v1[FocusNavigationEventNameEnum.PageForward] = {handler = InputHandlers.onPress(a1.scrollRight)}
                v1[FocusNavigationEventNameEnum.PlayVideo] = {
                    handler = InputHandlers.onRelease(function() -- Line: 108
                    end),
                }
                v1[FocusNavigationEventNameEnum.PauseVideo] = {
                    handler = InputHandlers.onRelease(function() -- Line: 109
                    end),
                }

                return v1
            end,
            {a1.scrollLeft, a1.scrollRight, u6, u13}
        ),
        (ReactFocusNavigation.useEventMap(
            (React.useMemo(
                function()
                    -- Line: 43
                    -- upvalues: FFlagLuaAppMediaGalleryGamepadSupport (upval), FocusNavigationEventNameEnum (upval)
                    -- upvalues: a1 (val)
                    local v1 = {}
                    local ButtonL1 = Enum.KeyCode.ButtonL1
                    v1[ButtonL1] = if not FFlagLuaAppMediaGalleryGamepadSupport then
                        FocusNavigationEventNameEnum.TabBackward
                    else
                        nil
                    local ButtonR1 = Enum.KeyCode.ButtonR1
                    v1[ButtonR1] = if not FFlagLuaAppMediaGalleryGamepadSupport then
                        FocusNavigationEventNameEnum.TabForward
                    else
                        nil
                    local ButtonL2 = Enum.KeyCode.ButtonL2
                    v1[ButtonL2] = if not FFlagLuaAppMediaGalleryGamepadSupport then
                        nil
                    else
                        FocusNavigationEventNameEnum.PageBackward
                    local ButtonR2 = Enum.KeyCode.ButtonR2
                    v1[ButtonR2] = if not FFlagLuaAppMediaGalleryGamepadSupport then
                        nil
                    else
                        FocusNavigationEventNameEnum.PageForward
                    local ButtonA = Enum.KeyCode.ButtonA
                    v1[ButtonA] = if not FFlagLuaAppMediaGalleryGamepadSupport then
                        nil
                    else
                        if not a1.isVideoActive then
                            nil
                        else
                            if not a1.isVideoReady then
                                nil
                            else
                                if not a1.isVideoPlaying then
                                    FocusNavigationEventNameEnum.PlayVideo
                                else
                                    FocusNavigationEventNameEnum.PauseVideo
                    local ButtonR3 = Enum.KeyCode.ButtonR3
                    local ExitFullscreen = if not a1.isFullscreen then
                        FocusNavigationEventNameEnum.Fullscreen
                    else
                        FocusNavigationEventNameEnum.ExitFullscreen
                    v1[ButtonR3] = ExitFullscreen
                    local ButtonL3 = Enum.KeyCode.ButtonL3
                    v1[ButtonL3] = if a1.isVideoActive then
                        if not a1.isMuted then
                            FocusNavigationEventNameEnum.Mute
                        else
                            FocusNavigationEventNameEnum.Unmute
                    else
                        nil

                    return v1
                end,
                {
                    a1.isFullscreen,
                    a1.isMuted,
                    a1.isVideoActive,
                    if not FFlagLuaAppMediaGalleryGamepadSupport then nil else a1.isVideoPlaying,
                    if not FFlagLuaAppMediaGalleryGamepadSupport then nil else a1.isVideoReady,
                }
            ))
        ))
    ))
end