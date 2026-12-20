-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.NavigationRail
-- Decompile time: 15.14 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Divider = require(Foundation.Components.Divider)
local NavigationRailBreak = require(script.Parent.NavigationRailBreak)
local NavigationRailItemContext = require(script.Parent.NavigationRailItem.NavigationRailItemContext)
local NavigationRailItem = require(script.Parent.NavigationRailItem)
local Orientation = require(Foundation.Enums.Orientation)
local Pane = require(script.Parent.Pane.Pane)

require(script.Parent.Pane.PaneTypes)

local ScrollView = require(Foundation.Components.ScrollView)
require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local Visibility = require(Foundation.Enums.Visibility)
local useEasedProgress = require(script.Parent.Pane.useEasedProgress)
local useNavigationRailVariants = require(script.Parent.useNavigationRailVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u85 = {
    collapsedLabels = false,
    isCollapsed = false,
    stickyFooter = false,
    stickyHeader = false,
    testId = "--foundation-navigation-rail",
}

local function renderItems(a1)
    -- Line: 106
    -- upvalues: React (val), NavigationRailBreak (val), NavigationRailItem (val)
    -- types: a1: table
    local createElement, createElement_2, testId, testId_3, v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in a1.items, v4, v5 do
        if j.text ~= nil then
            v2 = tostring(j.id)
            createElement_2 = React.createElement
            v1 = {
                text = j.text,
                icon = j.icon,
                selectedIcon = j.selectedIcon,
                indicator = j.indicator,
                hasDivider = j.hasDivider,
                sectionTitle = j.sectionTitle,
                isActive = j.id == v6.activeItemId,
                isCollapsed = v6.isCollapsed,
                collapsedLabels = v6.collapsedLabels,
                id = j.id,
                onActivated = j.onActivated,
                onRailActivated = v6.onActivated,
                LayoutOrder = i,
            }
            testId_3 = j.testId or ("%*--item-%*"):format(v6.testId, j.id)
            v1.testId = testId_3
            v3[v2] = (createElement_2(NavigationRailItem, v1))
        else
            v2 = tostring(j.id)
            createElement = React.createElement
            v1 = {
                hasDivider = j.hasDivider,
                sectionTitle = j.sectionTitle,
                isCollapsed = v6.isCollapsed,
                LayoutOrder = i,
            }
            testId = j.testId or ("%*--break-%*"):format(v6.testId, j.id)
            v1.testId = testId
            v3[v2] = (createElement(NavigationRailBreak, v1))
        end
    end

    return v3
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 143
        -- upvalues: withDefaults (val), u85 (val), useTokens (val), useNavigationRailVariants (val)
        -- upvalues: useEasedProgress (val), React (val), View (val), renderItems (val), withCommonProps (val)
        -- upvalues: NavigationRailItemContext (val), ScrollView (val), Visibility (val), Pane (val), Divider (val)
        -- upvalues: Orientation (val)
        local v1, v2, v3
        local u5 = withDefaults(a1, u85)
        local v4 = useTokens()
        local u11 = useNavigationRailVariants(v4, u5.isCollapsed)
        local NavigationBar = v4.Color.Common.NavigationBar
        local width = u11.container.width
        local widths = u11.widths
        local u20, u21 = useEasedProgress(width)
        local isCollapsed = u5.isCollapsed and not u21
        local v5 = {u20, widths}
        local u32 = React.useMemo(
            function() -- Line: 158; upvalues: u20 (val), widths (val)
                return u20:map(function(a1) -- Line: 159; upvalues: widths (upval); types: a1: number
                    return 1
                        - math.clamp((a1 - widths.collapsed) / (widths.expanded - widths.collapsed), 0, 1)
                end)
            end,
            v5
        )
        local v6 = {u20}
        local v7 = React.useMemo(
            function() -- Line: 164; upvalues: u20 (val)
                return u20:map(function(a1) -- Line: 165; types: a1: number
                    return UDim2.new(0, a1, 1, 0)
                end)
            end,
            v6
        )
        local pane = u5.pane
        local u48, v8 = useEasedProgress(if pane == nil then 0 else if not pane.isOpen then 0 else 1)
        local expanded = u11.widths.expanded
        local v9 = {u20, u48, expanded}
        local v10 = React.useMemo(
            function() -- Line: 174; upvalues: React (upval), u20 (val), u48 (val), expanded (val)
                return (React.joinBindings({rail = u20, pane = u48})):map(function(a1)
                    -- Line: 176
                    -- upvalues: expanded (upval)
                    -- types: a1: table
                    return UDim2.new(0, a1.rail + expanded * a1.pane, 1, 0)
                end)
            end,
            v9
        )
        local v11 = {u20}
        local v12 = React.useMemo(
            function() -- Line: 181; upvalues: u20 (val)
                return u20:map(function(a1) -- Line: 182; types: a1: number
                    return UDim2.fromOffset(a1, 0)
                end)
            end,
            v11
        )
        local useMemo_5 = React.useMemo
        local v13 = {
            NavigationBar,
            u32,
            u21,
            u5.collapsedLabels,
            u11.items.heldWidth,
            u5.isCollapsed,
            u20,
        }
        v9 = useMemo_5(
            function()
                -- Line: 188
                -- upvalues: NavigationBar (val), u32 (val), u21 (val), u5 (val), u11 (val), u20 (val)
                local v1 = {backgroundStyle = NavigationBar, collapseProgress = u32}
                v1.heldWidth = if not u21 then
                    nil
                else
                    if u5.collapsedLabels then nil else u11.items.heldWidth
                v1.isResizing = u21
                v1.isTargetCollapsed = u5.isCollapsed
                v1.railWidth = u20

                return v1
            end,
            v13
        )
        local u97, u98 = React.useBinding(0)
        local v14 = React.useCallback(
            function(a1) -- Line: 212; upvalues: u98 (val); types: a1: userdata
                u98(a1.AbsoluteWindowSize.Y)
            end,
            {}
        )
        local v15 = {u97}
        local v16 = React.useMemo(
            function() -- Line: 216; upvalues: u97 (val)
                return u97:map(function(a1) -- Line: 217; types: a1: number
                    return UDim2.new(1, 0, 0, a1)
                end)
            end,
            v15
        )
        local tag = if not u5.collapsedLabels then
            u11.items.tag
        else
            u11.labeledList.tag
        local footerItems = u5.footerItems

        if footerItems == nil or not (#footerItems > 0) then
            v1 = nil
        else
            local createElement = React.createElement
            v2 = {LayoutOrder = 2}
            local tag_2 = if not u5.collapsedLabels then
                u11.footerItems.tag
            else
                u11.labeledFooterItems.tag
            v2.tag = tag_2
            v2.testId = ("%*--footer-items"):format(u5.testId)
            v1 = createElement(
                View,
                v2,
                (renderItems({
                    items = footerItems,
                    activeItemId = u5.activeItemId,
                    isCollapsed = isCollapsed,
                    collapsedLabels = u5.collapsedLabels,
                    onActivated = u5.onActivated,
                    testId = u5.testId,
                }))
            )
        end

        local v17 = if u5.header == nil then
            nil
        else
            React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = u11.header.tag,
                    testId = ("%*--header"):format(u5.testId),
                },
                u5.header
            )
        v2 = React.createElement(
            View,
            {LayoutOrder = 2, tag = tag, testId = ("%*--items"):format(u5.testId)},
            (renderItems({
                items = u5.items,
                activeItemId = u5.activeItemId,
                isCollapsed = isCollapsed,
                collapsedLabels = u5.collapsedLabels,
                onActivated = u5.onActivated,
                testId = u5.testId,
            }))
        )

        if u5.footer ~= nil then
            v3 = React.createElement(
                View,
                {
                    LayoutOrder = 3,
                    tag = u11.block.tag,
                    testId = ("%*--footer-block"):format(u5.testId),
                },
                {
                    Footer = if u5.footer == nil then
                        nil
                    else
                        React.createElement(
                            View,
                            {
                                LayoutOrder = 1,
                                tag = u11.footerItems.tag,
                                testId = ("%*--footer"):format(u5.testId),
                            },
                            u5.footer
                        ),
                    FooterItems = v1,
                }
            )
        elseif v1 == nil then
            v3 = nil
        else
            v3 = React.createElement(
                View,
                {
                    LayoutOrder = 3,
                    tag = u11.block.tag,
                    testId = ("%*--footer-block"):format(u5.testId),
                },
                {
                    Footer = if u5.footer == nil then
                        nil
                    else
                        React.createElement(
                            View,
                            {
                                LayoutOrder = 1,
                                tag = u11.footerItems.tag,
                                testId = ("%*--footer"):format(u5.testId),
                            },
                            u5.footer
                        ),
                    FooterItems = v1,
                }
            )
        end

        return React.createElement(
            View,
            withCommonProps(
                u5,
                {
                    selectionGroup = true,
                    tag = u11.container.tag,
                    backgroundStyle = NavigationBar,
                    Size = if pane == nil then v7 else v10,
                    ref = a2,
                }
            ),
            {
                Content = React.createElement(
                    NavigationRailItemContext.Provider,
                    {value = v9},
                    {
                        Content = React.createElement(
                            View,
                            {tag = u11.content.tag, Size = v7},
                            {
                                Header = if not u5.stickyHeader then nil else v17,
                                Body = React.createElement(
                                    ScrollView,
                                    {
                                        LayoutOrder = 2,
                                        tag = u11.body.tag,
                                        selection = {Selectable = false},
                                        scroll = {
                                            AutomaticCanvasSize = Enum.AutomaticSize.Y,
                                            CanvasSize = UDim2.fromScale(1, 0),
                                            ScrollingDirection = Enum.ScrollingDirection.Y,
                                            scrollBarVisibility = if not u5.isCollapsed then nil else Visibility.None,
                                        },
                                        onAbsoluteWindowSizeChanged = v14,
                                        testId = ("%*--body"):format(u5.testId),
                                    },
                                    {
                                        Column = React.createElement(
                                            View,
                                            {
                                                tag = u11.column.tag,
                                                Size = v16,
                                                testId = ("%*--column"):format(u5.testId),
                                            },
                                            {
                                                Top = React.createElement(
                                                    View,
                                                    {LayoutOrder = 1, tag = u11.block.tag},
                                                    {Header = if u5.stickyHeader then nil else v17, Items = v2}
                                                ),
                                                Bottom = if u5.stickyFooter then nil else v3,
                                            }
                                        ),
                                    }
                                ),
                                Footer = if not u5.stickyFooter then nil else v3,
                            }
                        ),
                    }
                ),
                Pane = if pane == nil then
                    nil
                else
                    React.createElement(
                        Pane,
                        {
                            isAnimating = v8,
                            openProgress = u48,
                            Position = v12,
                            railTestId = u5.testId,
                            pane = pane,
                            testId = ("%*--pane"):format(u5.testId),
                            width = expanded,
                        }
                    ),
                Edge = React.createElement(
                    Divider,
                    {
                        orientation = Orientation.Vertical,
                        AnchorPoint = u11.edge.AnchorPoint,
                        Position = u11.edge.Position,
                        testId = ("%*--edge"):format(u5.testId),
                    }
                ),
            }
        )
    end)
)