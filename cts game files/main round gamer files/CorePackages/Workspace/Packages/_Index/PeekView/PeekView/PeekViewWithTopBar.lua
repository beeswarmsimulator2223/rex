-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PeekView.PeekView.PeekViewWithTopBar
-- Decompile time: 6.99 ms

local Parent = script:FindFirstAncestor("PeekView").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local useRouteName = require(Parent.Navigation).useRouteName
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local PeekView = require(script.Parent.PeekView)
local PeekViewState = require(script.Parent.PeekViewState)
local peekViewDismissedEvent = require(script.Parent.analytics.peekViewDismissedEvent)
local FFlagProfilePlatformNewProfileHeader = require(Parent.SharedFlags).FFlagProfilePlatformNewProfileHeader
local FFlagFixOverlayTopInsetForDeviceSafeInsets = require(Parent.SharedFlags).FFlagFixOverlayTopInsetForDeviceSafeInsets
local shouldUseDeviceSafeInsets = require(Parent.Display).shouldUseDeviceSafeInsets
local useDeviceInsets = (require(Parent.Responsive)).useDeviceInsets

return function(a1)
    -- Line: 52
    -- upvalues: useRoactService (val), AppEventIngestService (val), useRouteName (val), useStyle (val), React (val)
    -- upvalues: PeekViewState (val), peekViewDismissedEvent (val), Cryo (val)
    -- upvalues: FFlagFixOverlayTopInsetForDeviceSafeInsets (val), shouldUseDeviceSafeInsets (val)
    -- upvalues: useDeviceInsets (val), PeekView (val), FFlagProfilePlatformNewProfileHeader (val)
    -- types: a1: table
    local u30
    local u3 = useRoactService(AppEventIngestService)
    local u5 = useRouteName()
    local v1 = useStyle()
    local onClosed = a1.onClosed
    local onViewStateChanged = a1.onViewStateChanged
    local useCallback = React.useCallback
    local v2 = {onClosed, onViewStateChanged, a1.viewChangedEventMeta, u3, u5}
    local v3 = useCallback(
        function(a1_2, a2, a3)
            -- Line: 59
            -- upvalues: PeekViewState (upval), onClosed (val), u3 (val), a1 (val), peekViewDismissedEvent (upval)
            -- upvalues: Cryo (upval), u5 (val), onViewStateChanged (val)
            if a1_2 == PeekViewState.Closed then
                if onClosed then
                    onClosed()
                end

                if a3.dismissMethod and u3 then
                    local viewChangedEventMeta = a1.viewChangedEventMeta or {}
                    peekViewDismissedEvent.logEvent(
                        u3,
                        "PeekView",
                        Cryo.Dictionary.join(
                            viewChangedEventMeta,
                            a3,
                            {page = u5}
                        )
                    )
                end
            end

            if onViewStateChanged then
                onViewStateChanged(a1_2, a2)
            end
        end,
        v2
    )
    local top = if not FFlagFixOverlayTopInsetForDeviceSafeInsets then
        0
    else
        if not shouldUseDeviceSafeInsets then 0 else useDeviceInsets().top
    v2, u30 = React.useBinding(0)
    local createElement = React.createElement
    local v4 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(a1.viewWidth or UDim.new(1, 0), UDim.new(1, 0)),
    }
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        Active = false,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = 2,
        Position = UDim2.new(0, 0, 0, -top),
        Size = UDim2.new(1, 0, 0, a1.topBarHeight + top),
        BackgroundColor3 = v1.Theme.BackgroundDefault.Color,
        BorderColor3 = v1.Tokens.Color.Common.Shimmer.Color3,
        GroupTransparency = v2:map(function(a1) -- Line: 111
            return 1 - a1
        end),
    }
    local v7 = {}
    local topBarSlot = if not (top > 0) then
        a1.topBarSlot
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 0, 0, top),
                Size = UDim2.new(1, 0, 0, a1.topBarHeight),
            },
            {TopBarSlot = a1.topBarSlot}
        )
    v7.PeekViewTopBarInner = topBarSlot
    v5.PeekViewTopBar = createElement_2("CanvasGroup", v6, v7)
    v5.PeekViewContainer = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 0, 0, 0),
        },
        {
            PeekView = React.createElement(
                PeekView,
                {
                    hasScrim = true,
                    fullViewContentHeight = a1.fullViewContentHeight,
                    briefViewContentHeight = a1.briefViewContentHeight,
                    bottomDockedContainerHeight = a1.bottomDockedContainerHeight,
                    bottomDockedContainerContent = {PeekViewBottomBar = a1.bottomBarSlot},
                    mountAsFullView = a1.mountAsFullView,
                    mountAnimation = a1.mountAnimation,
                    viewStateChanged = v3,
                    briefToFullTransitionPercent = function(a1_2) -- Line: 90; upvalues: u30 (val), a1 (val)
                        u30(a1_2)

                        if a1.transitionPercentCallback then
                            a1.transitionPercentCallback(a1_2)
                        end
                    end,
                    hasSolidDragger = if not FFlagProfilePlatformNewProfileHeader then nil else a1.hasSolidDragger,
                    scrollingFrameRef = a1.scrollingFrameRef,
                },
                {
                    UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            Padding = UDim.new(0, 0),
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            VerticalAlignment = Enum.VerticalAlignment.Top,
                        }
                    ),
                    Content = a1.contentSlot,
                }
            ),
        }
    )

    return createElement("Frame", v4, v5)
end