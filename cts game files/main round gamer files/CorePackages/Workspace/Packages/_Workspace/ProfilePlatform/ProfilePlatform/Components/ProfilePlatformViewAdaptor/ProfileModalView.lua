-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfilePlatformViewAdaptor.ProfileModalView
-- Decompile time: 14.77 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local useStatusBarHeight = require(Parent.RobloxAppHooks).useStatusBarHeight
local FFlagProfileModalViewStatusBarOffset = require(ProfilePlatform.Flags.FFlagProfileModalViewStatusBarOffset)
local FFlagProfileModalViewBottomSafeArea = require(ProfilePlatform.Flags.FFlagProfileModalViewBottomSafeArea)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local Enums = require(ProfilePlatform.Common.Enums)
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local InputHandlers = require(Parent.InputHandlers)
local Display = require(Parent.Display)
local useSignalState = require(Parent.SignalsReact).useSignalState
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local FFlagFixCommunityProfileWideCoverLayout = require(ProfilePlatform.Flags.FFlagFixCommunityProfileWideCoverLayout)
local View = (require(Parent.Foundation)).View

return function(a1)
    -- Line: 37
    -- upvalues: useStyle (val), useSignalState (val), Display (val), FFlagProfileModalViewStatusBarOffset (val)
    -- upvalues: useStatusBarHeight (val), FFlagProfileModalViewBottomSafeArea (val)
    -- upvalues: FFlagFixCommunityProfileWideCoverLayout (val), useProfileWrapperContext (val)
    -- upvalues: useProfileJsonComponent (val), Enums (val), React (val), InputHandlers (val)
    -- upvalues: FocusNavigableSurfaceWrapper (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: FocusNavigationEventNameEnum (val), View (val)
    -- types: a1: table
    local v1 = useStyle()
    local v2 = useSignalState(Display.GetDisplayStore().getDeviceSafePadding)
    local v3 = {
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
    }
    local v4 = if not a1.fillPane then
        UDim2.new(0, a1.viewWidth, 1, 0)
    else
        UDim2.fromScale(1, 1)
    v3.Size = v4
    v3.BackgroundTransparency = v1.Theme.BackgroundDefault.Transparency
    v3.BackgroundColor3 = v1.Theme.BackgroundDefault.Color
    v4 = if not FFlagProfileModalViewStatusBarOffset then nil else useStatusBarHeight()
    local v5 = if not FFlagProfileModalViewStatusBarOffset then
        0
    else
        -(v4 + (if not FFlagProfileModalViewBottomSafeArea then 0 else v2.bottom))
    local v6 = if not FFlagFixCommunityProfileWideCoverLayout then nil else useProfileWrapperContext()
    local v7 = if not FFlagFixCommunityProfileWideCoverLayout then
        nil
    else
        useProfileJsonComponent(Enums.Components.CoverPhoto)
    local v8 = if not FFlagFixCommunityProfileWideCoverLayout then
        0
    else
        if v6 == nil then
            0
        else
            if v6.profileType ~= Enums.ProfileTypes.Community then
                0
            else
                if v7 == nil then 0 else if v7.coverPhotoId ~= nil then 0 else 56
    local v9 = React.useCallback(function(a1) -- Line: 72; upvalues: React (upval)
        return React.createElement(
            "TextButton",
            {
                BackgroundTransparency = 1,
                Text = "",
                Selectable = false,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0, 0),
            },
            {a1}
        )
    end)
    local useMemo = React.useMemo
    local v10 = {a1.navigateBack}
    local v11 = useMemo(
        function() -- Line: 82; upvalues: InputHandlers (upval), a1 (val)
            return InputHandlers.onRelease(function(a1_2) -- Line: 83; upvalues: a1 (upval)
                a1_2:cancel()
                a1.navigateBack()
            end)
        end,
        v10
    )
    local createElement = React.createElement
    local v12 = {
        Position = UDim2.fromOffset(0, -v2.top),
        Size = UDim2.new(1, v2.right, 1, v2.top + v2.bottom),
        BackgroundTransparency = v1.Theme.Overlay.Transparency,
        BackgroundColor3 = v1.Theme.Overlay.Color,
        Active = true,
        AutoButtonColor = false,
    }
    v12[React.Event.Activated] = a1.navigateBack
    local v13 = {}
    local createElement_2 = React.createElement
    local v14 = {
        isIsolated = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
        frameProps = v3,
    }
    v14.customEventHandlers = {[FocusNavigationEventNameEnum.NavigateBack] = {handler = v11}}
    local v15 = {}
    local v16 = {
        ProfileTopBarContainer = React.createElement(
            View,
            {
                ZIndex = 100,
                tag = {
                    ["anchor-top-left"] = FFlagProfileModalViewStatusBarOffset,
                    ["position-top-left"] = not FFlagProfileModalViewStatusBarOffset,
                },
                Position = if not FFlagProfileModalViewStatusBarOffset then nil else UDim2.new(0, 0, 0, v4),
                Size = UDim2.new(1, 0, 0, 56),
            },
            {ProfileTopBar = a1.renderTopBar()}
        ),
    }
    v16.PeekViewContainer = React.createElement(
        "ScrollingFrame",
        {
            BackgroundTransparency = 1,
            ScrollBarThickness = 0,
            Selectable = false,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            Size = UDim2.new(1, 1, 1, v5),
            Position = UDim2.new(0, 0, 0, if not FFlagProfileModalViewStatusBarOffset then 0 else v4),
            CanvasSize = UDim2.new(1, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
        },
        {
            TopInset = if not FFlagFixCommunityProfileWideCoverLayout or not (v8 > 0) then
                nil
            else
                React.createElement(
                    "UIPadding",
                    {PaddingTop = UDim.new(0, v8)}
                ),
            Content = a1.renderContent(),
        }
    )
    v15[1] = v9(v16)
    v13.ProfileWindow = createElement_2(FocusNavigableSurfaceWrapper, v14, v15)

    return createElement("ImageButton", v12, v13)
end