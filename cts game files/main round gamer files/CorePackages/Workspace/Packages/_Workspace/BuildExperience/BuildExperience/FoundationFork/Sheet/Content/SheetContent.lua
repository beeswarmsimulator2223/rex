-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.Sheet.Content.SheetContent
-- Decompile time: 7.17 ms

local Foundation = game:GetService("CorePackages").Packages._Index.Foundation.Foundation
local Parent = Foundation.Parent
local React = require(Parent.React)
local useTokens = require(Foundation.Providers.Style.useTokens)
local Constants = require(Foundation.Constants)
local Sheet = script:FindFirstAncestor("Sheet")
local SheetContext = require(Sheet.SheetContext)
local SheetType = require(Sheet.SheetType)
local ScrollView = require(Foundation.Components.ScrollView)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local isScrollingFrameOverflowingY = require(Foundation.Utility.isScrollingFrameOverflowingY)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 22
        -- upvalues: useTokens (val), React (val), SheetContext (val), isScrollingFrameOverflowingY (val)
        -- upvalues: SheetType (val), ScrollView (val), View (val), Constants (val)
        local u3 = useTokens()
        local v1 = React.useContext(SheetContext)
        local innerScrollingEnabled = v1.innerScrollingEnabled
        local setInnerScrollY = v1.setInnerScrollY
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

        local v2, u34 = React.useBinding(false)
        local v3 = {setHasActionsDivider, setInnerScrollY}
        local v4 = React.useCallback(
            function(a1)
                -- Line: 50
                -- upvalues: setInnerScrollY (val), isScrollingFrameOverflowingY (upval), setHasActionsDivider (val)
                -- upvalues: u34 (val)
                -- types: a1: userdata
                setInnerScrollY(a1.CanvasPosition.Y)

                local v1 = isScrollingFrameOverflowingY(a1, 1)
                setHasActionsDivider(v1)
                u34(v1)
            end,
            v3
        )
        local v5, u48 = React.useBinding(0)
        local v6 = React.useCallback(
            function(a1) -- Line: 60; upvalues: u48 (val); types: a1: userdata
                u48(a1.AbsoluteSize.Y)
            end,
            {}
        )
        local u58 = sheetType == SheetType.Bottom
        local Selectable = if a1.Selectable ~= nil then a1.Selectable else true
        local v7 = if not v2 then
            nil
        else
            v2:map(function(a1) -- Line: 68; upvalues: Selectable (val); types: a1: boolean
                return Selectable and a1
            end)
        local createElement = React.createElement
        local v8 = {ZIndex = 1, tag = "fill size-full-0 auto-y", scrollingFrameRef = a1.scrollingFrameRef}
        v8.selection = {
            Selectable = v7,
            NextSelectionUp = a1.NextSelectionUp,
            NextSelectionDown = a1.NextSelectionDown,
            NextSelectionLeft = a1.NextSelectionLeft,
            NextSelectionRight = a1.NextSelectionRight,
        }
        local v9 = {
            ScrollingEnabled = innerScrollingEnabled,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
        }
        local v10 = if not sheetContentHeight then
            UDim2.fromScale(1, 0)
        else
            v5:map(function(a1) -- Line: 89; types: a1: number
                return UDim2.new(1, 0, 0, a1)
            end)
        v9.CanvasSize = v10
        v9.ScrollingDirection = Enum.ScrollingDirection.Y
        v8.scroll = v9
        v8.Size = if not sheetContentHeight then nil else UDim2.fromScale(1, 1)
        v9 = {
            top = hasHeader:map(function(a1)
                -- Line: 97
                -- upvalues: hasFullBleed (val), u58 (val), u3 (val)
                -- types: a1: boolean
                if not a1 and not hasFullBleed then
                    return (UDim.new(0, if not u58 then u3.Margin.Small else u3.Padding.Small))
                end

                return (UDim.new(0, 0))
            end),
        }
        v10 = if not u58 then
            UDim.new(0, u3.Padding.Small)
        else
            actionsHeight:map(function(a1) -- Line: 103; upvalues: bottomPadding (val), u3 (val); types: a1: number
                return UDim.new(0, a1 + bottomPadding + u3.Margin.Small)
            end)
        v9.bottom = v10
        v9.left = UDim.new(0, u3.Padding.Small)
        v9.right = UDim.new(0, u3.Padding.Small)
        v8.padding = v9
        v8.ClipsDescendants = if not u58 then true else hasHeader

        function v8.onCanvasPositionChanged(a1) -- Line: 111; upvalues: setInnerScrollY (val); types: a1: userdata
            setInnerScrollY(a1.CanvasPosition.Y)
        end

        v8.onAbsoluteCanvasSizeChanged = v4
        v8.onAbsoluteWindowSizeChanged = v4
        v8.testId = ("%*--content"):format(testId)
        v8.ref = a2

        return createElement(
            ScrollView,
            v8,
            React.createElement(
                View,
                {
                    tag = "col align-x-center gap-medium size-full-0 auto-y padding-x-medium",
                    onAbsoluteSizeChanged = v6,
                },
                {
                    FullBleedSpacer = if not hasFullBleed or not fullBleedHeight then
                        nil
                    else
                        React.createElement(
                            View,
                            {
                                Size = fullBleedHeight:map(function(a1) -- Line: 126; types: a1: number
                                    return UDim2.new(1, 0, 0, (math.max(0, a1)))
                                end),
                                LayoutOrder = Constants.MIN_LAYOUT_ORDER,
                                testId = ("%*--content--full-bleed-spacer"):format(testId),
                            }
                        ),
                    Children = React.createElement(React.Fragment, nil, a1.children),
                }
            )
        )
    end)
)