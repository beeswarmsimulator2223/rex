-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Analytics.RealtimeTelemetryActionList
-- Decompile time: 23.22 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local SupportedTelemetryBackends = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends
local RealtimeEventNames = require(script.Parent.RealtimeEventNames)
local FFlagMomentsParentTimeLimit = require(MomentsCommon.Flags.FFlagMomentsParentTimeLimit)
local Telemetry = SocialLuaAnalytics.Telemetry
local u22 = {watch_tab = "watch_tab", deeplink = "deeplink", profile = "profile", flyout_menu = "flyout_menu"}

local function normalizeViewSource(a1) -- Line: 228; upvalues: u22 (val); types: a1: string
    return u22[a1] or "unknown"
end

local function normalizeRequestFailureReason(a1)
    -- Line: 232
    -- upvalues: FFlagMomentsParentTimeLimit (val)
    -- types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        if a1 ~= "requestFailed" and a1 ~= "malformedResponse" then
            if FFlagMomentsParentTimeLimit and a1 == "parentalTimeLimitReached" then
                return a1
            end

            return "unknown"
        end

        return a1
    end

    return "unknown"
end

local function normalizeMediaFailureReason(a1) -- Line: 244; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        if string.find(a1, "video load errored:", 1, true) == 1 then
            return "videoLoadErrored"
        end

        if string.find(a1, "video load failed:", 1, true) == 1 then
            return "videoLoadFailed"
        end

        if string.find(a1, "screenshot load failed:", 1, true) == 1 then
            return "screenshotLoadFailed"
        end

        return "unknown"
    end

    return "unknown"
end

local u26 = {
    reaction_add = "reaction_add",
    reaction_remove = "reaction_remove",
    share = "share",
    join = "join",
    report = "report",
    report_click = "report_click",
}

local function normalizeEngagementAction(a1) -- Line: 267; upvalues: u26 (val); types: a1: string
    return u26[a1] or "unknown"
end

local u28 = {
    create_intent = "create_intent",
    gallery_selected = "gallery_selected",
    published = "published",
    upload = "upload",
    post_review = "post_review",
}

local function normalizeCreationStep(a1) -- Line: 279; upvalues: u28 (val); types: a1: string
    return u28[a1] or "unknown"
end

local function normalizeCreationStatus(a1) -- Line: 283; types: a1: string
    if a1 ~= "success" and a1 ~= "failed" then
        return "unknown"
    end

    return a1
end

local u31 = {
    Moderated = "moderated",
    CaptureModerated = "moderated",
    UploadQuotaReached = "quota",
    Timeout = "timeout",
    StartUploadFailed = "startFailed",
    RegistrationFailed = "registrationFailed",
    PollError = "pollError",
    NetworkError = "network",
    ServerError = "serverError",
    InvalidRequest = "invalidRequest",
    GenericFailure = "generic",
}

local function normalizeUploadFailureReason(a1) -- Line: 304; upvalues: u31 (val); types: a1: string
    return u31[a1] or "unknown"
end

local u33 = {malformed = "malformed", duplicate = "duplicate", moderated = "moderated", deleted = "deleted"}

local function normalizeFilterReason(a1) -- Line: 315; upvalues: u33 (val); types: a1: string
    return u33[a1] or "unknown"
end

local u35 = {
    music = "music",
    trim = "trim",
    text_overlay = "text_overlay",
    sticker = "sticker",
    description = "description",
    tts = "tts",
}

local function normalizePublishedEditType(a1) -- Line: 328; upvalues: u35 (val); types: a1: string
    return u35[a1] or "unknown"
end

local u37 = {
    music = "music",
    trim = "trim",
    text = "text",
    sticker = "sticker",
    generateText = "generateText",
    voice = "voice",
}

local function normalizeEditTool(a1) -- Line: 341; upvalues: u37 (val); types: a1: string
    return u37[a1] or "unknown"
end

local function normalizeCaptureType(a1) -- Line: 345; types: a1: string
    if a1 ~= "screenshot" and a1 ~= "video" then
        return "unknown"
    end

    return a1
end

local function normalizeGenerateTextStatus(a1) -- Line: 349; types: a1: string
    if a1 ~= "succeeded" and a1 ~= "failed" and a1 ~= "filtered" then
        return "unknown"
    end

    return a1
end

local function normalizeCommentsSurface(a1) -- Line: 353; types: a1: string
    if a1 ~= "watch_tab" and a1 ~= "profile" then
        return "unknown"
    end

    return a1
end

local u42 = {attempted = "attempted", succeeded = "succeeded", failed = "failed"}

local function normalizeCommentsListLoadStatus(a1) -- Line: 363; upvalues: u42 (val); types: a1: string
    return u42[a1] or "unknown"
end

local u44 = {initial = "initial", pagination = "pagination", refresh = "refresh"}

local function normalizeCommentsLoadType(a1) -- Line: 373; upvalues: u44 (val); types: a1: string
    return u44[a1] or "unknown"
end

local u46 = {
    attempted = "attempted",
    success = "success",
    rejected = "rejected",
    failed = "failed",
    unknown = "unknown",
    cancelled = "cancelled",
}

local function normalizeCommentPostStatus(a1) -- Line: 386; upvalues: u46 (val); types: a1: string
    return u46[a1] or "unknown"
end

local function normalizeCommentsFailureReason(a1) -- Line: 392; types: a1: string?
    if a1 ~= nil and string.find(a1, "^unknown_") == nil then
        return a1
    end

    return "unknown"
end

local u49 = {rejected = true, failed = true, unknown = true}
local u50 = {attempted = "attempted", succeeded = "succeeded", failed = "failed"}

local function normalizeCommentRequestStatus(a1) -- Line: 408; upvalues: u50 (val); types: a1: string
    return u50[a1] or "unknown"
end

local function normalizeCommentReactionAction(a1) -- Line: 412; types: a1: string
    if a1 ~= "add" and a1 ~= "remove" then
        return "unknown"
    end

    return a1
end

local function normalizeCommentDeleteStatus(a1) -- Line: 416; upvalues: u50 (val); types: a1: string
    if a1 == "already_deleted" then
        return a1
    end

    return u50[a1] or "unknown"
end

local function normalizeCommentReportStatus(a1) -- Line: 420; types: a1: string
    if a1 == "clicked" then
        return a1
    end

    return "unknown"
end

local u55 = {
    views = "views",
    lifetime_views = "lifetime_views",
    lifetime_watch_time = "lifetime_watch_time",
    lifetime_watch_time_no_replay = "lifetime_watch_time_no_replay",
    lifetime_joins = "lifetime_joins",
}

local function normalizePostInsightsQuery(a1) -- Line: 432; upvalues: u55 (val); types: a1: string
    return u55[a1] or "unknown"
end

local function normalizePostInsightsRequestStatus(a1) -- Line: 436; types: a1: string
    if a1 ~= "success" and a1 ~= "failed" then
        return "unknown"
    end

    return a1
end

local function normalizeCommentTranslationShown(a1) -- Line: 440; types: a1: string
    if a1 ~= "translated" and a1 ~= "original" then
        return "unknown"
    end

    return a1
end

local function normalizeTimeLimitState(a1) -- Line: 444; types: a1: string
    if a1 ~= "time_up" and a1 ~= "moments_off" then
        return "unknown"
    end

    return a1
end

local u60 = {comments = "comments", reactionMilestone = "reactionMilestone", likes = "likes", rollup = "rollup"}

local function normalizeEngagementToastKind(a1) -- Line: 455; upvalues: u60 (val); types: a1: string
    return u60[a1] or "unknown"
end

local u62 = {
    opened = "opened",
    submitted = "submitted",
    result_pressed = "result_pressed",
    recommendation_pressed = "recommendation_pressed",
    closed = "closed",
}

local function normalizeSearchAction(a1) -- Line: 467; upvalues: u62 (val); types: a1: string
    return u62[a1] or "unknown"
end

local u64 = {ready = "ready", empty = "empty", failed = "failed"}

local function normalizeSearchResultStatus(a1) -- Line: 477; upvalues: u64 (val); types: a1: string
    return u64[a1] or "unknown"
end

local function formatFeedOperationInfo(a1, a2) -- Line: 481; types: a1: table, a2: function
    local v1 = {status = a1.status, feedType = a1.feedType}

    if a1.status == "failed" then
        v1.failureReason = a2(a1.failureReason)
    end

    return v1
end

local v1 = {}
v1[RealtimeEventNames.MomentsFeedLoadAttempt] = (Telemetry.new({
    description = "Counts Moments feed load attempts in real time, providing the denominator for feed outcome rates.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsFeedLoadAttempt,
    lastUpdated = {2026, 7, 30},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 502; types: a1: table
                return {feedType = a1.feedType}
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsFeedState] = (Telemetry.new({
    description = "Counts completed Moments top-of-feed outcomes in real time, dimensioned by status, feed type, and bounded failure reason.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsFeedState,
    lastUpdated = {2026, 7, 30},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 519; upvalues: FFlagMomentsParentTimeLimit (val); types: a1: table
                local v1 = {status = a1.status, feedType = a1.feedType}

                if a1.status == "failed" then
                    local failureReason = a1.failureReason
                    v1.failureReason = if failureReason == nil then
                        "unknown"
                    else
                        if failureReason ~= "" then
                            if failureReason == "requestFailed" then
                                failureReason
                            else
                                if failureReason ~= "malformedResponse" then
                                    if not FFlagMomentsParentTimeLimit then
                                        "unknown"
                                    else
                                        if failureReason ~= "parentalTimeLimitReached" then
                                            "unknown"
                                        else
                                            failureReason
                                else
                                    failureReason
                        else
                            "unknown"
                end

                return v1
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsFeedLoadMore] = (Telemetry.new({
    description = "Counts attempted and failed Moments pagination requests in real time.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsFeedLoadMore,
    lastUpdated = {2026, 7, 30},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1)
                -- Line: 541
                -- upvalues: normalizeRequestFailureReason (val), FFlagMomentsParentTimeLimit (val)
                -- types: a1: table
                local v1 = {status = a1.status, feedType = a1.feedType}

                if a1.status == "failed" then
                    local failureReason = a1.failureReason
                    v1.failureReason = if failureReason == nil then
                        "unknown"
                    else
                        if failureReason ~= "" then
                            if failureReason == "requestFailed" then
                                failureReason
                            else
                                if failureReason ~= "malformedResponse" then
                                    if not FFlagMomentsParentTimeLimit then
                                        "unknown"
                                    else
                                        if failureReason ~= "parentalTimeLimitReached" then
                                            "unknown"
                                        else
                                            failureReason
                                else
                                    failureReason
                        else
                            "unknown"
                end

                return v1
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsFeedMediaLoad] = (Telemetry.new({
    description = "Counts attempted and failed unique Moments media loads in the coordinator download window.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsFeedMediaLoad,
    lastUpdated = {2026, 7, 30},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 556; upvalues: normalizeMediaFailureReason (val); types: a1: table
                local v1 = {status = a1.status, feedType = a1.feedType}

                if a1.status == "failed" then
                    v1.failureReason = normalizeMediaFailureReason(a1.failureReason)
                end

                return v1
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsSurfaceLoadAbort] = (Telemetry.new({
    description = "Counts Moments surface loads that end before the first frame, dimensioned by bounded abort reason.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsSurfaceLoadAbort,
    lastUpdated = {2026, 7, 30},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 571; types: a1: table
                return {reason = a1.reason}
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsViewBegan] = (Telemetry.new({
    description = "Counts Moments views in real time, dimensioned by a bounded source.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsViewBegan,
    lastUpdated = {2026, 7, 30},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 586; upvalues: u22 (val); types: a1: table
                return {source = u22[a1.source] or "unknown"}
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsSessionStarted] = (Telemetry.new({
    description = "Counts Moments session starts in real time, dimensioned by a bounded entry source.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsSessionStarted,
    lastUpdated = {2026, 8, 1},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 603; upvalues: u22 (val); types: a1: table
                return {source = u22[a1.source] or "unknown"}
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsSessionEnded] = (Telemetry.new({
    description = "Counts Moments session ends in real time, dimensioned by a bounded entry source.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsSessionEnded,
    lastUpdated = {2026, 8, 1},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 620; upvalues: u22 (val); types: a1: table
                return {source = u22[a1.source] or "unknown"}
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsSessionHeartbeat] = (Telemetry.new({
    description = "Counts periodic heartbeats emitted while a Moments session is active; multiply the per-second rate by the heartbeat interval to estimate concurrent sessions (CCU).",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsSessionHeartbeat,
    lastUpdated = {2026, 8, 1},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 637; upvalues: u22 (val); types: a1: table
                return {source = u22[a1.source] or "unknown"}
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsEngagement] = (Telemetry.new({
    description = "Counts Moments engagement actions (reactions, shares, joins, report submissions, report clicks, experience-detail opens) in real time, dimensioned by a bounded action.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsEngagement,
    lastUpdated = {2026, 10, 2},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 654; upvalues: u26 (val); types: a1: table
                return {action = u26[a1.action] or "unknown"}
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsCreationStep] = (Telemetry.new({
    description = "Counts Moments creation-flow steps in real time, dimensioned by bounded step and (for upload) status.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsCreationStep,
    lastUpdated = {2026, 8, 1},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 671; upvalues: u28 (val), u31 (val); types: a1: table
                local v1 = {step = u28[a1.step] or "unknown"}

                if a1.status ~= nil then
                    local status = a1.status
                    v1.status = if status == "success" then
                        status
                    else
                        if status ~= "failed" then "unknown" else status
                end

                if a1.reason ~= nil then
                    v1.reason = u31[a1.reason] or "unknown"
                end

                return v1
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsFeedItemsReceived] = (Telemetry.new({
    description = "Counts feed items received from the backend before client-side filtering; the denominator for the filtered-item rate.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsFeedItemsReceived,
    lastUpdated = {2026, 8, 5},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 697; types: a1: table
                return {feedType = a1.feedType}
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsFeedItemFiltered] = (Telemetry.new({
    description = "Counts feed items the client dropped, dimensioned by bounded reason. deleted/moderated are dropped by the feed source's availability filter; malformed/duplicate are dropped by the feed store's dedupe. Denominator is MomentsFeedItemsReceived.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsFeedItemFiltered,
    lastUpdated = {2026, 8, 5},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 714; upvalues: u33 (val); types: a1: table
                return {reason = u33[a1.reason] or "unknown", feedType = a1.feedType}
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsPublishedWithEdit] = (Telemetry.new({
    description = "Counts published moments carrying each edit type (one increment per edit type present), dimensioned by bounded editType.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsPublishedWithEdit,
    lastUpdated = {2026, 8, 5},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 732; upvalues: u35 (val); types: a1: table
                return {editType = u35[a1.editType] or "unknown"}
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsPublishedEditCount] = (Telemetry.new({
    description = "Counts published moments by how many edit types they carry, dimensioned by a bounded bucket (0/1/2/3plus).",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsPublishedEditCount,
    lastUpdated = {2026, 8, 5},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 749; types: a1: table
                return {bucket = a1.bucket}
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsPublishedByCaptureType] = (Telemetry.new({
    description = "Counts published moments by bounded capture type (screenshot/video).",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsPublishedByCaptureType,
    lastUpdated = {2026, 8, 5},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 766; types: a1: table
                local v1 = {}
                local captureType = a1.captureType
                v1.captureType = if captureType == "screenshot" then
                    captureType
                else
                    if captureType ~= "video" then "unknown" else captureType

                return v1
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsEditToolOpened] = (Telemetry.new({
    description = "Counts creation edit-tool opens, dimensioned by bounded tool (music/trim/text/sticker/generateText/voice).",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsEditToolOpened,
    lastUpdated = {2026, 8, 5},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 783; upvalues: u37 (val); types: a1: table
                return {tool = u37[a1.tool] or "unknown"}
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsEditToolAbandoned] = (Telemetry.new({
    description = "Counts creation edit-tool cancels (Back without applying), dimensioned by bounded tool. Pairs with MomentsEditToolOpened for an open→apply conversion.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsEditToolAbandoned,
    lastUpdated = {2026, 8, 5},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 800; upvalues: u37 (val); types: a1: table
                return {tool = u37[a1.tool] or "unknown"}
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsGenerateText] = (Telemetry.new({
    description = "Counts AI generate-text attempts by bounded status (succeeded/failed/filtered).",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsGenerateText,
    lastUpdated = {2026, 8, 17},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 817; types: a1: table
                local v1 = {}
                local status = a1.status
                v1.status = if status == "succeeded" then
                    status
                else
                    if status == "failed" then
                        status
                    else
                        if status ~= "filtered" then "unknown" else status

                return v1
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsCommentsListLoad] = (Telemetry.new({
    description = "Counts Moments comment list requests in real time by bounded status, load type, surface and (failed only) failure reason. Mirrors the product list-load events.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsCommentsListLoad,
    lastUpdated = {2026, 9, 29},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 834; upvalues: u42 (val), u44 (val); types: a1: table
                local v1 = u42[a1.status] or "unknown"
                local v2 = {status = v1, loadType = u44[a1.loadType] or "unknown"}
                local surface = a1.surface
                v2.surface = if surface == "watch_tab" then
                    surface
                else
                    if surface ~= "profile" then "unknown" else surface

                if v1 == "failed" then
                    local failureReason = a1.failureReason
                    v2.failureReason = if failureReason == nil then
                        "unknown"
                    else
                        if string.find(failureReason, "^unknown_") == nil then
                            failureReason
                        else
                            "unknown"
                end

                return v2
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsCommentPost] = (Telemetry.new({
    description = "Counts Moments comment post requests and outcomes in real time by bounded status, surface and (rejected/failed/unknown only) failure reason. Mirrors the product post events.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsCommentPost,
    lastUpdated = {2026, 9, 29},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 858; upvalues: u46 (val), u49 (val); types: a1: table
                local v1 = u46[a1.status] or "unknown"
                local v2 = {status = v1}
                local surface = a1.surface
                v2.surface = if surface == "watch_tab" then
                    surface
                else
                    if surface ~= "profile" then "unknown" else surface

                if u49[v1] then
                    local failureReason = a1.failureReason
                    v2.failureReason = if failureReason == nil then
                        "unknown"
                    else
                        if string.find(failureReason, "^unknown_") == nil then
                            failureReason
                        else
                            "unknown"
                end

                return v2
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsCommentReaction] = (Telemetry.new({
    description = "Counts Moments comment reaction requests in real time, one attempt per network request including retries, by bounded status, action (add/remove), surface and (failed only) failure reason.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsCommentReaction,
    lastUpdated = {2026, 10, 1},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 881; upvalues: u50 (val); types: a1: table
                local v1 = u50[a1.status] or "unknown"
                local v2 = {status = v1}
                local action = a1.action
                v2.action = if action == "add" then
                    action
                else
                    if action ~= "remove" then "unknown" else action
                local surface = a1.surface
                v2.surface = if surface == "watch_tab" then
                    surface
                else
                    if surface ~= "profile" then "unknown" else surface

                if v1 == "failed" then
                    local failureReason = a1.failureReason
                    v2.failureReason = if failureReason == nil then
                        "unknown"
                    else
                        if string.find(failureReason, "^unknown_") == nil then
                            failureReason
                        else
                            "unknown"
                end

                return v2
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsCommentDelete] = (Telemetry.new({
    description = "Counts Moments comment delete requests and outcomes in real time by bounded status (already_deleted = the server reported the comment gone), surface and (failed only) failure reason.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsCommentDelete,
    lastUpdated = {2026, 10, 1},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 905; upvalues: u50 (val); types: a1: table
                local v1
                local status = a1.status
                local v2 = {
                    status = if status ~= "already_deleted" then u50[status] or "unknown" else status,
                }
                local surface = a1.surface
                v2.surface = if surface == "watch_tab" then
                    surface
                else
                    if surface ~= "profile" then "unknown" else surface

                if v1 == "failed" then
                    local failureReason = a1.failureReason
                    v2.failureReason = if failureReason == nil then
                        "unknown"
                    else
                        if string.find(failureReason, "^unknown_") == nil then
                            failureReason
                        else
                            "unknown"
                end

                return v2
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsCommentReport] = (Telemetry.new({
    description = "Counts Moments comment report flow opens in real time by surface, including Block and Report. Counted at the same point as the product report-click event; submission happens in the host abuse-report flow.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsCommentReport,
    lastUpdated = {2026, 10, 1},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 928; types: a1: table
                local v1 = {}
                local status = a1.status
                v1.status = if status ~= "clicked" then "unknown" else status
                local surface = a1.surface
                v1.surface = if surface == "watch_tab" then
                    surface
                else
                    if surface ~= "profile" then "unknown" else surface

                return v1
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsCommentAuthorBlock] = (Telemetry.new({
    description = "Counts blocks of a comment author started from a Moments comment in real time by bounded status (attempted on confirm, then succeeded/failed) and surface.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsCommentAuthorBlock,
    lastUpdated = {2026, 10, 1},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 946; upvalues: u50 (val); types: a1: table
                local v1 = {status = u50[a1.status] or "unknown"}
                local surface = a1.surface
                v1.surface = if surface == "watch_tab" then
                    surface
                else
                    if surface ~= "profile" then "unknown" else surface

                return v1
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsPostInsightsRequest] = (Telemetry.new({
    description = "Counts Post insights Creator Analytics (CAaaS) request outcomes in real time, once per query per page open, by bounded query (views series or one of the four lifetime totals) and status (success or failed).",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsPostInsightsRequest,
    lastUpdated = {2026, 11, 10},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 964; upvalues: u55 (val); types: a1: table
                local v1 = {query = u55[a1.query] or "unknown"}
                local status = a1.status
                v1.status = if status == "success" then
                    status
                else
                    if status ~= "failed" then "unknown" else status

                return v1
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsPostInsightsRequestLatency] = (Telemetry.new({
    description = "Post insights Creator Analytics (CAaaS) request latency in ms, as a stat (p50/p95/p99), by bounded query and status. Same requests as MomentsPostInsightsRequest: each query's first request on a cold page open, including the gateway's polling.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsPostInsightsRequestLatency,
    lastUpdated = {2026, 11, 6},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryStat,
            format = function(a1) -- Line: 981; upvalues: u55 (val); types: a1: table
                local v1 = {query = u55[a1.query] or "unknown"}
                local status = a1.status
                v1.status = if status == "success" then
                    status
                else
                    if status ~= "failed" then "unknown" else status

                return v1
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsCommentTranslationToggle] = (Telemetry.new({
    description = "Counts taps on a Moments comment's translation toggle in real time by the text shown after the tap (translated/original) and surface. Counted at the same point as the product translation-toggled event.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsCommentTranslationToggle,
    lastUpdated = {2026, 11, 5},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 999; types: a1: table
                local v1 = {}
                local status = a1.status
                v1.status = if status == "translated" then
                    status
                else
                    if status ~= "original" then "unknown" else status
                local surface = a1.surface
                v1.surface = if surface == "watch_tab" then
                    surface
                else
                    if surface ~= "profile" then "unknown" else surface

                return v1
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsTimeLimitShown] = (Telemetry.new({
    description = "Counts the parent-managed daily limit's screens in real time by state: time_up (today's limit is used up) or moments_off (the limit is 0). Counted at the same point as the product time-limit-shown event.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsTimeLimitShown,
    lastUpdated = {2026, 11, 12},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 1017; types: a1: table
                local v1 = {}
                local state = a1.state
                v1.state = if state == "time_up" then
                    state
                else
                    if state ~= "moments_off" then "unknown" else state

                return v1
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsEngagementToastShown] = (Telemetry.new({
    description = "Counts engagement toasts shown in Moments in real time by kind: comments, reactionMilestone, likes or rollup (a digest). Counted at the same point as the product engagement-toast-shown event.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsEngagementToastShown,
    lastUpdated = {2026, 11, 17},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 1032; upvalues: u60 (val); types: a1: table
                return {kind = u60[a1.kind] or "unknown"}
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsSearchAction] = (Telemetry.new({
    description = "Counts Moments search UI funnel actions in real time by bounded action (opened, submitted, result_pressed, recommendation_pressed, closed). Counted at the same points as the product search UI events.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsSearchAction,
    lastUpdated = {2026, 12, 4},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 1047; upvalues: u62 (val); types: a1: table
                return {action = u62[a1.action] or "unknown"}
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsSearchResults] = (Telemetry.new({
    description = "Counts Moments search first-page request outcomes in real time by bounded status (ready, empty, failed). Counted at the same points as SearchResultsReady and SearchResultsFailed.",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsSearchResults,
    lastUpdated = {2026, 12, 4},
    backendsList = {
        {
            incrementValue = 1,
            type = SupportedTelemetryBackends.RobloxTelemetryCounter,
            format = function(a1) -- Line: 1062; upvalues: u64 (val); types: a1: table
                return {status = u64[a1.status] or "unknown"}
            end,
        },
    },
}))
v1[RealtimeEventNames.MomentsSearchLatency] = (Telemetry.new({
    description = "Moments search first-page request latency in ms, as a stat (p50/p95/p99), by bounded status (ready, empty, failed).",
    throttlingThousandths = 10000,
    name = RealtimeEventNames.MomentsSearchLatency,
    lastUpdated = {2026, 12, 4},
    backendsList = {
        {
            type = SupportedTelemetryBackends.RobloxTelemetryStat,
            format = function(a1) -- Line: 1076; upvalues: u64 (val); types: a1: table
                return {status = u64[a1.status] or "unknown"}
            end,
        },
    },
}))

return v1