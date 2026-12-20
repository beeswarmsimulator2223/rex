-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.LeaderboardViewChangeTelemetry
-- Decompile time: 3.31 ms

local TelemetryService = game:GetService("TelemetryService")
local v1 = game:DefineFastInt("PlayerListReskinViewChangeTelemetryThrottleHundredthsPercent", 10000)
local v2 = {2026, 8, 13}
local u15 = {
    eventName = "coreui_playerlist_leaderboard_view_change",
    description = "Fired when the leaderboard is shown, hidden, the user switches tabs, a Friends/Global tab fails to load, or the user retries after a load error.",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
    lastUpdated = v2,
}
local u18 = {
    eventName = "coreui_playerlist_leaderboard_view_change",
    description = "Counter for leaderboard show / hide / tab-switch / load-error / retry-error view changes.",
    backends = {"RobloxTelemetryCounter"},
    throttlingPercentage = v1,
    lastUpdated = v2,
}
local u21 = nil
local u22 = false
local u23 = false

local function log(a1, a2)
    -- Line: 39
    -- upvalues: TelemetryService (ref), u15 (val), u18 (val)
    -- types: a1: string, a2: string?
    local v1 = {
        Enum.TelemetryStandardizedField.AddPlaceId,
        Enum.TelemetryStandardizedField.AddUniverseId,
        Enum.TelemetryStandardizedField.AddSessionInfo,
        Enum.TelemetryStandardizedField.AddPlaySessionId,
    }
    local v2 = {action = a1}

    if a2 ~= nil then
        v2.tab = a2
    end

    local v3 = {standardizedFields = v1, customFields = v2}
    TelemetryService:LogEvent(u15, v3)
    TelemetryService:LogCounter(u18, v3, 1)
end

return {
    logSwitchTab = function(a1) -- Line: 58; upvalues: u21 (ref), u22 (ref), log (val); types: a1: string
        u21 = a1
        u22 = true

        log("switch_tab", a1)
    end,
    logVisibility = function(a1, a2)
        -- Line: 64
        -- upvalues: u22 (ref), u23 (ref), log (val), u21 (ref)
        -- types: a1: boolean, a2: boolean?
        if a1 and a2 and not u22 then
            u23 = true
            return
        end

        u23 = false
        log(if not a1 then "hide_leaderboard" else "show_leaderboard", u21)
    end,
    logLoadError = function(a1) -- Line: 74; upvalues: log (val); types: a1: string
        log("load_error", a1)
    end,
    logRetryError = function(a1) -- Line: 78; upvalues: log (val); types: a1: string
        log("retry_error", a1)
    end,
    setCurrentTab = function(a1) -- Line: 82; upvalues: u21 (ref), u22 (ref), u23 (ref), log (val); types: a1: string?
        u22 = true

        if u23 then
            u23 = false
            log("show_leaderboard", a1)
        end
    end,
    clearCurrentTab = function() -- Line: 93; upvalues: u21 (ref), u22 (ref)
        u21 = nil
        u22 = false
    end,
    _setServicesForTesting = function(a1) -- Line: 106; upvalues: TelemetryService (ref), u21 (ref), u22 (ref), u23 (ref)
        TelemetryService = a1
        u21 = nil
        u22 = false
        u23 = false
    end,
}