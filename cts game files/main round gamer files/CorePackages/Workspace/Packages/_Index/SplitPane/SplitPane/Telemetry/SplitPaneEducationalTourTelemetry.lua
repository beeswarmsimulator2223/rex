-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Telemetry.SplitPaneEducationalTourTelemetry
-- Decompile time: 10.07 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("SplitPane").Parent
local TelemetryService = require(Parent.MockableProxyServices).TelemetryService
local LoggingProtocol = require(Parent.LoggingProtocol)
local Display = require(Parent.Display)
local Responsive = require(Parent.Responsive)
local v1 = {
    TooltipHiddenTimeout = 1,
    UserChanged = 2,
    HostUnmounted = 3,
    BreakpointLost = 4,
    DeepLink = 5,
}
local u26 = {Collapsed = 1, Open = 2}
local u27 = {Pointer = 1, Touch = 2, Gamepad = 3}
local u28 = {
    "delivered",
    "started",
    "step_shown",
    "step_advanced",
    "skipped",
    "completed",
    "abandoned",
    "interrupted",
    "restarted",
}
local u38 = {
    [v1.TooltipHiddenTimeout] = "tooltip_hidden_timeout",
    [v1.UserChanged] = "user_changed",
    [v1.HostUnmounted] = "host_unmounted",
    [v1.BreakpointLost] = "breakpoint_lost",
    [v1.DeepLink] = "deep_link",
}
local u49 = {
    eventName = "splitPaneTourEvent",
    description = "Split Pane educational tour lifecycle, from delivery through its ending.",
}
u49.backends = {LoggingProtocol.TelemetryBackends.EventIngest}
u49.throttlingPercentage = game:DefineFastInt("SplitPaneTourEventTelemetryThrottleHundredthsPercent", 10000)
u49.lastUpdated = {2026, 10, 13}
local u63 = {
    eventName = "SplitPane_TourEvent",
    description = "Split Pane educational tour lifecycle events by type and end reason.",
}
u63.backends = {LoggingProtocol.TelemetryBackends.Counter}
u63.lastUpdated = {2026, 10, 13}
local u71 = {Enum.TelemetryStandardizedField.AddOsInfo}
local u73 = nil

local function getInputMode() -- Line: 83; upvalues: Responsive (val)
    local v1 = Responsive.GetInputModeStore(false).getPreferredInputType(false)

    if v1 == Responsive.Input.Directional then
        return 3
    end

    if v1 == Responsive.Input.Touch then
        return 2
    end

    return 1
end

local function getPaneState(a1) -- Line: 91; types: a1: boolean
    if a1 then
        return 1
    end

    return 2
end

local function getOrCreateRun() -- Line: 95; upvalues: u73 (ref), HttpService (val)
    if u73 == nil then
        u73 = {hasStarted = false, didTourOpenPane = false, id = HttpService:GenerateGUID(false)}
    end

    return u73
end

local function log(a1, a2)
    -- Line: 103
    -- upvalues: u73 (ref), HttpService (val), Display (val), Responsive (val), u27 (val), TelemetryService (val)
    -- upvalues: u49 (val), u71 (val), u63 (val), u28 (val), u38 (val)
    -- types: a1: number, a2: table
    if u73 == nil then
        u73 = {hasStarted = false, didTourOpenPane = false, id = HttpService:GenerateGUID(false)}
    end

    local v1 = u73
    local v2 = Display.GetDisplayStore(false)
    local v3 = v2.getPlatformScale(false)
    local v4 = table.clone(a2)
    v4.tour_run_id = v1.id
    v4.event_type = a1
    local v5 = Responsive.GetInputModeStore(false).getPreferredInputType(false)
    local Gamepad = if v5 ~= Responsive.Input.Directional then
        if v5 ~= Responsive.Input.Touch then u27.Pointer else u27.Touch
    else
        u27.Gamepad
    v4.input_mode = Gamepad
    v4.start_pane_state = v1.startPaneState
    v4.viewport_width = math.round((v2.getDesignSpaceViewportWidth(false)))
    v4.viewport_height = math.round(v2.getViewportSize(false).Y / (if not v3 then 1 else if not (v3 > 0) then 1 else v3))

    TelemetryService:LogEvent(
        u49,
        {standardizedFields = u71, customFields = v4}
    )

    TelemetryService:LogCounter(
        u63,
        {
            customFields = {
                event_type = u28[a1],
                end_reason = if a2.end_reason == nil then "none" else u38[a2.end_reason],
            },
        },
        1
    )
end

local function getStepDurationMs() -- Line: 128; upvalues: u73 (ref)
    local stepShownAt = if u73 == nil then nil else u73.stepShownAt

    if stepShownAt ~= nil then
        return (math.round(((os.clock()) - stepShownAt) * 1000))
    end

    return nil
end

return {
    EndReason = v1,
    logDelivered = function(a1) -- Line: 138; upvalues: u73 (ref), log (val); types: a1: number
        if u73 ~= nil and u73.hasStarted then
            return
        end

        u73 = nil
        log(
            1,
            {total_steps = a1}
        )
    end,
    logStepShown = function(a1, a2, a3)
        -- Line: 148
        -- upvalues: u73 (ref), HttpService (val), u26 (val), log (val)
        -- types: a1: number, a2: number, a3: boolean
        if u73 == nil then
            u73 = {hasStarted = false, didTourOpenPane = false, id = HttpService:GenerateGUID(false)}
        end

        local v1 = u73

        if a1 ~= 1 then
            if a1 == 1 and v1.interruptedAtStep ~= nil then
                log(
                    9,
                    {
                        step_index = a1,
                        total_steps = a2,
                        interrupted_at_step = v1.interruptedAtStep,
                    }
                )
            end
        elseif not v1.hasStarted then
            v1.hasStarted = true
            local Collapsed = if not a3 then u26.Open else u26.Collapsed
            v1.startPaneState = Collapsed

            log(
                2,
                {step_index = a1, total_steps = a2}
            )
        elseif a1 == 1 and v1.interruptedAtStep ~= nil then
            log(
                9,
                {
                    step_index = a1,
                    total_steps = a2,
                    interrupted_at_step = v1.interruptedAtStep,
                }
            )
        end

        v1.interruptedAtStep = nil
        v1.stepShownAt = os.clock()

        log(
            3,
            {step_index = a1, total_steps = a2}
        )
    end,
    logStepAdvanced = function(a1, a2, a3)
        -- Line: 167
        -- upvalues: u73 (ref), HttpService (val), log (val)
        -- types: a1: number, a2: number, a3: boolean
        if a3 then
            if u73 == nil then
                u73 = {hasStarted = false, didTourOpenPane = false, id = HttpService:GenerateGUID(false)}
            end

            u73.didTourOpenPane = true
        end

        local v1 = {step_index = a1, total_steps = a2}
        local stepShownAt = if u73 == nil then nil else u73.stepShownAt
        v1.step_duration_ms = if stepShownAt == nil then
            nil
        else
            math.round(((os.clock()) - stepShownAt) * 1000)

        log(4, v1)
    end,
    logInterrupted = function(a1, a2) -- Line: 179; upvalues: u73 (ref), log (val); types: a1: number, a2: number
        if u73 ~= nil and u73.hasStarted then
            local v1 = u73
            v1.interruptedAtStep = a1
            v1.stepShownAt = nil

            log(
                8,
                {step_index = a1, total_steps = a2, interrupted_at_step = a1}
            )
        end
    end,
    logUserEnded = function(a1, a2, a3, a4)
        -- Line: 191
        -- upvalues: log (val), u73 (ref), u26 (val), HttpService (val)
        -- types: a1: boolean, a2: number, a3: number, a4: boolean
        local v1 = {step_index = a2, total_steps = a3}
        local stepShownAt = if u73 == nil then nil else u73.stepShownAt
        v1.step_duration_ms = if stepShownAt == nil then
            nil
        else
            math.round(((os.clock()) - stepShownAt) * 1000)
        local Collapsed = if not a4 then u26.Open else u26.Collapsed
        v1.end_pane_state = Collapsed

        if u73 == nil then
            u73 = {hasStarted = false, didTourOpenPane = false, id = HttpService:GenerateGUID(false)}
        end

        v1.did_tour_open_pane = u73.didTourOpenPane
        log(if not a1 then 5 else 6, v1)

        u73 = nil
    end,
    logAbandoned = function(a1, a2, a3, a4)
        -- Line: 209
        -- upvalues: u73 (ref), log (val), u26 (val)
        -- types: a1: number, a2: number, a3: number, a4: boolean
        if u73 == nil then
            return
        end

        local v1 = {step_index = if not (a2 > 0) then nil else a2, total_steps = a3}
        local Collapsed = if not a4 then u26.Open else u26.Collapsed
        v1.end_pane_state = Collapsed
        v1.end_reason = a1
        v1.did_tour_open_pane = u73.didTourOpenPane
        v1.interrupted_at_step = u73.interruptedAtStep

        log(7, v1)

        u73 = nil
    end,
}