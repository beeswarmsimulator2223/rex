-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.useSplitPaneEducationalTourLifecycle
-- Decompile time: 6.85 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local React = require(Parent.React)
local AppSplitView = require(Parent.AppSplitView)

require(script.Parent.Parent.Stores.getSplitPaneEducationalTourStore)
require(script.Parent.Parent.Stores.SplitPaneStore)

local FFlagSplitPaneEducationalTourTelemetry = require(script.Parent.Parent.Flags.FFlagSplitPaneEducationalTourTelemetry)
local SplitPaneEducationalTourTelemetry = if not FFlagSplitPaneEducationalTourTelemetry then
    nil
else
    require(script.Parent.Parent.Telemetry.SplitPaneEducationalTourTelemetry)
local SupportPaneMode = AppSplitView.Enums.SupportPaneMode

return function(a1)
    -- Line: 35
    -- upvalues: React (val), SupportPaneMode (val), FFlagSplitPaneEducationalTourTelemetry (val)
    -- upvalues: SplitPaneEducationalTourTelemetry (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local u8 = React.useRef(false)
    local useCallback = React.useCallback
    local v1 = {a1.splitPaneStore}
    local u14 = useCallback(
        function(a1_2) -- Line: 40; upvalues: u4 (val), a1 (val)
            u4.current = a1_2
            a1.splitPaneStore.setTemporarySupportPaneMode(a1_2)
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v2 = {a1.splitPaneStore}
    local u20 = useCallback_2(
        function() -- Line: 44; upvalues: u4 (val), a1 (val)
            local current = u4.current

            if current ~= nil and a1.splitPaneStore.getTemporarySupportPaneMode(false) == current then
                a1.splitPaneStore.setTemporarySupportPaneMode(nil)
            end

            u4.current = nil
        end,
        v2
    )
    local useCallback_3 = React.useCallback
    local v3 = {a1.splitPaneStore, u14}
    local u27 = useCallback_3(
        function() -- Line: 55; upvalues: a1 (val), SupportPaneMode (upval), u14 (val)
            u14(if a1.splitPaneStore.getSupportPaneMode(false) ~= SupportPaneMode.Expanded then SupportPaneMode.Normal else SupportPaneMode.Expanded)
        end,
        v3
    )
    local useEffect = React.useEffect
    local v4 = {a1.stepIndex, a1.totalSteps, u27}

    useEffect(
        function() -- Line: 63; upvalues: a1 (val), u27 (val)
            if a1.stepIndex == a1.totalSteps then
                u27()
            end
        end,
        v4
    )

    local u39 = React.useRef(a1.supportPaneMode)
    local v5 = {u14, u20}

    React.useEffect(
        function() -- Line: 71; upvalues: u14 (val), u39 (val), u20 (val)
            u14(u39.current)
            return function() -- Line: 73; upvalues: u20 (upval)
                u20()
            end
        end,
        v5
    )

    local useEffect_3 = React.useEffect
    v5 = {a1.isSupportSurfaceEligible, u20, a1.tourStore, a1.totalSteps}

    useEffect_3(
        function()
            -- Line: 79
            -- upvalues: a1 (val), FFlagSplitPaneEducationalTourTelemetry (upval)
            -- upvalues: SplitPaneEducationalTourTelemetry (upval), u20 (val)
            if a1.isSupportSurfaceEligible then
                return
            end

            if FFlagSplitPaneEducationalTourTelemetry then
                SplitPaneEducationalTourTelemetry.logInterrupted(a1.tourStore.getStepIndex(false), a1.totalSteps)
            end

            u20()
            a1.tourStore.reset()
        end,
        v5
    )

    local u59 = React.useRef(a1.shouldDefaultToCollapsed)
    local useEffect_4 = React.useEffect
    local v6 = {a1.shouldDefaultToCollapsed, u27}

    useEffect_4(
        function() -- Line: 101; upvalues: u59 (val), a1 (val), u27 (val)
            local current = u59.current
            u59.current = a1.shouldDefaultToCollapsed

            if current and not a1.shouldDefaultToCollapsed then
                u27()
            end
        end,
        v6
    )

    local useCallback_4 = React.useCallback
    v6 = {a1.splitPaneStore, a1.tourStore, u20}
    v4 = useCallback_4(
        function() -- Line: 109; upvalues: a1 (val), u8 (val), SupportPaneMode (upval), u20 (val)
            local v1 = a1.splitPaneStore.getSupportPaneMode(false)

            if u8.current and v1 ~= SupportPaneMode.Collapsed then
                a1.splitPaneStore.setSupportPaneMode(if v1 ~= SupportPaneMode.Expanded then SupportPaneMode.Normal else SupportPaneMode.Expanded)
            end

            u20()
            a1.tourStore.discardPendingTour()
        end,
        v6
    )
    local useCallback_5 = React.useCallback
    local v7 = {a1.tourStore, a1.isSupportPaneCollapsed, u14}

    return {
        endTour = v4,
        handleNext = useCallback_5(
            function() -- Line: 121; upvalues: a1 (val), u8 (val), u14 (val), SupportPaneMode (upval)
                local v1 = a1.tourStore.getStepIndex(false)

                if v1 == 1 and a1.isSupportPaneCollapsed then
                    u8.current = true
                    u14(SupportPaneMode.Normal)
                end

                a1.tourStore.setStepIndex(v1 + 1)
            end,
            v7
        ),
    }
end