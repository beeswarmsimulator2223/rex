-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredTilesTelemetry.SponsoredTilesTelemetry.TwoByOneTileTelemetry
-- Decompile time: 1.71 ms

local TelemetryService = game:GetService("TelemetryService")
local u5 = {
    Enum.TelemetryStandardizedField.AddOsInfo,
    Enum.TelemetryStandardizedField.AddSessionInfo,
}
local u8 = {
    eventName = "TwoByOneTileActivated",
    description = "Counter for TwoByOneTileActivated events.",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 1, 16},
}
local u15 = {
    eventName = "TwoByOneTileCtaActivated",
    description = "Counter for TwoByOneTileCtaActivated events.",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 2, 23},
}
local u22 = {
    eventName = "TwoByOneTileGameJoinInitiated",
    description = "Counter for TwoByOneTileGameJoinInitiated events.",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 1, 16},
}
local u29 = {
    eventName = "TwoByOneTileViewGameDetailsActivated",
    description = "Counter for TwoByOneTileViewGameDetailsActivated events.",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 2, 19},
}

return {
    logTwoByOneTileActivated = function() -- Line: 46; upvalues: TelemetryService (val), u8 (val), u5 (val)
        TelemetryService:LogCounter(
            u8,
            {standardizedFields = u5, customFields = {}},
            1
        )
    end,
    logTwoByOneTileCtaActivated = function() -- Line: 54; upvalues: TelemetryService (val), u15 (val), u5 (val)
        TelemetryService:LogCounter(
            u15,
            {standardizedFields = u5, customFields = {}},
            1
        )
    end,
    logTwoByOneTileGameJoinInitiated = function() -- Line: 62; upvalues: TelemetryService (val), u22 (val), u5 (val)
        TelemetryService:LogCounter(
            u22,
            {standardizedFields = u5, customFields = {}},
            1
        )
    end,
    logTwoByOneTileViewGameDetailsActivated = function() -- Line: 70; upvalues: TelemetryService (val), u29 (val), u5 (val)
        TelemetryService:LogCounter(
            u29,
            {standardizedFields = u5, customFields = {}},
            1
        )
    end,
}