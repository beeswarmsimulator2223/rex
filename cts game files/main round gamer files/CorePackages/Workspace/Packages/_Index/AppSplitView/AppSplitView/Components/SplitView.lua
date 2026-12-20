-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppSplitView.AppSplitView.Components.SplitView
-- Decompile time: 10.65 ms

local AppSplitView = script:FindFirstAncestor("AppSplitView")
local Parent = AppSplitView.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AppComposition = require(Parent.AppComposition)
local Signals = require(Parent.Signals)
local Display = require(Parent.Display)
local FFlagFixSplitPaneGamepadLayoutJitter = require(Parent.SharedFlags).FFlagFixSplitPaneGamepadLayoutJitter
local PaneResizer = require(AppSplitView.Components.PaneResizer)
local useSplitViewResize = require(AppSplitView.Hooks.useSplitViewResize)
local Enums = require(AppSplitView.Common.Enums)
local SignalsReact = require(Parent.SignalsReact)
local View = Foundation.View
local CompositionStyleSheet = AppComposition.CompositionStyleSheet
local CompositionTags = AppComposition.CompositionTags
local getRegionOverrides = AppComposition.getRegionOverrides
local RegionName = AppComposition.RegionName

local function getPlatformScale(a1) -- Line: 24; upvalues: Display (val)
    local v1 = Display.GetDisplayStore(a1)

    if v1.getPlatformScale then
        return (v1.getPlatformScale(a1))
    end

    return 1
end

local u48 = Signals.createComputed(function(a1)
    -- Line: 30
    -- upvalues: getRegionOverrides (val), RegionName (val), Display (val)
    local v1 = if not getRegionOverrides then
        nil
    else
        if not RegionName then nil else getRegionOverrides(RegionName.NavigationRegion)
    local widthScale = if not v1 then 0 else if not v1.widthScale then 0 else v1.widthScale
    local v2 = Display.GetDisplayStore(a1)

    return widthScale * (if not v2.getPlatformScale then 1 else v2.getPlatformScale(a1))
end)
local u51 = Signals.createComputed(function(a1)
    -- Line: 38
    -- upvalues: getRegionOverrides (val), RegionName (val), Display (val)
    local v1 = if not getRegionOverrides then
        nil
    else
        if not RegionName then nil else getRegionOverrides(RegionName.SupportRegion)
    local widthScale = if not v1 then 0 else if not v1.widthScale then 0 else v1.widthScale

    return Display.GetDisplayStore(a1).getViewportSize(a1).X * widthScale
end)
local u52 = {Transparency = 1}

return React.memo(function(a1)
    -- Line: 77
    -- upvalues: SignalsReact (val), u48 (val), u51 (val), Enums (val), useSplitViewResize (val), React (val)
    -- upvalues: CompositionTags (val), FFlagFixSplitPaneGamepadLayoutJitter (val), CompositionStyleSheet (val)
    -- upvalues: View (val), u52 (val), PaneResizer (val)
    -- types: a1: table
    local supportPosition, supportSize, v1
    local v2 = SignalsReact.useSignalState(u48)
    local v3 = SignalsReact.useSignalState(u51)
    local variant = a1.variant or Enums.SplitVariant.SplitRight
    local width = if not a1.navigationPane then
        0
    else
        if a1.navigationPane.width == nil then v2 else a1.navigationPane.width
    local width_2 = if not a1.supportPane then
        0
    else
        if a1.supportPane.width == nil then v3 else a1.supportPane.width
    local supportPaneMode = a1.supportPaneMode or Enums.SupportPaneMode.Normal
    local v4 = supportPaneMode == Enums.SupportPaneMode.Expanded
    local v5 = supportPaneMode == Enums.SupportPaneMode.Collapsed
    local v6 = supportPaneMode == Enums.SupportPaneMode.Collapsing
    local u64 = v4

    if not u64 then
        u64 = supportPaneMode == Enums.SupportPaneMode.Expanding
    end

    local v7 = not v4
    local v8 = false

    if a1.supportPane ~= nil then
        v8 = not u64 and not v5 and not v6
    end

    local v9 = v8

    if v9 then
        v9 = false

        if a1.supportPane ~= nil then
            v9 = false

            if a1.supportPane.resizable == Enums.PaneResizable.Horizontal then
                v9 = a1.onSupportPaneWidthChanged ~= nil
            end
        end
    end

    local v10 = false

    if a1.supportPane ~= nil then
        v10 = a1.supportPane.width ~= nil
    end

    local u140 = useSplitViewResize({
        navWidth = width,
        supportWidth = width_2,
        variant = variant,
        hasWidthOverride = v10,
        onSupportPaneWidthChanged = a1.onSupportPaneWidthChanged,
    })
    local useCallback = React.useCallback
    local v11 = {u64, u140.onSupportAbsoluteSizeChanged, a1.onSupportRegionRectChanged}
    local v12 = useCallback(
        function(a1_2) -- Line: 116; upvalues: u64 (val), u140 (val), a1 (val); types: a1_2: userdata
            if not u64 then
                u140.onSupportAbsoluteSizeChanged(a1_2)
            end

            if a1.onSupportRegionRectChanged then
                a1.onSupportRegionRectChanged(a1_2)
            end
        end,
        v11
    )
    local Root = if v4 then
        CompositionTags.ContentRegion.Root
    else
        v5 and CompositionTags.SupportRegion.Collapsed
            or CompositionTags.SupportRegion.Root

    if not v4 then
        supportPosition = u140.supportPosition
        supportSize = u140.supportSize

        if FFlagFixSplitPaneGamepadLayoutJitter
            and supportSize == nil
            and supportPaneMode == Enums.SupportPaneMode.Normal
            and width_2 > 0 then
            supportSize = UDim2.new(0, width_2, 1, 0)
        end
    else
        supportPosition = UDim2.fromScale(0, 0)
        supportSize = UDim2.fromScale(1, 1)
    end

    local v13 = a1.supportResizerAbovePane == true
    local v14 = if not v4 then if not v8 then 1 else if v9 then 1 else if v13 then 1 else 3 else 4
    local contentPosition = u140.contentPosition
    local contentSize = u140.contentSize
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v15 = {CompositionStyleSheet = React.createElement(CompositionStyleSheet)}
    v15.NavigationPane = if not a1.navigationPane then
        nil
    else
        React.createElement(
            View,
            {
                ZIndex = 1,
                tag = CompositionTags.NavigationRegion.Root,
                Size = UDim2.new(0, width, 1, 0),
                Interactable = v7,
                backgroundStyle = u52,
            },
            {Slot = a1.navigationPane.element}
        )
    local createElement_3 = React.createElement
    local v16 = {
        ZIndex = 1,
        tag = CompositionTags.ContentRegion.Root,
        Position = contentPosition,
        Size = contentSize,
        Interactable = v7,
        backgroundStyle = u52,
        onAbsoluteSizeChanged = a1.onContentRegionRectChanged,
        onAbsolutePositionChanged = a1.onContentRegionRectChanged,
    }
    v15.ContentPane = createElement_3(View, v16, a1.children)
    v15.SupportPane = if not a1.supportPane then
        nil
    else
        React.createElement(
            View,
            {
                tag = Root,
                Position = supportPosition,
                Size = supportSize,
                ZIndex = v14,
                backgroundStyle = u52,
                onAbsoluteSizeChanged = v12,
                onAbsolutePositionChanged = a1.onSupportRegionRectChanged,
            },
            {Slot = a1.supportPane.element}
        )

    if not v8 then
        v1 = nil
    else
        local createElement_5 = React.createElement
        v16 = {
            Name = "SupportResizer",
            interactive = v9,
            position = u140.resizerPosition,
            hitWidth = u140.resizerHitWidth,
        }
        v16.ZIndex = if v9 then 3 else if not v13 then 2 else 3
        v16.onDrag = if not v9 then nil else u140.onResizerDrag
        v16.onDragEnd = if not v9 then nil else u140.onResizerDragEnd
        v1 = createElement_5(PaneResizer, v16)
    end

    v15.SupportResizer = v1

    return createElement(Fragment, nil, v15)
end)