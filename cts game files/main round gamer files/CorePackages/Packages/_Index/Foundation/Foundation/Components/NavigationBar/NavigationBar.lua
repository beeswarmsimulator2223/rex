-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationBar.NavigationBar
-- Decompile time: 7.31 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local Divider = require(Foundation.Components.Divider)
local NavigationBarActiveIndicator = require(script.Parent.NavigationBarActiveIndicator)
local NavigationBarTab = require(script.Parent.NavigationBarTab)
local Orientation = require(Foundation.Enums.Orientation)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useNavigationBarVariants = require(script.Parent.useNavigationBarVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u60 = {
    isDocked = true,
    hasLabels = true,
    testId = "--foundation-navigation-bar",
    orientation = Orientation.Horizontal,
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 45
        -- upvalues: withDefaults (val), u60 (val), React (val), Dash (val), useTokens (val)
        -- upvalues: useNavigationBarVariants (val), Orientation (val), NavigationBarActiveIndicator (val)
        -- upvalues: NavigationBarTab (val), View (val), StateLayerAffordance (val), withCommonProps (val)
        -- upvalues: Divider (val)
        local u5 = withDefaults(a1, u60)
        local v1, u19 = React.useState(
            u5.defaultActiveItemId or Dash.get(
                u5.items,
                {1, "id"}
            )
        )
        local activeItemId = if u5.activeItemId == nil then v1 else u5.activeItemId
        local useCallback = React.useCallback
        local v2 = {u5.onActivated}
        local u31 = useCallback(
            function(a1) -- Line: 51; upvalues: u19 (val), u5 (val)
                u19(a1)

                if u5.onActivated then
                    u5.onActivated(a1)
                end
            end,
            v2
        )
        local v3 = useTokens()
        local Size_200 = v3.Size.Size_200
        local orientation = u5.orientation
        local v4 = useNavigationBarVariants(v3, orientation, u5.isDocked, u5.hasLabels)
        local v5 = orientation == Orientation.Vertical
        local u51 = not u5.isDocked or v5
        local hasLabels = u5.hasLabels

        if hasLabels then
            hasLabels = not v5
        end

        local v6 = React.useRef(nil)
        local v7 = React.useRef(nil)
        local u65 = React.useRef({})
        local useMemo = React.useMemo
        local v8 = {u5.items}
        local u72 = useMemo(
            function() -- Line: 68; upvalues: u65 (val), u5 (val), React (upval)
                local current = u65.current

                for i, j in u5.items do
                    if not current[j.id] then
                        current[j.id] = (React.createRef())
                    end
                end

                return current
            end,
            v8
        )
        local v9 = Dash.some(
            u5.items,
            function(a1) -- Line: 78; upvalues: activeItemId (val)
                return a1.id == activeItemId
            end
        )
        local v10 = React.createElement(
            NavigationBarActiveIndicator,
            {
                activeItemId = activeItemId,
                isVisible = v9,
                isCapsule = u51,
                orientation = orientation,
                containerRef = if not u51 then a2 or v6 else v7,
                tabRefs = u72,
                items = u5.items,
                hasLabels = hasLabels,
                testId = ("%*--active-indicator"):format(u5.testId),
            }
        )
        local v11 = Dash.map(
            u5.items,
            function(a1, a2)
                -- Line: 96
                -- upvalues: React (upval), NavigationBarTab (upval), activeItemId (val), hasLabels (val), u51 (val)
                -- upvalues: orientation (val), u31 (val), u72 (val), u5 (val)
                return React.createElement(
                    NavigationBarTab,
                    {
                        key = tostring(a1.id),
                        item = a1,
                        isActive = a1.id == activeItemId,
                        hasLabel = hasLabels,
                        isCapsule = u51,
                        orientation = orientation,
                        onActivated = u31,
                        LayoutOrder = a2,
                        ref = u72[a1.id],
                        testId = ("%*--item-%*"):format(u5.testId, a1.id),
                    }
                )
            end
        )

        if not u51 then
            return React.createElement(
                View,
                withCommonProps(
                    u5,
                    {
                        tag = v4.container.tag,
                        backgroundStyle = v4.container.backgroundStyle,
                        onActivated = Dash.noop,
                        stateLayer = {affordance = StateLayerAffordance.None},
                        selection = {Selectable = false},
                        ref = a2 or v6,
                    }
                ),
                {
                    ActiveIndicator = v10,
                    Divider = React.createElement(
                        Divider,
                        {testId = ("%*--divider"):format(u5.testId)}
                    ),
                    Tabs = React.createElement(
                        View,
                        {
                            ZIndex = 2,
                            tag = v4.tabs.tag,
                            sizeConstraint = v4.tabs.sizeConstraint,
                            testId = ("%*--tabs"):format(u5.testId),
                        },
                        v11
                    ),
                }
            )
        end

        local v12 = #u5.items
        local Size_150 = v3.Size.Size_150
        local v13 = v12 * (v3.Size.Size_2400 - 2 * Size_200)
            + math.max(v12 - 1, 0) * Size_150
            + v3.Padding.Medium * 2
        local v14 = {}
        v14[orientation] = (React.createElement(
            View,
            {
                tag = v4.capsule.tag,
                sizeConstraint = if v5 then nil else {MaxSize = Vector2.new(v13, (1 / 0))},
                onActivated = Dash.noop,
                stateLayer = {affordance = StateLayerAffordance.None},
                selection = {Selectable = false},
                testId = ("%*--capsule"):format(u5.testId),
            },
            {
                ActiveIndicator = v10,
                Tabs = React.createElement(
                    View,
                    {
                        ZIndex = 2,
                        tag = v4.tabs.tag,
                        layout = v4.tabs.layout,
                        ref = v7,
                        testId = ("%*--tabs"):format(u5.testId),
                    },
                    v11
                ),
            }
        ))

        return React.createElement(
            View,
            withCommonProps(
                u5,
                {tag = v4.container.tag, ref = a2}
            ),
            v14
        )
    end)
)