-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.ScrollView.ScrollView
-- Decompile time: 3.73 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ScrollingFrame = require(script.Parent.ScrollingFrame)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useDefaultTags = require(Foundation.Utility.useDefaultTags)
local withDefaults = require(Foundation.Utility.withDefaults)
local useStyleTags = require(Foundation.Providers.Style.useStyleTags)
local Visibility = require(Foundation.Enums.Visibility)
local ControlState = require(Foundation.Enums.ControlState)
local u43 = {
    AutoLocalize = false,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    isDisabled = false,
    testId = "--foundation-scroll-view",
}
u43.layout = {SortOrder = Enum.SortOrder.LayoutOrder}
u43.scroll = {scrollBarVisibility = Visibility.Auto}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 75
        -- upvalues: withDefaults (val), u43 (val), useDefaultTags (val), useStyleTags (val), React (val)
        -- upvalues: ControlState (val), View (val), ScrollingFrame (val)
        local children_3
        local u5 = withDefaults(a1, u43)
        local v1 = useStyleTags((useDefaultTags(u5.tag, "gui-object-defaults")))
        local v2, u18 = React.useState(ControlState.Initialize)
        local v3 = table.clone(u5)

        function v3.onStateChanged(a1) -- Line: 87; upvalues: u18 (val), u5 (val)
            u18(a1)

            if u5.onStateChanged ~= nil then
                u5.onStateChanged(a1)
            end
        end

        v3.stateLayer = if u5.onStateChanged then
            u5.stateLayer
        else
            if not u5.onActivated then {affordance = "None"} else u5.stateLayer
        v3.selection = {Selectable = false}
        v3.ref = a2
        v3[React.Tag] = v1
        v3.scroll = nil
        v3.layout = nil
        local v4 = {
            ListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = u5.layout.FillDirection,
                    ItemLineAlignment = u5.layout.ItemLineAlignment,
                    HorizontalAlignment = u5.layout.HorizontalAlignment,
                    HorizontalFlex = u5.layout.HorizontalFlex,
                    VerticalAlignment = u5.layout.VerticalAlignment,
                    VerticalFlex = u5.layout.VerticalFlex,
                    Padding = u5.layout.Padding,
                    SortOrder = u5.layout.SortOrder,
                    Wraps = u5.layout.Wraps,
                }
            ),
        }

        if not u5.children
            or typeof(u5.children) ~= "table"
            or u5.layout == nil
            or u5.layout.FillDirection == nil then
            children_3 = u5.children
        else
            for i, j in u5.children do
                v4[i] = j
            end
        end

        return React.createElement(
            View,
            v3,
            {
                ScrollingFrame = React.createElement(
                    ScrollingFrame,
                    {
                        ClipsDescendants = false,
                        controlState = v2,
                        selection = u5.selection,
                        scrollBarVisibility = u5.scroll.scrollBarVisibility,
                        onCanvasPositionChanged = u5.onCanvasPositionChanged,
                        onAbsoluteCanvasSizeChanged = u5.onAbsoluteCanvasSizeChanged,
                        onAbsoluteWindowSizeChanged = u5.onAbsoluteWindowSizeChanged,
                        AutomaticSize = u5.scroll.AutomaticSize,
                        AutomaticCanvasSize = u5.scroll.AutomaticCanvasSize,
                        CanvasSize = u5.scroll.CanvasSize,
                        ScrollingDirection = u5.scroll.ScrollingDirection,
                        ScrollingEnabled = u5.scroll.ScrollingEnabled,
                        VerticalScrollBarInset = u5.scroll.VerticalScrollBarInset,
                        HorizontalScrollBarInset = u5.scroll.HorizontalScrollBarInset,
                        ref = u5.scrollingFrameRef,
                    },
                    children_3
                ),
            }
        )
    end)
)