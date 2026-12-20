-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.NavigationRailItem.NavigationRailItem
-- Decompile time: 8.49 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ControlState = require(Foundation.Enums.ControlState)
local IconSize = require(Foundation.Enums.IconSize)
local MorphingRow = require(script.Parent.MorphingRow)

require(script.Parent.MorphingRowIndicator)

local NavigationRailItemContext = require(script.Parent.NavigationRailItemContext)
local NavigationRailItemIcon = require(script.Parent.NavigationRailItemIcon)
local NavigationRailTooltip = require(script.Parent.NavigationRailTooltip)
local SectionHeader = require(script.Parent.SectionHeader)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local getIndicatorRing = require(script.Parent.getIndicatorRing)
local useSettledRailCollapse = require(script.Parent.Parent.useSettledRailCollapse)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u79 = {
    collapsedLabels = false,
    hasDivider = false,
    isActive = false,
    isCollapsed = false,
    testId = "--foundation-navigation-rail-item",
}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 53
        -- upvalues: withDefaults (val), u79 (val), useTokens (val), React (val), NavigationRailItemContext (val)
        -- upvalues: ControlState (val), useSettledRailCollapse (val), NavigationRailItemIcon (val), IconSize (val)
        -- upvalues: getIndicatorRing (val), View (val), withCommonProps (val), SectionHeader (val), MorphingRow (val)
        -- upvalues: NavigationRailTooltip (val)
        local v1
        local u5 = withDefaults(a1, u79)
        local v2 = useTokens()
        local v3 = React.useContext(NavigationRailItemContext)
        local v4, v5 = React.useState(ControlState.Default)
        local u21 = React.useRef(nil)

        React.useImperativeHandle(
            a2,
            function() -- Line: 59; upvalues: u21 (val)
                return u21.current
            end,
            {}
        )

        local v6 = false

        if v3.heldWidth ~= nil then
            v6 = not u5.isCollapsed
        end

        local v7 = useSettledRailCollapse(u5.isCollapsed)
        local railWidth = v3.railWidth or v7.railWidth
        local collapseProgress = v3.collapseProgress or v7.collapseProgress
        local v8 = true

        if u5.onActivated == nil then
            v8 = u5.onRailActivated ~= nil
        end

        local useCallback = React.useCallback
        local v9 = {u5.onActivated, u5.onRailActivated, u5.id}
        local v10 = useCallback(
            function() -- Line: 69; upvalues: u5 (val)
                local onActivated = u5.onActivated

                if onActivated ~= nil then
                    onActivated()
                    return
                end

                local onRailActivated = u5.onRailActivated
                local id = u5.id

                if onRailActivated ~= nil and id ~= nil then
                    onRailActivated(id)
                end
            end,
            v9
        )
        local indicator = u5.indicator and u5.indicator.value
        local createElement = React.createElement
        local v11 = {}
        local selectedIcon = if not u5.isActive then
            u5.icon
        else
            if not u5.selectedIcon then u5.icon else u5.selectedIcon
        v11.icon = selectedIcon
        v11.isActive = u5.isActive
        v11.size = IconSize.Medium
        local Emphasis = if not u5.isActive then
            v2.Color.Content.Default
        else
            v2.Color.Content.Emphasis
        v11.style = Emphasis
        v11.testId = ("%*--icon"):format(u5.testId)
        v9 = createElement(NavigationRailItemIcon, v11)
        v1, v11 = getIndicatorRing(v2, v3.backgroundStyle or v2.Color.Common.NavigationBar, indicator, u5.collapsedLabels, u5.isActive, if not v8 then ControlState.Default else v4)
        local createElement_2 = React.createElement
        local v12 = withCommonProps(
            u5,
            {tag = "col size-full-0 auto-y"}
        )
        local v13 = {
            SectionHeader = React.createElement(
                SectionHeader,
                {
                    LayoutOrder = 1,
                    hasDivider = u5.hasDivider,
                    sectionTitle = u5.sectionTitle,
                    isCompact = u5.isCollapsed,
                    isTargetCollapsed = v3.isTargetCollapsed,
                    testId = u5.testId,
                    isHeld = v6,
                    heldWidth = v3.heldWidth,
                    isResizing = v3.isResizing,
                    collapseProgress = collapseProgress,
                    railWidth = railWidth,
                }
            ),
        }
        local createElement_4 = React.createElement
        local v14 = {
            LayoutOrder = 2,
            railWidth = railWidth,
            collapseProgress = collapseProgress,
            showCaption = u5.collapsedLabels,
        }
        local collapsedLabels_2 = u5.collapsedLabels or not u5.isCollapsed
        v14.showSideLabel = collapsedLabels_2
        v14.rowRef = u21
        v14.text = u5.text
        v14.icon = v9
        v14.indicator = u5.indicator
        v14.indicatorMask = v1
        v14.indicatorPlate = v11
        v14.onStateChanged = v5
        v14.isActive = u5.isActive
        v14.isResizing = v3.isResizing
        v14.onActivated = if not v8 then nil else v10
        v14.testId = u5.testId
        v13.Row = createElement_4(MorphingRow, v14)
        local createElement_5 = React.createElement
        v14 = {}
        local tooltipText = u5.tooltipText or u5.text
        v14.title = tooltipText
        v14.anchorRef = u21
        local isCollapsed = u5.isCollapsed and not u5.collapsedLabels
        v14.noLabel = isCollapsed
        v14.isHovered = v4 == ControlState.Hover
        v14.testId = ("%*--tooltip"):format(u5.testId)
        v13.Tooltip = createElement_5(NavigationRailTooltip, v14)

        return createElement_2(View, v12, v13)
    end)
)