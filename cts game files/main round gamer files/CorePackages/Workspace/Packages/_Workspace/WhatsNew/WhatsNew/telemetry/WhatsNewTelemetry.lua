-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew.telemetry.WhatsNewTelemetry
-- Decompile time: 5.52 ms

local TelemetryService = game:GetService("TelemetryService")
local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Parent = WhatsNew.Parent
local LoggingProtocol = require(Parent.LoggingProtocol)

require(WhatsNew.Types)

local EventIngest = LoggingProtocol.TelemetryBackends.EventIngest
local v1 = game:DefineFastInt("WhatsNewTelemetryThrottleHundredthsPercent", 10000)
local u31 = {
    tourtipInteraction = {
        eventName = "whatsNewTourtipInteraction",
        description = "Fires for tourtip impressions, clicks, dismissals, and skipped steps",
        links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/coreui/whatsnew/tourtip_interaction.proto",
        backends = {EventIngest},
        throttlingPercentage = v1,
        lastUpdated = {2026, 7, 6},
    },
}
u31.tourLifecycle = {
    eventName = "whatsNewTourLifecycle",
    description = "Fires for tour session lifecycle transitions",
    links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/coreui/whatsnew/tour_lifecycle.proto",
    backends = {EventIngest},
    throttlingPercentage = v1,
    lastUpdated = {2026, 7, 6},
}
local u46 = {
    Enum.TelemetryStandardizedField.AddPlaceId,
    Enum.TelemetryStandardizedField.AddUniverseId,
    Enum.TelemetryStandardizedField.AddPlaySessionId,
}
local u50 = {
    Events = u31,
    InteractionType = {IMPRESSION = 1, CLICK = 2, DISMISS = 3, SKIP = 4},
    Button = {NEXT = 1, BACK = 2, CLOSE = 3},
    SkipReason = {TOUR_ENDED_EARLY = 1},
    LifecycleType = {TOUR_STARTED = 1, TOUR_COMPLETED = 2, TOUR_STOPPED = 3},
    StopReason = {DISMISS = 1, ABORT = 2},
    StartContext = {ROOT = 1, GATEWAY = 2, IDLE = 3},
}

function u50.buildTourSessionFields(a1) -- Line: 118
    local currentScopeTour = a1.currentScopeTour
    return {
        screen_scope_id = a1.screenScopeId,
        scope_id = if currentScopeTour == nil then nil else currentScopeTour.id,
        root_array = a1.activeTourType,
        global_step_index = a1.globalStepIndex,
        global_total_steps = a1.globalTotalSteps,
    }
end

function u50.logTourtipInteraction(a1, a2, a3, a4, a5)
    -- Line: 129
    -- upvalues: u50 (val), TelemetryService (val), u31 (val), u46 (val)
    -- types: a1: number, a2: string, a3: number?, a5: number?
    local v1 = u50.buildTourSessionFields(a4)
    v1.entry_id = a2
    v1.interaction_type = a1
    v1.button = a3
    local currentEntry = a4.currentEntry

    if currentEntry ~= nil and a2 == currentEntry.id then
        v1.is_gateway = currentEntry.gateway ~= nil
    end

    if a5 ~= nil then
        v1.skip_reason = a5
    end

    TelemetryService:LogEvent(
        u31.tourtipInteraction,
        {standardizedFields = u46, customFields = v1}
    )
end

function u50.logTourLifecycle(a1, a2, a3, a4)
    -- Line: 156
    -- upvalues: u50 (val), TelemetryService (val), u31 (val), u46 (val)
    -- types: a1: number, a3: number?, a4: number?
    local v1 = u50.buildTourSessionFields(a2)
    v1.lifecycle_type = a1

    if a3 ~= nil then
        v1.stop_reason = a3
    end

    if a4 ~= nil then
        v1.start_context = a4
    end

    TelemetryService:LogEvent(
        u31.tourLifecycle,
        {standardizedFields = u46, customFields = v1}
    )
end

return u50