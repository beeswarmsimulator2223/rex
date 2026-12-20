-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Hooks.useSplitLayoutStatus
-- Decompile time: 19.65 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local React = require(Parent.React)
local FFlagEnableSplitPaneTelemetry = require(Parent.SharedFlags).FFlagEnableSplitPaneTelemetry
local FFlagEnableSplitPaneStackFallbackFix = require(Parent.SharedFlags).FFlagEnableSplitPaneStackFallbackFix
local RoactNavigation = require(Parent.RoactNavigation)
local SignalsReact = require(Parent.SignalsReact)
local AppSplitView = require(Parent.AppSplitView)
local ViewState = (require(Parent.Navigation)).ViewState
local Constants = (require(Parent.NavigationRodux)).Constants
local SplitPaneContext = require(script.Parent.Parent.Context.SplitPaneContext)
local SplitPaneStore = require(script.Parent.Parent.Stores.SplitPaneStore)
local useInitializeSplitPaneTelemetrySession = require(script.Parent.useInitializeSplitPaneTelemetrySession)
local computeSplitEligibility = require(script.Parent.Parent.Utils.computeSplitEligibility)
local SplitPaneVariant = require(script.Parent.Parent.Utils.SplitPaneVariant)
local SupportPaneMode = AppSplitView.Enums.SupportPaneMode
local SplitPaneSlot = AppSplitView.Enums.SplitPaneSlot
local TempRnSwitchNavigatorName = Constants.TempRnSwitchNavigatorName

return function(a1, a2)
    -- Line: 37
    -- upvalues: SplitPaneStore (val), SignalsReact (val), FFlagEnableSplitPaneStackFallbackFix (val)
    -- upvalues: computeSplitEligibility (val), React (val), SplitPaneContext (val), TempRnSwitchNavigatorName (val)
    -- upvalues: SplitPaneVariant (val), SupportPaneMode (val), SplitPaneSlot (val), ViewState (val)
    -- upvalues: RoactNavigation (val), FFlagEnableSplitPaneTelemetry (val)
    -- upvalues: useInitializeSplitPaneTelemetrySession (val)
    -- types: a1: table, a2: number
    local options_2, splitPaneEligibility_2, u368, v1, v2, v3, v4, v5, v6
    local u330 = SplitPaneStore.getStore()
    local v7 = SignalsReact.useSignalState(u330.getIsBreakpointEnabled)
    local u385 = if not FFlagEnableSplitPaneStackFallbackFix then
        false
    else
        SignalsReact.useSignalState(u330.getWasSplitPaneAvailable)
    local v8 = SignalsReact.useSignalState(u330.getSupportPaneMode)
    local u350 = computeSplitEligibility(a1)
    local v9 = v7 and u350
    local v10 = React.useContext(SplitPaneContext).renderSupportContent ~= nil
    local u310 = false

    if a1[1] ~= nil then
        u310 = false

        if a1[1].descriptor ~= nil then
            u310 = false

            if a1[1].descriptor.state ~= nil then
                u310 = a1[1].descriptor.state.routeName == TempRnSwitchNavigatorName
            end
        end
    end

    local v11 = {}
    local v12 = nil
    local v13 = false
    local v14 = SplitPaneVariant.isPaneCollapsedByDefault()
        and not SplitPaneVariant.shouldAutoExpandOnSupportOpen()
            and v8 == SupportPaneMode.Collapsed

    if v9 then
        local options, splitPaneEligibility

        for m = #a1, 1, -1 do
            options = a1[m].descriptor.options
            splitPaneEligibility = options.splitPaneEligibility

            if v14 and splitPaneEligibility == SplitPaneSlot.Support then
                splitPaneEligibility = nil
            end

            if splitPaneEligibility == SplitPaneSlot.Support then
                table.insert(v11, 1, m)
                continue
            end

            if options.transparent or options.overlayEnabled then
                if splitPaneEligibility == nil then
                    continue
                end
            end

            if not (#v11 > 0) then
                continue
            else
                v12 = m
            end

            v2 = #v11
            v3 = false

            if v12 ~= nil then
                v3 = v2 > 0
            end

            v4 = v1 >= 1
            u368 = v13

            if not u368 then
                u368 = v3

                if not u368 then
                    u368 = v9

                    if u368 then
                        u368 = v10

                        if u368 then
                            u368 = v4
                        end
                    end
                end
            end

            v5 = nil

            if v9 then
                for i5 = #a1, 1, -1 do
                    options_2 = a1[i5].descriptor.options
                    splitPaneEligibility_2 = options_2.splitPaneEligibility

                    if v14 and splitPaneEligibility_2 == SplitPaneSlot.Support then
                        splitPaneEligibility_2 = nil
                    end

                    if splitPaneEligibility_2 ~= SplitPaneSlot.Support then
                        if not options_2.transparent and not options_2.overlayEnabled then
                            v5 = i5
                            break
                        end

                        if splitPaneEligibility_2 ~= nil then
                            v5 = i5
                            break
                        end
                    end
                end
            end

            v6 = {u310, u350, a1, u330}
            React.useEffect(
                function()
                    -- Line: 121
                    -- upvalues: u310 (val), u330 (val), u350 (val), a1 (val), SplitPaneSlot (upval)
                    -- upvalues: RoactNavigation (upval)
                    if not u310 then
                        return
                    end

                    local v1 = u330.getIsSplitEligible(false)
                    u330.setIsSplitEligible(u350)

                    if v1 and not u350 then
                        local descriptor = a1[1].descriptor

                        if descriptor ~= nil and descriptor.navigation ~= nil then
                            local descriptor_2, key, splitPaneEligibility
                            local navigation = descriptor.navigation

                            for i = #a1, 2, -1 do
                                descriptor_2 = a1[i].descriptor

                                if descriptor_2 ~= nil then
                                    splitPaneEligibility = descriptor_2.options.splitPaneEligibility

                                    if splitPaneEligibility ~= nil
                                        and splitPaneEligibility ~= SplitPaneSlot.Content then
                                        key = not (descriptor_2.state == nil)
                                            and descriptor_2.state.key
                                            or nil

                                        if key ~= nil then
                                            navigation.dispatch(
                                                RoactNavigation.StackActions.pop({prune = false, immediate = true, key = key})
                                            )
                                        end
                                    end
                                end
                            end
                        end
                    end
                end,
                v6
            )

            v6 = {u310, u368, a1, u330, u385}
            React.useEffect(
                function()
                    -- Line: 158
                    -- upvalues: u368 (val), u310 (val), u330 (val), a1 (val), ViewState (upval)
                    -- upvalues: FFlagEnableSplitPaneStackFallbackFix (upval), u385 (val), SplitPaneSlot (upval)
                    if u368 then
                        return
                    end

                    if u310 then
                        u330.setTemporarySupportPaneMode(nil)
                    end

                    local v1 = nil
                    local v2 = nil

                    for i, j in a1, v1, v2 do
                        if j.viewState == ViewState.Closing then
                            if not FFlagEnableSplitPaneStackFallbackFix then
                                if j.descriptor.options.splitPaneEligibility
                                    == SplitPaneSlot.Support then
                                    j.setClosed()
                                end
                            elseif u385
                                and j.descriptor.options.splitPaneEligibility
                                    == SplitPaneSlot.Support then
                                j.setClosed()
                            end
                        end
                    end
                end,
                v6
            )

            if FFlagEnableSplitPaneTelemetry then
                useInitializeSplitPaneTelemetrySession(u310)
            end

            return {
                isSplitLayoutEnabled = u368,
                isRouteActiveOnPane = v3,
                paneIndices = v11,
                contentTopCandidate = v5,
                splitPrimaryIndex = v12,
                supportPaneMode = v8,
                isRootAppStack = u310,
                isSplitEnabled = v9,
                isBreakpointEnabled = v7,
                wasSplitPaneAvailable = u385,
            }
        end
    elseif not v7 then
        if not FFlagEnableSplitPaneStackFallbackFix then
            for i, j in a1 do
                if j.descriptor.options.splitPaneEligibility == SplitPaneSlot.Support
                    and j.viewState ~= ViewState.Closing then
                    v13 = true
                    break
                end
            end
        elseif u385 then
            for k, n in a1 do
                if n.descriptor.options.splitPaneEligibility == SplitPaneSlot.Support
                    and n.viewState ~= ViewState.Closing then
                    v13 = true
                    break
                end
            end
        end
    end

    v2 = #v11
    v3 = false

    if v12 ~= nil then
        v3 = v2 > 0
    end

    v4 = v1 >= 1
    u368 = v13

    if not u368 then
        u368 = v3

        if not u368 then
            u368 = v9

            if u368 then
                u368 = v10

                if u368 then
                    u368 = v4
                end
            end
        end
    end

    v5 = nil

    if v9 then
        for i6 = #a1, 1, -1 do
            options_2 = a1[i6].descriptor.options
            splitPaneEligibility_2 = options_2.splitPaneEligibility

            if v14 and splitPaneEligibility_2 == SplitPaneSlot.Support then
                splitPaneEligibility_2 = nil
            end

            if splitPaneEligibility_2 ~= SplitPaneSlot.Support then
                if not options_2.transparent and not options_2.overlayEnabled then
                    v5 = i6
                    break
                end

                if splitPaneEligibility_2 ~= nil then
                    v5 = i6
                    break
                end
            end
        end
    end

    v6 = {u310, u350, a1, u330}
    React.useEffect(
        function()
            -- Line: 121
            -- upvalues: u310 (val), u330 (val), u350 (val), a1 (val), SplitPaneSlot (upval), RoactNavigation (upval)
            if not u310 then
                return
            end

            local v1 = u330.getIsSplitEligible(false)
            u330.setIsSplitEligible(u350)

            if v1 and not u350 then
                local descriptor = a1[1].descriptor

                if descriptor ~= nil and descriptor.navigation ~= nil then
                    local descriptor_2, key, splitPaneEligibility
                    local navigation = descriptor.navigation

                    for i = #a1, 2, -1 do
                        descriptor_2 = a1[i].descriptor

                        if descriptor_2 ~= nil then
                            splitPaneEligibility = descriptor_2.options.splitPaneEligibility

                            if splitPaneEligibility ~= nil
                                and splitPaneEligibility ~= SplitPaneSlot.Content then
                                key = not (descriptor_2.state == nil) and descriptor_2.state.key
                                    or nil

                                if key ~= nil then
                                    navigation.dispatch(
                                        RoactNavigation.StackActions.pop({prune = false, immediate = true, key = key})
                                    )
                                end
                            end
                        end
                    end
                end
            end
        end,
        v6
    )

    v6 = {u310, u368, a1, u330, u385}
    React.useEffect(
        function()
            -- Line: 158
            -- upvalues: u368 (val), u310 (val), u330 (val), a1 (val), ViewState (upval)
            -- upvalues: FFlagEnableSplitPaneStackFallbackFix (upval), u385 (val), SplitPaneSlot (upval)
            if u368 then
                return
            end

            if u310 then
                u330.setTemporarySupportPaneMode(nil)
            end

            local v1 = nil
            local v2 = nil

            for i, j in a1, v1, v2 do
                if j.viewState == ViewState.Closing then
                    if not FFlagEnableSplitPaneStackFallbackFix then
                        if j.descriptor.options.splitPaneEligibility == SplitPaneSlot.Support then
                            j.setClosed()
                        end
                    elseif u385
                        and j.descriptor.options.splitPaneEligibility == SplitPaneSlot.Support then
                        j.setClosed()
                    end
                end
            end
        end,
        v6
    )

    if FFlagEnableSplitPaneTelemetry then
        useInitializeSplitPaneTelemetrySession(u310)
    end

    return {
        isSplitLayoutEnabled = u368,
        isRouteActiveOnPane = v3,
        paneIndices = v11,
        contentTopCandidate = v5,
        splitPrimaryIndex = v12,
        supportPaneMode = v8,
        isRootAppStack = u310,
        isSplitEnabled = v9,
        isBreakpointEnabled = v7,
        wasSplitPaneAvailable = u385,
    }
end