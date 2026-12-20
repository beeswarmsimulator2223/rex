-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.UXFlow.DynamicReportV2InExp.useDynamicInExpConfig
-- Decompile time: 7.40 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local useRoactService = require(Parent.RobloxAppHooks).useRoactService

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local AbuseVector = require(GenericAbuseReporting.Enums.AbuseVector)
local analyticsService = require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)
local fetchConfigWithAttributes = require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.fetchConfigWithAttributes)

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.inExperienceConfig)

local FFlagAbuseReportImproveErrorEvents = require(GenericAbuseReporting.Flags.FFlagAbuseReportImproveErrorEvents)
local formatErrorDetailForAnalytics = analyticsService.formatErrorDetailForAnalytics
local getNewRunId = (require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.reducer)).getNewRunId
local sendAnalyticsEvent = analyticsService.sendAnalyticsEvent
local TelemetryEventType = analyticsService.TelemetryEventType
local InExperience = AbuseVector.InExperience

local function getCacheKey(a1, a2) -- Line: 38; types: a1: string
    local v1
    local v2 = {}

    for k in pairs(a2) do
        table.insert(v2, k)
    end

    table.sort(v2)

    local v3 = {a1}

    for i, v in ipairs(v2) do
        v1 = tostring(a2[v])
        table.insert(v3, v .. "=" .. v1)
    end

    return table.concat(v3, ":")
end

local u63 = nil

return {
    CONFIG_CACHE_TTL_MS = 1800000,
    useDynamicInExpConfig = function(a1, a2)
        -- Line: 77
        -- upvalues: useRoactService (val), RoactNetworking (val), getCacheKey (val), InExperience (val), React (val)
        -- upvalues: u63 (ref), sendAnalyticsEvent (val), TelemetryEventType (val), fetchConfigWithAttributes (val)
        -- upvalues: getNewRunId (val), FFlagAbuseReportImproveErrorEvents (val), formatErrorDetailForAnalytics (val)
        -- upvalues: Dash (val)
        -- types: a1: boolean
        local u4 = useRoactService(RoactNetworking)
        local u8 = getCacheKey(InExperience, a2)
        local v1, u13 = React.useState(nil)
        local v2, u18 = React.useState(false)
        local u22 = React.useRef(0)
        local data = if not v1 then nil else v1.data

        if v1 and v1.key ~= u8 then
            data = nil
        end

        local v3 = {u4, a1, a2, u8}
        React.useEffect(
            function()
                -- Line: 92
                -- upvalues: a1 (val), u13 (val), a2 (val), u63 (upval), u8 (val), u18 (val), sendAnalyticsEvent (upval)
                -- upvalues: InExperience (upval), TelemetryEventType (upval), u22 (val)
                -- upvalues: fetchConfigWithAttributes (upval), u4 (val), getNewRunId (upval)
                -- upvalues: FFlagAbuseReportImproveErrorEvents (upval), formatErrorDetailForAnalytics (upval)
                -- upvalues: Dash (upval)
                if not a1 then
                    u13(nil)
                    return
                end

                local experienceTargetId = a2.experienceTargetId
                local UnixTimestampMillis_2 = (DateTime.now()).UnixTimestampMillis

                if u63
                    and u63.key == u8
                    and UnixTimestampMillis_2 - u63.fetchedAtMs <= 1800000 then
                    u13({key = u8, data = u63.data})
                    u18(false)

                    sendAnalyticsEvent(
                        {
                            run_id = "unknown",
                            total_duration = 0,
                            abuse_vector = InExperience,
                            target_id = experienceTargetId,
                            path = {},
                            config_name = u63.data.name,
                        },
                        {
                            sub_event_type = TelemetryEventType.ConfigLoaded,
                            config_load_detail = {load_duration_ms = 0, cache_hit = true, retry_count = 0},
                        }
                    )

                    return
                end

                local u40 = u22.current + 1
                u22.current = u40

                u13(nil)
                u18(false)

                local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
                ;((fetchConfigWithAttributes(u4, InExperience, a2)):andThen(function(a1)
                    -- Line: 140
                    -- upvalues: u22 (upval), u40 (val), u63 (upval), u8 (upval), u13 (upval)
                    -- upvalues: sendAnalyticsEvent (upval), InExperience (upval), experienceTargetId (val)
                    -- upvalues: TelemetryEventType (upval), UnixTimestampMillis (val)
                    if u22.current ~= u40 then
                        return
                    end

                    local responseBody = a1.responseBody
                    u63 = {
                        key = u8,
                        data = responseBody,
                        fetchedAtMs = DateTime.now().UnixTimestampMillis,
                    }

                    u13({key = u8, data = responseBody})

                    sendAnalyticsEvent(
                        {
                            run_id = "unknown",
                            total_duration = 0,
                            abuse_vector = InExperience,
                            target_id = experienceTargetId,
                            path = {},
                            config_name = responseBody.name,
                        },
                        {
                            sub_event_type = TelemetryEventType.ConfigLoaded,
                            config_load_detail = {
                                cache_hit = false,
                                retry_count = 0,
                                load_duration_ms = DateTime.now().UnixTimestampMillis - UnixTimestampMillis,
                            },
                        }
                    )
                end)):catch(function(a1)
                    -- Line: 166
                    -- upvalues: u22 (upval), u40 (val), u18 (upval), sendAnalyticsEvent (upval), InExperience (upval)
                    -- upvalues: experienceTargetId (val), getNewRunId (upval), TelemetryEventType (upval)
                    -- upvalues: FFlagAbuseReportImproveErrorEvents (upval), formatErrorDetailForAnalytics (upval)
                    -- upvalues: Dash (upval)
                    if u22.current ~= u40 then
                        return
                    end

                    warn("Failed to fetch Dynamic Report V2 config:", a1)
                    u18(true)

                    sendAnalyticsEvent(
                        {
                            total_duration = 0,
                            abuse_vector = InExperience,
                            target_id = experienceTargetId,
                            run_id = getNewRunId(),
                            path = {},
                        },
                        {
                            sub_event_type = TelemetryEventType.Error,
                            error_detail = if not FFlagAbuseReportImproveErrorEvents then
                                {
                                    error_message = "Failed to fetch config: "
                                        .. string.sub(
                                            Dash.pretty(
                                                a1,
                                                {depth = 2}
                                            ),
                                            1,
                                            256
                                        ),
                                }
                            else
                                formatErrorDetailForAnalytics("Failed to fetch config", a1),
                        }
                    )
                end)
            end,
            v3
        )

        return {config = data, hasError = v2, setHasError = u18, abuseVector = InExperience}
    end,
    clearCacheForTesting = function() -- Line: 54; upvalues: u63 (ref)
        u63 = nil
    end,
}