-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Hooks.useSplitPaneRender
-- Decompile time: 13.42 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Responsive = require(Parent.Responsive)
local AppSplitView = require(Parent.AppSplitView)
local Constants = (require(Parent.NavigationRodux)).Constants
local SplitPaneContext = require(script.Parent.Parent.Context.SplitPaneContext)
local SplitPaneStore = require(script.Parent.Parent.Stores.SplitPaneStore)
local isSupportPaneScreen = require(script.Parent.Parent.Utils.isSupportPaneScreen)
local stackScreenRules = require(script.Parent.Parent.Utils.stackScreenRules)
local SplitPaneVariant = require(script.Parent.Parent.Utils.SplitPaneVariant)
local SplitPaneTelemetry = require(script.Parent.Parent.Telemetry.SplitPaneTelemetry)
local FFlagEnableSplitPaneTelemetry = require(Parent.SharedFlags).FFlagEnableSplitPaneTelemetry
local FFlagAXPauseSceneWhenSplitPaneCollapsed = require(Parent.SharedFlags).FFlagAXPauseSceneWhenSplitPaneCollapsed
local FFlagFixSplitPaneGamepadLayoutJitter = require(Parent.SharedFlags).FFlagFixSplitPaneGamepadLayoutJitter
local FFlagSplitPaneAvatarOnlyAlwaysExpanded = require(Parent.SharedFlags).FFlagSplitPaneAvatarOnlyAlwaysExpanded
local FFlagSplitPaneEnableStackVisibilityRules = require(Parent.SharedFlags).FFlagSplitPaneEnableStackVisibilityRules
local supportPaneInputRules = require(script.Parent.Parent.Utils.supportPaneInputRules)
local usePreferredInput = Responsive.usePreferredInput
local SupportPaneMode = AppSplitView.Enums.SupportPaneMode
local TempRnSwitchNavigatorName = Constants.TempRnSwitchNavigatorName

local function resolveTemporarySupportPaneMode(a1, a2, a3, a4)
    -- Line: 32
    -- upvalues: FFlagSplitPaneAvatarOnlyAlwaysExpanded (val), SplitPaneVariant (val), SupportPaneMode (val)
    -- upvalues: supportPaneInputRules (val)
    -- types: a1: number, a2: number, a4: boolean
    local v1 = false

    if a1 > 0 then
        v1 = a2 == 0
    end

    local v2 = false

    if a1 == 0 then
        v2 = a2 > 0
    end

    local v3 = not v2 and a2 > 0

    if v2 then
        if FFlagSplitPaneAvatarOnlyAlwaysExpanded and SplitPaneVariant.isSupportPaneAlwaysExpanded() then
            return SupportPaneMode.Expanded, true
        end

        local v4 = if not SplitPaneVariant.shouldAutoExpandOnSupportOpen() then
            supportPaneInputRules.resolveInputChangedMode(a3)
        else
            supportPaneInputRules.resolveOpenedMode(a3)

        return v4, true
    end

    if v1 then
        return nil, true
    end

    if a4 and v3 then
        if FFlagSplitPaneAvatarOnlyAlwaysExpanded and SplitPaneVariant.isSupportPaneAlwaysExpanded() then
            return SupportPaneMode.Expanded, true
        end

        return (supportPaneInputRules.resolveInputChangedMode(a3)), true
    end

    return nil, false
end

return function(a1, a2, a3, a4)
    -- Line: 89
    -- upvalues: SplitPaneStore (val), TempRnSwitchNavigatorName (val), React (val), usePreferredInput (val)
    -- upvalues: FFlagFixSplitPaneGamepadLayoutJitter (val), FFlagSplitPaneAvatarOnlyAlwaysExpanded (val)
    -- upvalues: SplitPaneVariant (val), SupportPaneMode (val), supportPaneInputRules (val), SignalsReact (val)
    -- upvalues: SplitPaneContext (val), FFlagSplitPaneEnableStackVisibilityRules (val), stackScreenRules (val)
    -- upvalues: FFlagAXPauseSceneWhenSplitPaneCollapsed (val), FFlagEnableSplitPaneTelemetry (val)
    -- upvalues: SplitPaneTelemetry (val), resolveTemporarySupportPaneMode (val), isSupportPaneScreen (val)
    -- types: a1: table, a2: table, a3: table, a4: boolean
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local u505 = SplitPaneStore.getStore()
    local u280 = if not a4 then 0 else #a3
    local u570 = false

    if a1[1] ~= nil then
        u570 = false

        if a1[1].descriptor ~= nil then
            u570 = false

            if a1[1].descriptor.state ~= nil then
                u570 = a1[1].descriptor.state.routeName == TempRnSwitchNavigatorName
            end
        end
    end

    local u310 = React.useRef(0)
    local u323 = usePreferredInput()

    if FFlagFixSplitPaneGamepadLayoutJitter and u570 then
        local Expanded
        local current = u310.current
        v3 = false

        if current > 0 then
            v3 = u280 == 0
        end

        v4 = false

        if current == 0 then
            v4 = u280 > 0
        end

        if not v4 and u280 > 0 then end

        if not v4 then
            if not v3 then
                Expanded = nil
                v2 = false
            else
                Expanded = nil
                v2 = true
            end
        else
            Expanded = if not FFlagSplitPaneAvatarOnlyAlwaysExpanded then
                if not SplitPaneVariant.shouldAutoExpandOnSupportOpen() then
                    supportPaneInputRules.resolveInputChangedMode(u323)
                else
                    supportPaneInputRules.resolveOpenedMode(u323)
            else
                if not SplitPaneVariant.isSupportPaneAlwaysExpanded() then
                    if not SplitPaneVariant.shouldAutoExpandOnSupportOpen() then
                        supportPaneInputRules.resolveInputChangedMode(u323)
                    else
                        supportPaneInputRules.resolveOpenedMode(u323)
                else
                    SupportPaneMode.Expanded
            v2 = true
        end

        if v2 then
            u505.setTemporarySupportPaneMode(Expanded)
        end
    end

    local v11 = SignalsReact.useSignalState(u505.getSupportPaneMode)
    v2 = SignalsReact.useSignalState(u505.getSupportWidth)
    local v12 = SignalsReact.useSignalState(u505.getIsBreakpointEnabled)
    v3 = React.useContext(SplitPaneContext)
    v4 = table.clone(a2)
    local v13 = {}
    local v14 = {}

    if a4 then
        local key_2

        for i, j in a3 do
            key_2 = a1[j].descriptor.key
            v9 = v4[key_2]

            if v9 ~= nil then
                v4[key_2] = nil
                v13[key_2] = v9
            end
        end
    end

    if v12 then
        local key_3, options, v15
        v5 = 0

        if not FFlagSplitPaneEnableStackVisibilityRules then
            local options_2

            for k, n in a1 do
                options_2 = n.descriptor.options

                if options_2 ~= nil and options_2.splitPaneEligibility ~= nil then
                    v5 = k
                end
            end
        else
            v5 = stackScreenRules.getTopEligibleIndex(a1)
        end

        v6 = nil
        v7 = nil
        v8, v1, v10 = a3, a1, a4

        for m, i5 in a1, v6, v7 do
            if not FFlagSplitPaneEnableStackVisibilityRules then
                options = i5.descriptor.options

                if options ~= nil
                    and options.transparent
                    and not options.overlayEnabled
                    and options.splitPaneEligibility == nil then
                    key_3 = i5.descriptor.key
                    v15 = v4[key_3]

                    if v15 ~= nil then
                        v4[key_3] = nil

                        if v5 < m then
                            v14[key_3] = v15
                        end
                    end
                end
            elseif stackScreenRules.isLiftableOverlayScreen(i5) then
                key_3 = i5.descriptor.key
                v15 = v4[key_3]

                if v15 ~= nil then
                    v4[key_3] = nil

                    if v5 < m then
                        v14[key_3] = v15
                    end
                end
            end
        end
    end

    if FFlagAXPauseSceneWhenSplitPaneCollapsed then
        v6 = {u570, u280, u505}
        React.useEffect(
            function() -- Line: 177; upvalues: u570 (val), u505 (val), u280 (val)
                if u570 then
                    u505.setHasSupportRoute(u280 > 0)
                end
            end,
            v6
        )

        v6 = {u570, u505}
        React.useEffect(
            function() -- Line: 182; upvalues: u570 (val), u505 (val)
                return function() -- Line: 183; upvalues: u570 (upval), u505 (upval)
                    if u570 then
                        u505.setHasSupportRoute(false)
                    end
                end
            end,
            v6
        )
    end

    v6 = {u570, u280, u505, v11, u323}
    React.useEffect(
        function()
            -- Line: 191
            -- upvalues: u310 (val), u280 (val), u570 (val), FFlagEnableSplitPaneTelemetry (upval)
            -- upvalues: SplitPaneTelemetry (upval), resolveTemporarySupportPaneMode (upval), u323 (val), u505 (val)
            local current = u310.current
            u310.current = u280

            if not u570 then
                return
            end

            local v1 = false

            if current == 0 then
                v1 = u280 > 0
            end

            if v1 and FFlagEnableSplitPaneTelemetry then
                SplitPaneTelemetry.logSupportRouteOpened()
            end

            local v2, v3 = resolveTemporarySupportPaneMode(current, u280, u323, true)

            if v3 then
                u505.setTemporarySupportPaneMode(v2)
            end
        end,
        v6
    )

    v5 = if not (u280 > 0) then nil else v8[u280]
    local options_3 = if v5 == nil then {} else v1[v5].descriptor.options
    local navigation = if v5 == nil then nil else v1[v5].descriptor.navigation
    v7 = v5 ~= nil
    local v16 = {}

    if v10 then
        local state

        for i6, i7 in v1 do
            if isSupportPaneScreen(i7) then
                state = i7.descriptor.state

                if state ~= nil and state.key ~= nil then
                    table.insert(v16, state.key)
                end
            end
        end
    end

    local v17 = {
        hostNavigation = navigation,
        hasDetailOnTop = v7,
        paneCount = u280,
        splitPaneExpandable = options_3.splitPaneExpandable,
        splitPaneCollapsible = options_3.splitPaneCollapsible,
        supportRouteKeys = v16,
    }
    v9 = if options_3.splitPaneCollapsible == true then
        not (v7 and u280 > 1)
    else
        not v7 and not (v7 and u280 > 1)

    return {
        primarySlotChildren = v4,
        supportSlotChildren = v13,
        overlaySlotChildren = v14,
        supportContentProps = v17,
        supportWidth = v2,
        supportMinWidth = u505.getMinSupportWidth(),
        supportMaxWidth = u505.getMaxSupportWidth(),
        onSupportPaneWidthChanged = u505.setSupportWidth,
        supportPaneMode = v11,
        supportPaneResizable = v3.supportPaneResizable == true,
        supportResizerAbovePane = not v9,
        isBreakpointEnabled = v12,
        isRootAppStack = u570,
        renderSupportContent = v3.renderSupportContent,
        onContentRegionRectChanged = v3.onContentRegionRectChanged,
    }
end