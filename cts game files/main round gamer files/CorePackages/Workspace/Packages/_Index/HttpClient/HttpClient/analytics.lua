-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HttpClient.HttpClient.analytics
-- Decompile time: 3.56 ms

local TelemetryService = game:GetService("TelemetryService")
require(script.Parent.types)

local v1 = game:DefineFastInt("LuaHttpClientRequestTimerEventHundredthsPercent", 0)
game:DefineFastInt("LuaHttpClientRequestStatusEventHundredthsPercent", 0)
game:DefineFastInt("LuaHttpClientPayloadSizeEventHundredthsPercent", 0)

local function shouldSample(a1) -- Line: 18
    if a1 <= 0 then
        return false
    end

    if a1 >= 10000 then
        return true
    end

    return math.random(1, 10000) <= a1
end

local u29 = {
    eventName = "LuaHttpClient_RequestTimer",
    description = "Duration for lua-apps http-client HTTP requests, bucketed by analyticsKey",
    lastUpdated = {26, 5, 29},
    backends = {"Points", "EventIngest"},
    throttlingPercentage = v1,
}
local u37 = {
    eventName = "LuaHttpClient_RequestStatus",
    description = "Status code + final state for lua-apps http-client HTTP requests",
    lastUpdated = {26, 5, 29},
    backends = {"RobloxTelemetryCounter"},
}
local u44 = {
    eventName = "LuaHttpClient_PayloadSize",
    description = "Response payload size for lua-apps http-client HTTP requests",
    lastUpdated = {26, 5, 29},
    backends = {"RobloxTelemetryStat"},
}
local u51 = {
    [Enum.HttpError.OK] = "OK",
    [Enum.HttpError.InvalidUrl] = "InvalidUrl",
    [Enum.HttpError.DnsResolve] = "DnsResolve",
    [Enum.HttpError.ConnectFail] = "ConnectFail",
    [Enum.HttpError.OutOfMemory] = "OutOfMemory",
    [Enum.HttpError.TimedOut] = "TimedOut",
    [Enum.HttpError.TooManyRedirects] = "TooManyRedirects",
    [Enum.HttpError.InvalidRedirect] = "InvalidRedirect",
    [Enum.HttpError.NetFail] = "NetFail",
    [Enum.HttpError.Aborted] = "Aborted",
    [Enum.HttpError.SslConnectFail] = "SslConnectFail",
    [Enum.HttpError.SslVerificationFail] = "SslVerificationFail",
    [Enum.HttpError.Unknown] = "Unknown",
}

local function payloadSizeOf(a1) -- Line: 66
    if typeof(a1) == "buffer" then
        return buffer.len(a1)
    end

    if typeof(a1) == "string" then
        return (string.len(a1))
    end

    return nil
end

local u79 = {
    "DurationInQueue",
    "DurationNameLookup",
    "DurationConnect",
    "DurationSSLHandshake",
    "DurationMakeRequest",
    "DurationReceiveResponse",
    "RoundTripTime",
}

return {
    defaultAnalytics = function(a1, a2, a3, a4, a5, a6)
        -- Line: 87
        -- upvalues: u79 (val), TelemetryService (val), u29 (val), u37 (val), u51 (val), u44 (val)
        -- types: a1: string, a3: string, a5: number
        local v1
        local v2 = {analyticsKey = a1, method = a2, durationMs = a5, status = a6}

        if a4 and a4.stats then
            local v3

            for i, j in u79 do
                v3 = a4.stats[j]

                if typeof(v3) == "number" then
                    v2[j] = v3 * 1000
                end
            end

            local WasRequestRetried = a4.stats.WasRequestRetried

            if typeof(WasRequestRetried) == "number" then
                v2.WasRequestRetried = WasRequestRetried
            end
        end

        local v4 = {customFields = v2}
        local v5 = {Enum.TelemetryStandardizedField.AddOsInfo}
        v4.standardizedFields = v5

        TelemetryService:LogEvent(u29, v4)

        local FastInt = game:GetFastInt("LuaHttpClientRequestStatusEventHundredthsPercent")

        if if not (FastInt <= 0) then
            if not (FastInt >= 10000) then math.random(1, 10000) <= FastInt else true
        else
            false then
            v4 = {}
            v5 = {analyticsKey = a1, method = a2, status = a6}
            v5.statusCode = a4 and a4.statusCode or "unknown"
            v5.httpError = if not a4 then
                nil
            else
                if not a4.httpError then nil else u51[a4.httpError]
            v4.customFields = v5

            TelemetryService:LogCounter(u37, v4)
        end

        if not a4 then
            v1 = nil
        else
            local responseBody = a4.responseBody
            v1 = if typeof(responseBody) ~= "buffer" then
                if typeof(responseBody) ~= "string" then nil else string.len(responseBody)
            else
                buffer.len(responseBody)
        end

        if v1 ~= nil then
            local FastInt_2 = game:GetFastInt("LuaHttpClientPayloadSizeEventHundredthsPercent")

            if if not (FastInt_2 <= 0) then
                if not (FastInt_2 >= 10000) then math.random(1, 10000) <= FastInt_2 else true
            else
                false then
                TelemetryService:LogStat(
                    u44,
                    {customFields = {analyticsKey = a1}},
                    v1
                )
            end
        end
    end,
}