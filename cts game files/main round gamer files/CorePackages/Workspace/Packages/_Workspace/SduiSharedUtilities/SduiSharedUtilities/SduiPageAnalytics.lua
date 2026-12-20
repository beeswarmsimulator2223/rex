-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiPageAnalytics
-- Decompile time: 6.97 ms

local TelemetryService = game:GetService("TelemetryService")
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")

require(SduiSharedUtilities.ImageShare.ImageShareError)
require(SduiSharedUtilities.SduiIntegrationTypes)

local v1 = game:DefineFastInt("SduiPageTimerEventHundredthsPercent", 0)
local v2 = game:DefineFastInt("SduiLoadMoreFromApiEventHundredthsPercent", 0)
local u29 = {
    eventName = "Sdui_PageLoadTimer",
    description = "Duration for sdui page loading, network requests",
    lastUpdated = {25, 11, 18},
    backends = {"Points", "EventIngest"},
    throttlingPercentage = v1,
}
local u37 = {
    eventName = "Sdui_LoadMoreFromApi",
    description = "Event log for pagination request",
    lastUpdated = {26, 1, 9},
    backends = {"Points", "EventIngest"},
    throttlingPercentage = v2,
}
local u45 = {
    eventName = "Sdui_PageStatus",
    description = "Status code for sdui page requests",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {25, 11, 18},
}
local u52 = {
    eventName = "Sdui_PagePayloadSize",
    description = "Payload size for sdui page requests",
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {25, 11, 19},
}
local u59 = {
    eventName = "Sdui_RequestOutcome",
    description = "Terminal outcome of sdui page requests, bucketed by endpoint",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 8, 31},
}
local u66 = {
    eventName = "Sdui_RequestRetry",
    description = "Retry attempts for sdui page requests, bucketed by endpoint",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 8, 31},
}
local u74 = {
    [Enum.HttpError.OK] = "OK",
    [Enum.HttpError.InvalidUrl] = "InvalidUrl",
    [Enum.HttpError.DnsResolve] = "DnsResolve",
    [Enum.HttpError.ConnectFail] = "ConnectFail",
    [Enum.HttpError.OutOfMemory] = "OutOfMemory",
    [Enum.HttpError.TimedOut] = "Timedout",
    [Enum.HttpError.TooManyRedirects] = "TooManyRedirects",
    [Enum.HttpError.InvalidRedirect] = "InvalidRedirect",
    [Enum.HttpError.NetFail] = "NetFail",
    [Enum.HttpError.Aborted] = "Aborted",
    [Enum.HttpError.SslConnectFail] = "SslConnectFail",
    [Enum.HttpError.SslVerificationFail] = "SslVerificationFail",
    [Enum.HttpError.Unknown] = "Unknown",
}
local u105 = {
    eventName = "Sdui_MissingRoot",
    description = "Mounted SDUI content has no root after the request deadline and grace period",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 10, 5},
}
local u113 = {
    eventName = "Sdui_StaleResponseDiscarded",
    description = "SDUI response work discarded after the authenticated account changed",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 10, 6},
}
local u121 = {
    eventName = "Sdui_ImageShareFunnel",
    description = "One row per step of an SDUI image share, joined on shareFlowId",
    throttlingPercentage = 10000,
    backends = {"EventIngest"},
    lastUpdated = {26, 12, 9},
}

return {
    sendLoadTimerEvent = function(a1) -- Line: 85; upvalues: TelemetryService (val), u29 (val); types: a1: table
        TelemetryService:LogEvent(
            u29,
            {
                customFields = a1,
                standardizedFields = {Enum.TelemetryStandardizedField.AddOsInfo},
            }
        )
    end,
    sendPageStatusEvent = function(a1, a2, a3)
        -- Line: 108
        -- upvalues: TelemetryService (val), u45 (val), u74 (val)
        -- types: a1: string, a2: number?
        TelemetryService:LogCounter(
            u45,
            {
                customFields = {
                    pageKey = a1,
                    statusCode = a2 or "unknown",
                    httpError = if not a3 then nil else u74[a3],
                },
            }
        )
    end,
    sendPagePayloadSizeEvent = function(a1, a2) -- Line: 118; upvalues: TelemetryService (val), u52 (val); types: a1: string
        if typeof(a2) == "buffer" then
            TelemetryService:LogStat(
                u52,
                {customFields = {pageKey = a1}},
                (buffer.len(a2))
            )
            return
        end

        if typeof(a2) ~= "string" then
            return
        end

        TelemetryService:LogStat(
            u52,
            {customFields = {pageKey = a1}},
            (string.len(a2))
        )
    end,
    sendLoadMoreEvent = function(a1) -- Line: 259; upvalues: TelemetryService (val), u37 (val); types: a1: string
        TelemetryService:LogEvent(
            u37,
            {
                customFields = {surfaceKey = a1},
                standardizedFields = {Enum.TelemetryStandardizedField.AddOsInfo},
            }
        )
    end,
    sendRequestOutcomeCounter = function(a1, a2, a3, a4, a5)
        -- Line: 139
        -- upvalues: TelemetryService (val), u59 (val), u74 (val)
        -- types: a1: string, a2: string, a3: string, a4: number?
        local v1 = {}
        local v2 = {pageKey = a1, endpoint = a2, outcome = a3, statusCode = a4 or "unknown"}
        v2.httpError = if a5 == nil then
            nil
        else
            if a5 == Enum.HttpError.OK then nil else u74[a5]
        v1.customFields = v2

        TelemetryService:LogCounter(u59, v1)
    end,
    sendRequestRetryCounter = function(a1, a2, a3)
        -- Line: 161
        -- upvalues: TelemetryService (val), u66 (val)
        -- types: a1: string, a2: string, a3: number
        TelemetryService:LogCounter(
            u66,
            {customFields = {pageKey = a1, endpoint = a2, attempt = a3}}
        )
    end,
    sendMissingRoot = function(a1, a2, a3)
        -- Line: 178
        -- upvalues: TelemetryService (val), u105 (val)
        -- types: a1: string, a2: string, a3: boolean
        local v1 = {}
        local v2 = {surface = a1}
        v2.status = if a2 == "Ready" then
            a2
        else
            if a2 == "NotReady" then a2 else if a2 ~= "Failed" then "unknown" else a2
        v2.inFlight = tostring(a3)
        v1.customFields = v2
        v1.standardizedFields = {Enum.TelemetryStandardizedField.AddOsInfo}

        TelemetryService:LogCounter(u105, v1)
    end,
    sendStaleResponseDiscarded = function(a1, a2, a3)
        -- Line: 198
        -- upvalues: TelemetryService (val), u113 (val)
        -- types: a1: string, a2: string, a3: string
        TelemetryService:LogCounter(
            u113,
            {
                customFields = {surface = a1, mode = a2, stage = a3},
                standardizedFields = {Enum.TelemetryStandardizedField.AddOsInfo},
            }
        )
    end,
    sendImageShareFunnelEvent = function(a1) -- Line: 249; upvalues: TelemetryService (val), u121 (val); types: a1: table
        TelemetryService:LogEvent(
            u121,
            {
                customFields = a1,
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddOsInfo,
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                },
            }
        )
    end,
}