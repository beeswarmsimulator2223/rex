-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppPageShell.AppPageShell.PageWholeContent
-- Decompile time: 5.68 ms

local AppPageShell = script:FindFirstAncestor("AppPageShell")
local Parent = AppPageShell.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useAnimateScrollViewToSelection = require(Parent.AppBlox).useAnimateScrollViewToSelection
local useLastInputMode = require(Parent.FocusNavigationUtils).useLastInputMode
local CollectionLayoutStoreProvider = require(Parent.CollectionViews).CollectionLayoutStoreProvider

require(AppPageShell.PageTypes)
require(AppPageShell.createPageScrollStore)

local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local SharedFlags = require(Parent.SharedFlags)
local FFlagSduiPageCanvasCollectionLayout = SharedFlags.FFlagSduiPageCanvasCollectionLayout
local isSubjectToDesktopPolicies = SharedFlags.isSubjectToDesktopPolicies

return React.memo(function(a1)
    -- Line: 54
    -- upvalues: FFlagSduiPageCanvasCollectionLayout (val), React (val), useAnimateScrollViewToSelection (val)
    -- upvalues: useLastInputMode (val), useTokens (val), isSubjectToDesktopPolicies (val), View (val)
    -- upvalues: CollectionLayoutStoreProvider (val)
    -- types: a1: table
    local v1, v2
    local scrollStore = a1.scrollStore
    local slots = a1.slots
    local contentTopPadding = a1.contentTopPadding
    local contentBottomPadding = a1.contentBottomPadding
    local chromeDisplacement = a1.chromeDisplacement
    local scrollingFrameRef = a1.scrollingFrameRef
    local v3 = nil
    local v4 = nil

    if FFlagSduiPageCanvasCollectionLayout then
        v2, v1 = React.useState(nil)
        v3 = v2
        v4 = v1
    end

    useAnimateScrollViewToSelection(scrollingFrameRef, 0.4)

    v2 = useLastInputMode() ~= "Cursor"
    v1 = useTokens()
    local v5 = if not isSubjectToDesktopPolicies() then 0 else 4
    local v6 = {scrollStore, scrollingFrameRef}
    local v7 = React.useCallback(
        function(a1) -- Line: 75; upvalues: scrollStore (val), scrollingFrameRef (val); types: a1: userdata?
            scrollStore.setScrollingFrame(a1)

            scrollingFrameRef.current = a1
        end,
        v6
    )
    local v8 = {slots}
    local v9 = React.useMemo(
        function() -- Line: 82; upvalues: slots (val)
            if slots == nil then
                return nil
            end

            local v1 = {}

            for i, j in slots do
                v1[("Content%*"):format(i)] = j
            end

            return v1
        end,
        v8
    )
    local v10 = {chromeDisplacement, contentTopPadding}
    v6 = React.useMemo(
        function() -- Line: 93; upvalues: chromeDisplacement (val), contentTopPadding (val)
            if chromeDisplacement == nil then
                return UDim2.new(1, 0, 0, contentTopPadding or 0)
            end

            return chromeDisplacement:map(function(a1)
                -- Line: 97
                -- upvalues: contentTopPadding (upval)
                -- types: a1: number
                return UDim2.new(1, 0, 0, (contentTopPadding or 0) + a1)
            end)
        end,
        v10
    )
    v8 = {
        TopSpacer = if not contentTopPadding then
            if chromeDisplacement == nil then
                nil
            else
                React.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = 1, Size = v6}
                )
        else
            if contentTopPadding > 0 then
                React.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = 1, Size = v6}
                )
            else
                if chromeDisplacement == nil then
                    nil
                else
                    React.createElement(
                        "Frame",
                        {BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = 1, Size = v6}
                    ),
        Content = React.createElement(
            View,
            {tag = "col size-full-0 auto-y", LayoutOrder = 2},
            v9
        ),
    }
    v8.BottomSpacer = if not contentBottomPadding or not (contentBottomPadding > 0) then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = 3,
                Size = UDim2.new(1, 0, 0, contentBottomPadding),
            }
        )

    if FFlagSduiPageCanvasCollectionLayout then
        v8 = React.createElement(
            CollectionLayoutStoreProvider,
            {container = v3},
            v8
        )
    end

    v10 = {
        Canvas = React.createElement(
            View,
            {
                tag = ("col size-full-0 auto-y %*"):format(a1.tag or ""),
                ref = if not FFlagSduiPageCanvasCollectionLayout then nil else v4,
            },
            v8
        ),
    }
    local createElement_5 = React.createElement
    local v11 = {}
    local size = a1.size or UDim2.fromScale(1, 1)
    v11.Size = size
    v11.LayoutOrder = a1.layoutOrder
    v11.ZIndex = a1.zIndex
    v11.AutoLocalize = false
    v11.BackgroundTransparency = 1
    v11.BorderSizePixel = 0
    v11.AutomaticCanvasSize = Enum.AutomaticSize.Y
    v11.CanvasSize = UDim2.new(1, 0, 0, 0)
    v11.ScrollingDirection = Enum.ScrollingDirection.Y
    v11.ScrollingEnabled = not v2
    v11.Selectable = false
    v11.ClipsDescendants = true
    v11.ScrollBarThickness = v5
    v11.ScrollBarImageColor3 = v1.Color.Shift.Shift_400.Color3
    v11.ScrollBarImageTransparency = 0
    v11.ElasticBehavior = Enum.ElasticBehavior.Always
    v11[React.Change.CanvasPosition] = scrollStore.setCanvasPositionFromScrollingFrame
    v11[React.Change.AbsoluteCanvasSize] = scrollStore.setExtentsFromScrollingFrame
    v11[React.Change.AbsoluteWindowSize] = scrollStore.setExtentsFromScrollingFrame
    v11.ref = v7

    return createElement_5(
        "ScrollingFrame",
        v11,
        {
            FlexItem = if a1.flexMode == nil then
                nil
            else
                React.createElement(
                    "UIFlexItem",
                    {FlexMode = a1.flexMode}
                ),
            Canvas = v10.Canvas,
        }
    )
end)