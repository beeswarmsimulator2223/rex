-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Analytics.analyticsService
-- Decompile time: 21.70 ms

local u75
local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local HttpService = game:GetService("HttpService")
local LocalPlayer = game:GetService("Players").LocalPlayer
local RunService = game:GetService("RunService")
local TelemetryService = game:GetService("TelemetryService")
local Dash = require(Parent.Dash)
local FFlagAbuseReportImproveErrorEvents = require(GenericAbuseReporting.Flags.FFlagAbuseReportImproveErrorEvents)
local u37 = {"errorMessage", "message", "error"}

local function getBoundedUtf8String(a1, a2) -- Line: 96; types: a2: number
    local v1 = tostring(a1)

    if utf8.len(v1) == nil then
        return nil
    end

    if #v1 <= a2 then
        return v1
    end

    return (string.sub(v1, 1, (utf8.offset(v1, 0, a2 + 1)) - 1))
end

local function setBoundedMetadata(a1, a2, a3) -- Line: 109; types: a1: table, a2: string
    if a3 ~= nil then
        local v1 = tostring(a3)
        local v2 = if utf8.len(v1) == nil then
            nil
        else
            if not (#v1 <= 1000) then
                string.sub(v1, 1, (utf8.offset(v1, 0, 1001)) - 1)
            else
                v1

        if v2 ~= nil then
            a1[a2] = v2
        end
    end
end

local function getFallbackErrorMessage(a1) -- Line: 118; upvalues: u37 (val)
    local v1

    if type(a1) ~= "table" then
        return nil
    end

    for i, j in u37 do
        v1 = a1[j]

        if type(v1) == "string" then
            return v1
        end
    end

    return nil
end

local function getHeader(a1, a2) -- Line: 132; types: a2: string
    if type(a1) ~= "table" then
        return nil
    end

    local v1 = string.lower(a2)

    for i, j in a1 do
        if type(i) == "string" and string.lower(i) == v1 then
            return j
        end
    end

    return nil
end

local function setBoundedNumericHeaderMetadata(a1, a2, a3, a4)
    -- Line: 146
    -- upvalues: getHeader (val)
    -- types: a1: table, a2: string, a4: string
    local v1 = tonumber((getHeader(a3, a4)))

    if v1 and v1 ~= nil then
        local v2 = tostring(v1)
        local v3 = if utf8.len(v2) == nil then
            nil
        else
            if not (#v2 <= 1000) then
                string.sub(v2, 1, (utf8.offset(v2, 0, 1001)) - 1)
            else
                v2

        if v3 ~= nil then
            a1[a2] = v3
        end
    end
end

local function isArray(a1) -- Line: 248; types: a1: table
    local v1 = 0

    for i in a1 do
        v1 = v1 + 1
    end

    local v2 = false

    if v1 == #a1 then
        v2 = v1 > 0
    end

    return v2
end

local function flattenForTelemetry(a1) -- Line: 261; types: a1: table
    local v1, v2, v3, v4
    local v5 = {}
    local v6 = nil
    local v7 = nil

    for i, j in a1, v6, v7 do
        if type(j) ~= "table" then
            v5[i] = (tostring(j))
        else
            v4 = 0
            v1 = nil

            for k in j, v1 do
                v4 = v4 + 1
            end

            v3 = false

            if v4 == #j then
                v3 = v4 > 0
            end

            if not v3 then
                for n, m in j do
                    v2 = tostring(n)
                    v5[v2] = (tostring(m))
                end
            else
                v3 = {}

                for i5, i6 in j do
                    table.insert(v3, (tostring(i6)))
                end

                v1 = table.concat(v3, ", ")
                v5[i] = "[" .. v1 .. "]"
            end
        end
    end

    return v5
end

local u49 = {
    eventName = "DynamicAbuseReportEventV2",
    description = "Event to track dynamic abuse report v2",
    links = "https://github.rbx.com/Roblox/proto-schemas/pull/13201",
    lastUpdated = {2026, 9, 10},
    backends = {"EventIngest", "Points"},
}
u49.throttlingPercentage = game:DefineFastInt("DynamicAbuseReportV2ThrottleHundredthsPercent", 0)

local function getCoreScriptVersion() -- Line: 303; upvalues: RunService (val)
    if not game:GetEngineFeature("CoreScriptVersionEnabled") then
        return nil
    end

    local success, err = pcall(function() -- Line: 308; upvalues: RunService (upval)
        return RunService:GetCoreScriptVersion()
    end)

    if success then
        return err
    end

    return nil
end

if game:GetEngineFeature("CoreScriptVersionEnabled") then
    local success, err = pcall(function() -- Line: 308; upvalues: RunService (val)
        return RunService:GetCoreScriptVersion()
    end)
    u75 = if not success then nil else err
else
    u75 = nil
end

return {
    sendAnalyticsEvent = function(a1, a2)
        -- Line: 317
        -- upvalues: LocalPlayer (val), u75 (val), flattenForTelemetry (val), Dash (val)
        -- upvalues: FFlagAbuseReportImproveErrorEvents (val), HttpService (val), TelemetryService (val), u49 (val)
        -- types: a1: table, a2: table
        local v1 = flattenForTelemetry(
            Dash.join(
                a1,
                a2,
                {
                    user_id = LocalPlayer and LocalPlayer.UserId or nil,
                    client_version = u75,
                }
            )
        )

        if FFlagAbuseReportImproveErrorEvents
            and a2.sub_event_type == "Error"
            and a2.error_detail.error_metadata ~= nil then
            local success, err = pcall(HttpService.JSONEncode, HttpService, a2.error_detail.error_metadata)

            if not success or type(err) ~= "string" then
                v1 = Dash.omit(
                    v1,
                    {"error_metadata"}
                )
            else
                v1.error_metadata = err
            end
        end

        TelemetryService:LogEvent(
            u49,
            {customFields = v1, eventContext = a1.abuse_vector}
        )
    end,
    TelemetryEventType = {
        ReportStarted = "OpenDialog",
        ReportAbandoned = "EarlyClose",
        ReportCompleted = "Close",
        Submit = "Submit",
        SubmitSuccess = "SubmitSuccess",
        SubmitFail = "SubmitFail",
        BackAction = "BackAction",
        NodeDone = "NodeDone",
        SelectItem = "SelectItem",
        IsUserBlockAvailable = "IsUserBlockAvailable",
        IsUserMuteAvailable = "IsUserMuteAvailable",
        DidBlockUser = "DidBlockUser",
        DidUnblockUser = "DidUnblockUser",
        DidMuteUser = "DidMuteUser",
        HelplineShown = "HelplineShown",
        HelplineOpened = "HelplineOpened",
        LinkOpened = "LinkOpened",
        Error = "Error",
        CommentInput = "CommentInput",
        TextChannelSwitch = "TextChannelSwitch",
        EmptyState = "EmptyState",
        SceneCaptureResult = "SceneCaptureResult",
        ConfigLoaded = "ConfigLoaded",
    },
    LinkOpenedSource = {Footer = "footer", NextAction = "next_action"},
    SubmitSource = {Flow = "flow", SceneSelection = "sceneSelection"},
    formatErrorDetailForAnalytics = function(a1, a2, a3)
        -- Line: 160
        -- upvalues: getHeader (val), u37 (val), Dash (val)
        -- types: a1: string, a3: table?
        local v1, v2, v3, v4
        local v5 = if type(a2) ~= "string" then nil else a2
        local v6 = {}

        if type(a2) == "table" then
            local Body_3, v7
            local StatusCode = a2.StatusCode

            if StatusCode ~= nil then
                v3 = tostring(StatusCode)
                v2 = if utf8.len(v3) == nil then
                    nil
                else
                    if not (#v3 <= 1000) then
                        string.sub(v3, 1, (utf8.offset(v3, 0, 1001)) - 1)
                    else
                        v3

                if v2 ~= nil then
                    v6.status_code = v2
                end
            end

            local HttpError = a2.HttpError

            if HttpError ~= nil then
                v3 = tostring(HttpError)
                v2 = if utf8.len(v3) == nil then
                    nil
                else
                    if not (#v3 <= 1000) then
                        string.sub(v3, 1, (utf8.offset(v3, 0, 1001)) - 1)
                    else
                        v3

                if v2 ~= nil then
                    v6.http_error = v2
                end
            end

            local IsCached = a2.IsCached

            if IsCached ~= nil then
                v3 = tostring(IsCached)
                v2 = if utf8.len(v3) == nil then
                    nil
                else
                    if not (#v3 <= 1000) then
                        string.sub(v3, 1, (utf8.offset(v3, 0, 1001)) - 1)
                    else
                        v3

                if v2 ~= nil then
                    v6.is_cached = v2
                end
            end

            local IsPrefetch = a2.IsPrefetch

            if IsPrefetch ~= nil then
                v3 = tostring(IsPrefetch)
                v2 = if utf8.len(v3) == nil then
                    nil
                else
                    if not (#v3 <= 1000) then
                        string.sub(v3, 1, (utf8.offset(v3, 0, 1001)) - 1)
                    else
                        v3

                if v2 ~= nil then
                    v6.is_prefetch = v2
                end
            end

            if a2.isJSONValid == false then
                v6.reason = "invalid_json"
            end

            local Stats = a2.Stats

            if type(Stats) == "table" then
                v2 = tonumber(Stats.RoundTripTime)

                if v2 then
                    v3 = v2 * 1000

                    if v3 ~= nil then
                        v7 = tostring(v3)
                        v4 = if utf8.len(v7) == nil then
                            nil
                        else
                            if not (#v7 <= 1000) then
                                string.sub(v7, 1, (utf8.offset(v7, 0, 1001)) - 1)
                            else
                                v7

                        if v4 ~= nil then
                            v6.round_trip_milliseconds = v4
                        end
                    end
                end

                local WasRequestRetried = Stats.WasRequestRetried

                if WasRequestRetried ~= nil then
                    v7 = tostring(WasRequestRetried)
                    v4 = if utf8.len(v7) == nil then
                        nil
                    else
                        if not (#v7 <= 1000) then
                            string.sub(v7, 1, (utf8.offset(v7, 0, 1001)) - 1)
                        else
                            v7

                    if v4 ~= nil then
                        v6.was_request_retried = v4
                    end
                end
            end

            v3 = tonumber((getHeader(a2.Headers, "Retry-After")))

            if v3 and v3 ~= nil then
                v7 = tostring(v3)
                v4 = if utf8.len(v7) == nil then
                    nil
                else
                    if not (#v7 <= 1000) then
                        string.sub(v7, 1, (utf8.offset(v7, 0, 1001)) - 1)
                    else
                        v7

                if v4 ~= nil then
                    v6.retry_after_seconds = v4
                end
            end

            v3 = tonumber((getHeader(a2.Headers, "x-envoy-upstream-service-time")))

            if v3 and v3 ~= nil then
                v7 = tostring(v3)
                v4 = if utf8.len(v7) == nil then
                    nil
                else
                    if not (#v7 <= 1000) then
                        string.sub(v7, 1, (utf8.offset(v7, 0, 1001)) - 1)
                    else
                        v7

                if v4 ~= nil then
                    v6.upstream_service_time_milliseconds = v4
                end
            end

            if next(v6) == nil then
                if type(a2) == "table" then
                    local v8
                    v2 = u37
                    v3 = nil
                    v4 = nil

                    for i, j in v2, v3, v4 do
                        v8 = a2[j]

                        if type(v8) == "string" then
                            v5 = v8
                            v6.reason = "unknown"

                            if type(a2.Body) == "string" then
                                v2 = #a2.Body

                                if v2 ~= nil then
                                    v4 = tostring(v2)
                                    v3 = if utf8.len(v4) == nil then
                                        nil
                                    else
                                        if not (#v4 <= 1000) then
                                            string.sub(v4, 1, (utf8.offset(v4, 0, 1001)) - 1)
                                        else
                                            v4

                                    if v3 ~= nil then
                                        v6.body_size_bytes = v3
                                    end
                                end
                            end

                            if a3 and a3.includeResponseBody and a2.Body ~= nil then
                                Body_3 = if type(a2.Body) ~= "string" then
                                    Dash.pretty(
                                        a2.Body,
                                        {depth = 10}
                                    )
                                else
                                    a2.Body

                                if Body_3 ~= nil then
                                    v4 = tostring(Body_3)
                                    v3 = if utf8.len(v4) == nil then
                                        nil
                                    else
                                        if not (#v4 <= 1000) then
                                            string.sub(v4, 1, (utf8.offset(v4, 0, 1001)) - 1)
                                        else
                                            v4

                                    if v3 ~= nil then
                                        v6.response_body = v3
                                    end
                                end
                            end

                            if next(v6) == nil then
                                v6.reason = "unknown"
                            end

                            if v5 ~= nil then
                                v3 = tostring(v5)
                                v2 = if utf8.len(v3) == nil then
                                    nil
                                else
                                    if not (#v3 <= 1000) then
                                        string.sub(v3, 1, (utf8.offset(v3, 0, 1001)) - 1)
                                    else
                                        v3

                                if v2 ~= nil then
                                    v6.runtime_message = v2
                                end
                            end

                            v1 = {}
                            v4 = tostring(a1)
                            v1.error_message = (if utf8.len(v4) == nil then
                                nil
                            else
                                if not (#v4 <= 1000) then
                                    string.sub(v4, 1, (utf8.offset(v4, 0, 1001)) - 1)
                                else
                                    v4)
                                or "Unknown error"
                            v1.error_metadata = v6

                            return v1
                        end
                    end
                end

                v5 = nil
                v6.reason = "unknown"
            end

            if type(a2.Body) == "string" then
                v2 = #a2.Body

                if v2 ~= nil then
                    v4 = tostring(v2)
                    v3 = if utf8.len(v4) == nil then
                        nil
                    else
                        if not (#v4 <= 1000) then
                            string.sub(v4, 1, (utf8.offset(v4, 0, 1001)) - 1)
                        else
                            v4

                    if v3 ~= nil then
                        v6.body_size_bytes = v3
                    end
                end
            end

            if a3 and a3.includeResponseBody and a2.Body ~= nil then
                Body_3 = if type(a2.Body) ~= "string" then
                    Dash.pretty(
                        a2.Body,
                        {depth = 10}
                    )
                else
                    a2.Body

                if Body_3 ~= nil then
                    v4 = tostring(Body_3)
                    v3 = if utf8.len(v4) == nil then
                        nil
                    else
                        if not (#v4 <= 1000) then
                            string.sub(v4, 1, (utf8.offset(v4, 0, 1001)) - 1)
                        else
                            v4

                    if v3 ~= nil then
                        v6.response_body = v3
                    end
                end
            end
        end

        if next(v6) == nil then
            v6.reason = "unknown"
        end

        if v5 ~= nil then
            v3 = tostring(v5)
            v2 = if utf8.len(v3) == nil then
                nil
            else
                if not (#v3 <= 1000) then
                    string.sub(v3, 1, (utf8.offset(v3, 0, 1001)) - 1)
                else
                    v3

            if v2 ~= nil then
                v6.runtime_message = v2
            end
        end

        v1 = {}
        v4 = tostring(a1)
        v1.error_message = (if utf8.len(v4) == nil then
            nil
        else
            if not (#v4 <= 1000) then
                string.sub(v4, 1, (utf8.offset(v4, 0, 1001)) - 1)
            else
                v4)
            or "Unknown error"
        v1.error_metadata = v6

        return v1
    end,
}