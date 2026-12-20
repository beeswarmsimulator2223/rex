-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppNavBar.AppNavBar.Components.AppNavBar
-- Decompile time: 13.04 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local UIBlox = require(Parent.UIBlox)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactServiceTags = require(Parent.RoactServiceTags)
local useTokens = Foundation.Hooks.useTokens
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local NavigationBar = UIBlox.App.Navigation.NavigationBar
local NavigationRailV2 = UIBlox.App.Navigation.NavigationRailV2
local NavigationBarAlignment = UIBlox.App.Navigation.Enum.NavigationBarAlignment
local NavigationRailAlignment = UIBlox.App.Navigation.Enum.NavigationRailAlignment
local Placement = require(Parent_2.Enum.Placement)
local AppNavItem = require(Parent_2.Components.AppNavItem)
local StudioCTAIcon = require(Parent_2.Components.StudioCTAIcon)
local Constants = require(Parent_2.Constants)
local VisibilityControl = require(Parent_2.VisibilityControl)
local getScrollAwayEnabled = require(Parent_2.getScrollAwayEnabled)
local AppNavTelemetry = require(Parent_2.Telemetry.AppNavTelemetry)
local EngineFeature = game:GetEngineFeature("WebViewRedesignEnabled")
local FFlagAddGamepadBumperNavigation = require(Parent.SharedFlags).FFlagAddGamepadBumperNavigation
local FFlagShrinkAppNavBar = require(Parent.SharedFlags).FFlagShrinkAppNavBar
local FFlagEnableNavRailTooltipAndTruncation = require(Parent.SharedFlags).FFlagEnableNavRailTooltipAndTruncation
local u94 = game:DefineFastFlag("AppNavBarGateFooterVisibleOnPlacement", false)
local u100 = game:DefineFastFlag("AppNavBarFooterVisibleWithoutScrollAway", false)

local function addItems(a1, a2, a3, a4)
    -- Line: 61
    -- upvalues: Cryo (val)
    -- types: a1: table, a2: table, a3: table, a4: number
    return (Cryo.List.join(a1, a3, a2)), a4 + #a1
end

local u102 = {selectedIndex = 1, isVisible = true, clipsDescendants = true}

return React.memo(function(a1)
    -- Line: 78
    -- upvalues: Cryo (val), u102 (val), FFlagEnableNavRailTooltipAndTruncation (val), useTokens (val)
    -- upvalues: useAppPolicy (val), useRoactService (val), RoactServiceTags (val), React (val), StudioCTAIcon (val)
    -- upvalues: EngineFeature (val), Constants (val), AppNavItem (val), FFlagShrinkAppNavBar (val), PopoverSide (val)
    -- upvalues: PopoverAlign (val), getScrollAwayEnabled (val), u100 (val), VisibilityControl (val), u94 (val)
    -- upvalues: Placement (val), AppNavTelemetry (val), NavigationBar (val), NavigationBarAlignment (val)
    -- upvalues: NavigationRailV2 (val), NavigationRailAlignment (val), FFlagAddGamepadBumperNavigation (val)
    -- types: a1: table
    local v1
    local u6 = Cryo.Dictionary.join(u102, a1)
    local v2 = if not FFlagEnableNavRailTooltipAndTruncation then nil else useTokens()
    local v3 = useAppPolicy(function(a1) -- Line: 84
        return a1.getShowStudioCTA()
    end)
    local u17 = useRoactService(RoactServiceTags.AppEventIngestService)
    local u21 = useRoactService(RoactServiceTags.AppLinking)
    local useCallback = React.useCallback
    local v4 = {if not EngineFeature then nil else a1.showTooltip}
    local v5 = useCallback(
        function(a1_2, a2)
            -- Line: 89
            -- upvalues: React (upval), StudioCTAIcon (upval), EngineFeature (upval), a1 (val)
            -- types: a1_2: boolean
            return React.createElement(
                StudioCTAIcon,
                {
                    controlState = a2,
                    showTooltip = if not EngineFeature then nil else a1.showTooltip,
                }
            )
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v6 = {u17, u21, u6.buildCreatorWebNavUrl}
    local v7 = useCallback_2(
        function() -- Line: 95; upvalues: u17 (val), Constants (upval), u6 (val), u21 (val)
            u17:setRBXEventStream(Constants.STUDIO_CTA_EVENT_CONTEXT, Constants.STUDIO_CTA_EVENT_NAME_OPEN)

            u21:openURL(
                (u6.buildCreatorWebNavUrl({utm_content = "side_bar_blue_icon"}))
            )
        end,
        v6
    )
    v4 = {}
    v6 = {}

    if u6.menuItem ~= nil then
        table.insert(v4, u6.menuItem)
    end

    if v3 then
        table.insert(
            v6,
            {isSecondary = true, renderIcon = v5, onActivated = v7}
        )
    end

    local items = u6.items
    local selectedIndex = u6.selectedIndex
    local u79 = (Cryo.List.join(v4, items, v6))
    local u80 = selectedIndex + #v4
    local v8 = nil
    local useCallback_3 = React.useCallback
    local v9 = {u6.systemBarLabelTextSizeBinding}
    local v10 = useCallback_3(
        function(a1, a2)
            -- Line: 120
            -- upvalues: React (upval), AppNavItem (upval), FFlagShrinkAppNavBar (upval), u6 (val)
            -- upvalues: FFlagEnableNavRailTooltipAndTruncation (upval)
            -- types: a2: boolean
            return React.createElement(
                AppNavItem,
                {
                    isCenterPositioned = true,
                    hasLabel = true,
                    item = a1,
                    isChecked = a2,
                    systemBarLabelTextSizeBinding = if not FFlagShrinkAppNavBar then u6.systemBarLabelTextSizeBinding else nil,
                    fillWidth = if not FFlagEnableNavRailTooltipAndTruncation then nil else true,
                    enableTooltip = if not FFlagEnableNavRailTooltipAndTruncation then nil else false,
                }
            )
        end,
        v9
    )
    local useCallback_4 = React.useCallback
    local v11 = {u6.systemBarLabelTextSizeBinding}
    local v12 = useCallback_4(
        function(a1, a2)
            -- Line: 132
            -- upvalues: React (upval), AppNavItem (upval), FFlagShrinkAppNavBar (upval), u6 (val)
            -- upvalues: FFlagEnableNavRailTooltipAndTruncation (upval), PopoverSide (upval), PopoverAlign (upval)
            -- types: a2: boolean
            local createElement = React.createElement
            local v1 = AppNavItem
            local v2 = {isCenterPositioned = false, hasLabel = true, item = a1, isChecked = a2}
            v2.systemBarLabelTextSizeBinding = if not FFlagShrinkAppNavBar then
                u6.systemBarLabelTextSizeBinding
            else
                nil
            v2.width = if not FFlagEnableNavRailTooltipAndTruncation then nil else UDim.new(1, 0)
            v2.enableTooltip = if not FFlagEnableNavRailTooltipAndTruncation then
                nil
            else
                a1.labelText ~= nil
            v2.tooltipSide = if not FFlagEnableNavRailTooltipAndTruncation then nil else PopoverSide.Right
            v2.tooltipAlign = if not FFlagEnableNavRailTooltipAndTruncation then
                nil
            else
                PopoverAlign.Center

            return createElement(v1, v2)
        end,
        v11
    )
    v9 = nil

    if getScrollAwayEnabled() or u100 then
        v9 = VisibilityControl.getFooterBinding()
        local useEffect = React.useEffect
        v1 = {u6.isVisible, if not u94 then nil else u6.placement}

        useEffect(
            function() -- Line: 150; upvalues: u94 (upval), u6 (val), Placement (upval), VisibilityControl (upval)
                local isVisible = if not u94 then
                    u6.isVisible
                else
                    u6.isVisible and u6.placement == Placement.Bottom
                VisibilityControl.setFooterVisible(isVisible)
            end,
            v1
        )
    end

    v1 = {u79, u80}
    React.useEffect(
        function() -- Line: 160; upvalues: u79 (val), u80 (val), AppNavTelemetry (upval)
            local v1 = u79[u80]

            if v1 ~= nil and v1.page ~= nil then
                AppNavTelemetry.logSwitchTabEnd(v1.page)
            end
        end,
        v1
    )

    local useEffect_3 = React.useEffect
    v1 = {u6.isVisible}

    useEffect_3(
        function() -- Line: 171; upvalues: AppNavTelemetry (upval), u6 (val)
            AppNavTelemetry.logVisibilityEnd(u6.isVisible)
        end,
        v1
    )

    local useEffect_4 = React.useEffect
    v1 = {u6.placement}

    useEffect_4(
        function() -- Line: 174; upvalues: AppNavTelemetry (upval), u6 (val)
            AppNavTelemetry.logPlacement(u6.placement)
        end,
        v1
    )

    if u6.placement == Placement.Bottom then
        return (React.createElement(
            NavigationBar,
            {
                animated = true,
                active = true,
                alignment = NavigationBarAlignment.EvenlyDistributed,
                items = u79,
                isVisible = u6.isVisible,
                size = u6.size,
                renderItem = v10,
                position = u6.position,
                selection = u80,
                clipsDescendants = u6.clipsDescendants,
                visibility = v9,
                spacing = if not FFlagEnableNavRailTooltipAndTruncation then
                    nil
                else
                    UDim.new(0, v2.Gap.Small),
            }
        ))
    end

    if u6.placement == Placement.Left then
        v8 = React.createElement(
            NavigationRailV2,
            {
                animated = true,
                alignment = NavigationRailAlignment.Justified,
                items = u79,
                renderItem = v12,
                size = u6.size,
                isVisible = u6.isVisible,
                position = u6.position,
                selection = u80,
                clipsDescendants = u6.clipsDescendants,
                leadingComponent = if not FFlagAddGamepadBumperNavigation then nil else u6.leadingComponent,
                trailingComponent = if not FFlagAddGamepadBumperNavigation then nil else u6.trailingComponent,
                spacing = if not FFlagEnableNavRailTooltipAndTruncation then
                    nil
                else
                    UDim.new(0, v2.Gap.Small),
            }
        )
    end

    return v8
end)