-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfilePlatformViewAdaptor.ProfilePeekView
-- Decompile time: 19.20 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local PeekView_2 = require(Parent.PeekView)
local PeekView = PeekView_2.PeekView
local PeekViewState = PeekView_2.PeekViewState
local RoactUtils = require(Parent.RoactUtils)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local BackgroundStyleContext = Foundation.BackgroundStyleContext
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local Enums = require(ProfilePlatform.Common.Enums)
local FFlagProfilePlatformNewProfileHeader = require(Parent.SharedFlags).FFlagProfilePlatformNewProfileHeader
local FFlagProfilePlatformPeekDraggerContrast = require(Parent.SharedFlags).FFlagProfilePlatformPeekDraggerContrast
local FFlagProfilePlatformSeededPymk = require(Parent.SharedFlags).FFlagProfilePlatformSeededPymk
local FFlagSduiMarkdownTextComponentEnabled = require(Parent.SharedFlags).FFlagSduiMarkdownTextComponentEnabled
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local u52 = if not FFlagProfilePlatformNewProfileHeader then 25 else 0

local function SheetBackground(a1)
    -- Line: 49
    -- upvalues: useStyle (val), React (val), BackgroundStyleContext (val)
    -- types: a1: table
    local Theme = useStyle().Theme
    return React.createElement(
        BackgroundStyleContext.Provider,
        {
            value = React.useMemo(
                function() -- Line: 51; upvalues: Theme (val)
                    return {Transparency = 0, Color3 = Theme.BackgroundContrast.Color}
                end,
                {Theme}
            ),
        },
        a1.children
    )
end

return function(a1)
    -- Line: 57
    -- upvalues: useSelector (val), FFlagProfilePlatformNewProfileHeader (val), useStyle (val), React (val)
    -- upvalues: PeekViewState (val), u52 (val), FFlagProfilePlatformPeekDraggerContrast (val), Enums (val), View (val)
    -- upvalues: PeekView (val), FFlagProfilePlatformSeededPymk (val), FFlagSduiMarkdownTextComponentEnabled (val)
    -- upvalues: SheetBackground (val)
    -- types: a1: table
    local statusBarHeight = a1.statusBarHeight
        or useSelector(function(a1) -- Line: 59
            return a1.TopBar.statusBarHeight
        end)
    local v1 = if not FFlagProfilePlatformNewProfileHeader then nil else useStyle()
    local useCallback = React.useCallback
    local v2 = {a1.onClosed, a1.onViewStateChanged}
    local v3 = useCallback(
        function(a1_2, a2, a3) -- Line: 64; upvalues: PeekViewState (upval), a1 (val)
            if a1_2 == PeekViewState.Closed and a1.onClosed then
                a1.onClosed()
            end

            if a1.onViewStateChanged then
                a1.onViewStateChanged(a1_2, a2, a3)
            end
        end,
        v2
    )
    local v4, u22 = React.useBinding(0)
    local v5 = if not FFlagProfilePlatformNewProfileHeader then
        UDim2.new(0, 0, 0, statusBarHeight - u52)
    else
        UDim2.new(0, 0, 0, statusBarHeight)
    local Contrast = if not FFlagProfilePlatformNewProfileHeader
        or not FFlagProfilePlatformPeekDraggerContrast
            or not (a1.profileType == Enums.ProfileTypes.User) then
        nil
    else
        v1.Tokens.Color.System.Contrast
    local createElement = React.createElement
    local v6 = {
        tag = "position-top-left",
        Size = UDim2.new(a1.viewWidth or UDim.new(1, 0), UDim.new(1, 0)),
    }
    local v7 = {
        StatusBarSpace = if not FFlagProfilePlatformNewProfileHeader then
            React.createElement(
                View,
                {
                    tag = "position-top-left bg-surface-0",
                    BorderSizePixel = 0,
                    ZIndex = 999,
                    Size = UDim2.new(1, 0, 0, statusBarHeight),
                }
            )
        else
            nil,
    }
    local createElement_3 = React.createElement
    local v8 = {}
    local createElement_4 = React.createElement
    local v9 = {hasScrim = true, fullViewContentHeight = a1.fullViewContentHeight}
    local briefViewContentHeight = if not a1.briefViewContentHeight then
        UDim.new(0.5, 0)
    else
        a1.briefViewContentHeight
    v9.briefViewContentHeight = briefViewContentHeight
    v9.bottomDockedContainerHeight = a1.bottomDockedContainerHeight
    v9.bottomDockedContainerContent = {PeekViewBottomBar = a1.bottomBarSlot}
    v9.mountAsFullView = a1.mountAsFullView
    v9.mountAnimation = a1.mountAnimation
    v9.viewStateChanged = v3
    v9.peekViewState = if not FFlagProfilePlatformSeededPymk then nil else a1.peekViewState

    function v9.briefToFullTransitionPercent(a1_2) -- Line: 77; upvalues: u22 (val), a1 (val)
        u22(a1_2)

        if a1.transitionPercentCallback then
            a1.transitionPercentCallback(a1_2)
        end
    end

    v9.hasSolidDragger = if not FFlagProfilePlatformNewProfileHeader then
        nil
    else
        if a1.profileType ~= Enums.ProfileTypes.User then nil else false
    v9.draggerImageStyle = Contrast
    local v10 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                Padding = UDim.new(0, 0),
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
            }
        ),
    }
    local contentSlot = if not FFlagSduiMarkdownTextComponentEnabled then
        a1.contentSlot
    else
        React.createElement(
            SheetBackground,
            nil,
            {Content = a1.contentSlot}
        )
    v10.Content = contentSlot
    v8.PeekView = createElement_4(PeekView, v9, v10)
    v7.ProfileContent = createElement_3(
        View,
        {
            Size = if not FFlagProfilePlatformNewProfileHeader then
                UDim2.new(1, 0, 1, -statusBarHeight + u52)
            else
                UDim2.new(1, 0, 1, -statusBarHeight),
            Position = v5,
        },
        v8
    )
    v7.PeekViewTopBar = if not FFlagProfilePlatformNewProfileHeader then
        nil
    else
        React.createElement(
            "CanvasGroup",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 1000,
                Position = UDim2.new(0, 0, 0, 0),
                Size = UDim2.new(1, 0, 0, statusBarHeight + 56),
                GroupTransparency = v4:map(function(a1) -- Line: 151
                    return 1 - a1
                end),
            },
            {
                StatusBarBackground = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 0,
                        BorderSizePixel = 0,
                        Position = UDim2.new(0, 0, 0, 0),
                        Size = UDim2.new(1, 0, 0, statusBarHeight),
                        BackgroundColor3 = v1.Theme.BackgroundDefault.Color,
                    }
                ),
                TopBarSlotContainer = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Position = UDim2.new(0, 0, 0, statusBarHeight),
                        Size = UDim2.new(1, 0, 0, 56),
                    },
                    {TopBar = a1.topBarSlot}
                ),
            }
        )
    v7.TransparentTopBarOverlay = if not FFlagProfilePlatformNewProfileHeader then
        React.createElement(
            "CanvasGroup",
            {
                BackgroundTransparency = 1,
                ZIndex = 1000,
                Size = UDim2.new(1, 0, 0, 56),
                Position = UDim2.new(0, 0, 0, statusBarHeight),
                GroupTransparency = v4:map(function(a1) -- Line: 180
                    return 1 - a1
                end),
            },
            {TopBar = a1.topBarSlot}
        )
    else
        nil

    return createElement(View, v6, v7)
end