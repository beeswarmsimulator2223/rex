-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Sheet.Content.SheetContent
-- Decompile time: 15.29 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local useTokens = require(Foundation.Providers.Style.useTokens)
local Constants = require(Foundation.Constants)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local Sheet = script:FindFirstAncestor("Sheet")
local SheetContext = require(Sheet.SheetContext)
local SheetType = require(Sheet.SheetType)
local Flags = require(Foundation.Utility.Flags)
local ScrollView = require(Foundation.Components.ScrollView)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local devAssert = require(Foundation.Utility.devAssert)
local isScrollingFrameOverflowingY = require(Foundation.Utility.isScrollingFrameOverflowingY)
local useComposedRef = ReactUtils.useComposedRef

local function getMaxCanvasPositionY(a1) -- Line: 26; types: a1: userdata
    return (math.max(0, a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y))
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 43
        -- upvalues: useTokens (val), React (val), SheetContext (val), devAssert (val)
        -- upvalues: isScrollingFrameOverflowingY (val), SheetType (val), View (val), StateLayerAffordance (val)
        -- upvalues: Dash (val), useComposedRef (val), Flags (val), Constants (val), ScrollView (val)
        local u3 = useTokens()
        local v1 = React.useContext(SheetContext)
        local innerScrollingEnabled = v1.innerScrollingEnabled
        local setInnerScrollY = v1.setInnerScrollY
        local innerScrollingRef = v1.innerScrollingRef
        local actionsHeight = v1.actionsHeight
        local sheetContentHeight = v1.sheetContentHeight
        local setHasActionsDivider = v1.setHasActionsDivider
        local bottomPadding = v1.bottomPadding
        local hasHeader = v1.hasHeader
        local hasFullBleed = v1.hasFullBleed
        local fullBleedHeight = v1.fullBleedHeight
        local sheetType = v1.sheetType
        local testId = v1.testId

        assert(innerScrollingEnabled and setInnerScrollY and actionsHeight and setHasActionsDivider and bottomPadding and hasHeader and testId, "SheetContent must be used within a Sheet")

        local u34 = a1.isReversed == true
        local contentRevealOffset = if not u34 then nil else v1.contentRevealOffset

        devAssert(not (u34 and hasFullBleed), "Sheet.Content with isReversed=true is unsupported when used with Sheet.FullBleed")

        local setIsContentReversed = v1.setIsContentReversed
        local v2 = {u34, setIsContentReversed}

        React.useLayoutEffect(
            function() -- Line: 77; upvalues: u34 (val), setIsContentReversed (val)
                if u34 and setIsContentReversed then
                    setIsContentReversed(true)
                    return function() -- Line: 82; upvalues: setIsContentReversed (upval)
                        setIsContentReversed(false)
                    end
                end

                return nil
            end,
            v2
        )

        local v3, u62 = React.useBinding(false)
        local u66 = React.useRef(true)
        local v4, u71 = React.useBinding(0)
        local v5 = {u34, setHasActionsDivider, setInnerScrollY}
        local v6 = React.useCallback(
            function(a1)
                -- Line: 91
                -- upvalues: u34 (val), u66 (val), setInnerScrollY (val), isScrollingFrameOverflowingY (upval)
                -- upvalues: u71 (val), setHasActionsDivider (val), u62 (val)
                -- types: a1: userdata
                if u34 and u66.current then
                    a1.CanvasPosition = Vector2.new(0, (math.max(0, a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y)))
                end

                setInnerScrollY(a1.CanvasPosition.Y)

                local v1 = isScrollingFrameOverflowingY(a1, 1)

                if not u34 then
                    setHasActionsDivider(v1)
                else
                    u71(a1.AbsoluteWindowSize.Y)
                    setHasActionsDivider(1 < (math.max(0, a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y)) - a1.CanvasPosition.Y)
                end

                u62(v1)
            end,
            v5
        )
        local v7, u90 = React.useBinding(0)
        local v8 = React.useCallback(
            function(a1) -- Line: 109; upvalues: u90 (val); types: a1: userdata
                u90(a1.AbsoluteSize.Y)
            end,
            {}
        )
        local v9 = if not contentRevealOffset then
            nil
        else
            contentRevealOffset:map(function(a1) -- Line: 117; types: a1: number
                return UDim2.fromOffset(0, a1)
            end)
        local v10 = if not contentRevealOffset then
            if not u34 then
                nil
            else
                v4:map(function(a1) -- Line: 126; types: a1: number
                    return UDim2.new(1, 0, 0, a1)
                end)
        else
            React.joinBindings({windowSizeY = v4, revealOffset = contentRevealOffset}):map(function(a1)
                -- Line: 123
                -- types: a1: table
                return UDim2.new(1, 0, 0, (math.max(0, a1.windowSizeY - a1.revealOffset)))
            end)
        local u126 = sheetType == SheetType.Bottom
        local v11 = if not a1.isContentFullBleed then
            UDim.new(0, u3.Padding.Small)
        else
            nil
        local v12 = false

        if sheetType == SheetType.Side then
            v12 = not a1.isContentFullBleed
        end

        local Selectable = if a1.Selectable ~= nil then a1.Selectable else true
        local v13 = if not v3 then
            nil
        else
            v3:map(function(a1) -- Line: 138; upvalues: Selectable (val); types: a1: boolean
                return Selectable and a1
            end)
        local v14 = React.createElement(
            "Folder",
            nil,
            {
                ContentInteractionSink = if not v1.isVerticalSheetGesture then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            Selectable = false,
                            ZIndex = 2,
                            Size = UDim2.fromScale(1, 1),
                            testId = ("%*--content--interaction-sink"):format(testId),
                            stateLayer = {affordance = StateLayerAffordance.None},
                            onActivated = Dash.noop,
                        }
                    ),
            }
        )
        local v15 = useComposedRef(innerScrollingRef, a1.scrollingFrameRef)
        local createElement_3 = React.createElement
        local v16 = {onAbsoluteSizeChanged = v8, Position = v9, Size = v10}
        v16.padding = if not Flags.FoundationSideSheetInternalDrawer or not v12 then
            nil
        else
            {
                left = UDim.new(0, u3.Padding.Medium),
                right = UDim.new(0, u3.Padding.Medium + u3.Padding.Small),
            }
        v16.tag = {
            ["col align-x-center gap-medium size-full-0 auto-y"] = true,
            ["padding-x-medium"] = if not Flags.FoundationSideSheetInternalDrawer then
                not a1.isContentFullBleed
            else
                not a1.isContentFullBleed and not v12,
            ["align-y-bottom"] = u34,
        }
        local v17 = createElement_3(
            View,
            v16,
            {
                FullBleedSpacer = if not hasFullBleed or not fullBleedHeight then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            Size = fullBleedHeight:map(function(a1) -- Line: 190; types: a1: number
                                return UDim2.new(1, 0, 0, (math.max(0, a1)))
                            end),
                            LayoutOrder = Constants.MIN_LAYOUT_ORDER,
                            testId = ("%*--content--full-bleed-spacer"):format(testId),
                        }
                    ),
                Children = React.createElement(React.Fragment, nil, a1.children),
                ContentInteractionSinkContainer = v14,
            }
        )
        local createElement_5 = React.createElement
        local v18 = {ZIndex = 1, scrollingFrameRef = v15}
        v18.selection = {
            Selectable = v13,
            NextSelectionUp = a1.NextSelectionUp,
            NextSelectionDown = a1.NextSelectionDown,
            NextSelectionLeft = a1.NextSelectionLeft,
            NextSelectionRight = a1.NextSelectionRight,
        }
        local v19 = {
            ScrollingEnabled = innerScrollingEnabled,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
        }
        local v20 = if not sheetContentHeight then
            UDim2.fromScale(1, 0)
        else
            v7:map(function(a1) -- Line: 215; types: a1: number
                return UDim2.new(1, 0, 0, a1)
            end)
        v19.CanvasSize = v20
        v19.ScrollingDirection = Enum.ScrollingDirection.Y
        v18.scroll = v19
        v18.Size = if not sheetContentHeight then nil else UDim2.fromScale(1, 1)
        v18.Position = if not contentRevealOffset then
            nil
        else
            contentRevealOffset:map(function(a1) -- Line: 223; types: a1: number
                return UDim2.fromOffset(0, -a1)
            end)
        v19 = {
            top = hasHeader:map(function(a1)
                -- Line: 228
                -- upvalues: hasFullBleed (val), u126 (val), u3 (val)
                -- types: a1: boolean
                if not a1 and not hasFullBleed then
                    return (UDim.new(0, if not u126 then u3.Margin.Small else u3.Padding.Small))
                end

                return (UDim.new(0, 0))
            end),
        }
        v20 = if not u126 then
            UDim.new(0, u3.Padding.Small)
        else
            actionsHeight:map(function(a1) -- Line: 234; upvalues: bottomPadding (val), u3 (val); types: a1: number
                return UDim.new(0, a1 + bottomPadding + u3.Margin.Small)
            end)
        v19.bottom = v20
        v19.left = v11
        v19.right = if not Flags.FoundationSideSheetInternalDrawer then
            v11
        else
            if not v12 then v11 else nil
        v18.padding = v19
        v18.ClipsDescendants = if not u126 then true else hasHeader

        function v18.onCanvasPositionChanged(a1)
            -- Line: 242
            -- upvalues: u34 (val), u66 (val), setHasActionsDivider (val), setInnerScrollY (val)
            -- types: a1: userdata
            if u34 then
                u66.current = (math.max(0, a1.AbsoluteCanvasSize.Y - a1.AbsoluteWindowSize.Y))
                    - a1.CanvasPosition.Y
                    <= 1
                setHasActionsDivider(not u66.current)
            end

            setInnerScrollY(a1.CanvasPosition.Y)
        end

        v18.onAbsoluteCanvasSizeChanged = v6
        v18.onAbsoluteWindowSizeChanged = v6
        v18.testId = ("%*--content"):format(testId)
        v18.tag = if not contentRevealOffset then "fill size-full-0 auto-y" else "size-full"
        v18.ref = a2
        local v21 = createElement_5(ScrollView, v18, v17)

        if contentRevealOffset then
            return React.createElement(
                View,
                {
                    ClipsDescendants = true,
                    ZIndex = 1,
                    tag = "fill size-full-0",
                    testId = ("%*--content--viewport"):format(testId),
                },
                {ScrollView = v21}
            )
        end

        return v21
    end)
)