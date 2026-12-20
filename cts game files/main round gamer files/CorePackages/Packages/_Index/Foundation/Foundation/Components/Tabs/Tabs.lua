-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Tabs.Tabs
-- Decompile time: 11.02 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local FillBehavior = require(Foundation.Enums.FillBehavior)
local Flags = require(Foundation.Utility.Flags)
local InputSize = require(Foundation.Enums.InputSize)
local OverflowScrollContainer = require(Foundation.Components.OverflowScrollContainer)
local TabItem = require(script.Parent.TabItem)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local useAnimatedHighlight = require(Foundation.Utility.useAnimatedHighlight)
local u58 = {
    testId = "--foundation-tabs",
    ZIndex = 1,
    fillBehavior = FillBehavior.Fill,
    size = InputSize.Medium,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 45
        -- upvalues: useTokens (val), withDefaults (val), u58 (val), React (val), Dash (val), FillBehavior (val)
        -- upvalues: useAnimatedHighlight (val), View (val), withCommonProps (val), OverflowScrollContainer (val)
        -- upvalues: Flags (val), InputSize (val), TabItem (val)
        local v1
        local u3 = useTokens()
        local u7 = withDefaults(a1, u58)
        local v2, u21 = React.useState(
            u7.defaultActiveTabId or Dash.get(
                u7,
                {1, "id"}
            )
        )
        local useCallback = React.useCallback
        local v3 = {u7.onActivated}
        local u28 = useCallback(
            function(a1) -- Line: 52; upvalues: u7 (val), u21 (val)
                if u7.onActivated then
                    u7.onActivated(a1)
                end

                u21(a1)
            end,
            v3
        )
        local v4 = u7.fillBehavior == FillBehavior.Fill
        local u37 = u7.activeTabId or v2
        local v5 = Dash.find(
            u7.tabs,
            function(a1) -- Line: 61; upvalues: u37 (val)
                return a1.id == u37
            end
        )
        local v6 = React.useRef(nil)
        local v7, u51 = React.useBinding(0)
        local v8 = React.useCallback(
            function(a1) -- Line: 68; upvalues: u51 (val); types: a1: userdata
                u51(a1.AbsoluteSize.X)
            end,
            {}
        )
        local u60 = React.useRef({})
        local useMemo = React.useMemo
        local v9 = {u7.tabs}
        local u66 = useMemo(
            function() -- Line: 74; upvalues: u60 (val), u7 (val), React (upval)
                local current = u60.current

                for i, j in u7.tabs do
                    if j.ref then
                        current[j.id] = j.ref
                    elseif not current[j.id] then
                        current[j.id] = (React.createRef())
                    end
                end

                return current
            end,
            v9
        )
        local v10 = useAnimatedHighlight(u37, a2 or v6, u66, u7.size, u7.fillBehavior)
        local highlightPosition = v10.highlightPosition
        local highlightWidth = v10.highlightWidth
        local activeItemHeight = v10.activeItemHeight
        local size = u7.size
        local createElement = React.createElement
        local v11 = withCommonProps(
            u7,
            {
                tag = "auto-y no-clip",
                Size = UDim2.fromScale(1, 0),
                sizeConstraint = if v4 then
                    nil
                else
                    {
                        MaxSize = v7:map(function(a1) -- Line: 105; types: a1: number
                            return Vector2.new(a1, (1 / 0))
                        end),
                    },
            }
        )
        local v12 = {}
        local createElement_2 = React.createElement
        local v13 = {tag = "col auto-y", ref = a2 or v6, Size = UDim2.fromScale(1, 0)}
        local v14 = {}
        local createElement_3 = React.createElement
        local v15 = {LayoutOrder = 1, tag = "auto-y", Size = UDim2.fromScale(1, 0)}
        v15.testId = ("%*--wrapper"):format(u7.testId)
        local v16 = {}
        local createElement_4 = React.createElement
        local v17 = {LayoutOrder = 1, size = u7.size, scrimBottomInset = u3.Stroke.Thick}
        v17.testId = ("%*--scroll-container"):format(u7.testId)
        local v18 = {}
        local createElement_5 = React.createElement
        local v19 = {onAbsoluteSizeChanged = v8}

        if not Flags.FoundationFixTabsFitGap then
            v1 = {["row flex-y-fill auto-xy"] = true}
            local v20 = not v4

            if v20 then
                v20 = true

                if size ~= InputSize.Small then
                    v20 = size == InputSize.XSmall
                end
            end

            v1["gap-large"] = v20
        else
            v1 = "row flex-y-fill auto-xy"
        end

        v19.tag = v1
        v19.Size = if not v4 then nil else UDim2.fromScale(1, 0)
        v19.testId = ("%*--list"):format(u7.testId)
        v18.TabList = createElement_5(
            View,
            v19,
            Dash.map(
                u7.tabs,
                function(a1, a2)
                    -- Line: 143
                    -- upvalues: React (upval), TabItem (upval), u37 (val), u28 (val), u7 (val), u66 (val)
                    return React.createElement(
                        TabItem,
                        {
                            id = a1.id,
                            text = a1.text,
                            indicator = a1.indicator,
                            key = tostring(a1.id),
                            icon = a1.icon,
                            leading = a1.leading,
                            trailing = a1.trailing,
                            isActive = a1.id == u37,
                            onActivated = u28,
                            LayoutOrder = a2,
                            fillBehavior = u7.fillBehavior,
                            size = u7.size,
                            isDisabled = a1.isDisabled,
                            testId = ("%*--item-%*"):format(u7.testId, a1.id),
                            ref = u66[a1.id],
                        }
                    )
                end
            )
        )
        v16.ScrollContainer = createElement_4(OverflowScrollContainer, v17, v18)
        v16.Border = React.createElement(
            View,
            {
                LayoutOrder = 2,
                AnchorPoint = Vector2.new(0, 1),
                Size = UDim2.new(1, 0, 0, u3.Stroke.Thick),
                Position = UDim2.fromScale(0, 1),
                backgroundStyle = u3.Color.Stroke.Default,
                testId = ("%*--border"):format(u7.testId),
            }
        )
        v14.Wrapper = createElement_3(View, v15, v16)
        v14.Content = if not v5 or not v5.content then
            nil
        else
            React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "auto-y",
                    Size = UDim2.fromScale(1, 0),
                    testId = ("%*--content"):format(u7.testId),
                },
                v5.content
            )
        v12.Tabs = createElement_2(View, v13, v14)
        v12.AnimatedBorder = React.createElement(
            View,
            {
                LayoutOrder = 0,
                ZIndex = u7.ZIndex + 1,
                Size = highlightWidth:map(function(a1) -- Line: 185; upvalues: u3 (val)
                    return UDim2.fromOffset(a1, u3.Stroke.Thick)
                end),
                AnchorPoint = Vector2.new(0, 1),
                Position = React.joinBindings({highlightPosition, activeItemHeight}):map(function(a1) -- Line: 189
                    return UDim2.fromOffset(a1[1], a1[2])
                end),
                backgroundStyle = u3.Color.System.Contrast,
                testId = ("%*--animated-border"):format(u7.testId),
            }
        )

        return createElement(View, v11, v12)
    end)
)