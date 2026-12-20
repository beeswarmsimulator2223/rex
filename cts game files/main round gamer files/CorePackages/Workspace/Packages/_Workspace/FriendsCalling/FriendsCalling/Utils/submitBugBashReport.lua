-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Utils.submitBugBashReport
-- Decompile time: 11.45 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local HttpService = game:GetService("HttpService")
local FFlagFriendsCallingDebugTraceLua = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)

require(FriendsCalling.Stores.GetRecentCallsStore.createRecentCallsStore)

local logFriendsCallingTelemetry = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)

local function serializeRecentCalls(a1) -- Line: 66; types: a1: table
    local call, v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        call = j.call
        v1 = nil

        if call then
            v2 = {}

            for k, n in call.participants do
                table.insert(
                    v2,
                    {
                        userId = n.userId,
                        status = n.status.Name,
                        leaveReason = n.leaveReason,
                        volume = n.volume,
                        isLocalMuted = n.isLocalMuted,
                        isSpeaking = n.isSpeaking,
                        error = n.error,
                    }
                )
            end

            v1 = {
                callId = call.callId,
                phase = call.phase.Name,
                initiatorUserId = call.initiatorUserId,
                endReason = call.endReason.Name,
                volume = call.volume,
                isDeafened = call.isDeafened,
                conversationId = call.conversationId,
                participants = v2,
            }
        end

        table.insert(
            v3,
            {
                callId = j.callId,
                updatedAt = j.updatedAt,
                callInstance = v1,
                callingState = j.callingState,
            }
        )
    end

    return v3
end

local function joinIds(a1) -- Line: 105; types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(v1, (tostring(j)))
    end

    return table.concat(v1, ",")
end

local function toUnpaddedBase64(a1) -- Line: 113; types: a1: string
    return (string.gsub(buffer.tostring((game:GetService("EncodingService")):Base64Encode((buffer.fromstring(a1)))), "=+$", ""))
end

local function getLogUrl(a1) -- Line: 119; upvalues: HttpService (val), toUnpaddedBase64 (val); types: a1: string
    return (("https://console.backtrace.rbx.com/p/LogReports/debug?time=all&filters=%*"):format(
        (toUnpaddedBase64(
            (HttpService:JSONEncode({{"reportId", "equal", a1}}))
        ))
    ))
end

return function(a1, a2)
    -- Line: 128
    -- upvalues: HttpService (val), getLogUrl (val), toUnpaddedBase64 (val), joinIds (val), serializeRecentCalls (val)
    -- upvalues: FFlagFriendsCallingDebugTraceLua (val), logFriendsCallingTelemetry (val)
    -- upvalues: FriendsCallingTelemetrySurface (val), FriendsCallingTelemetryEvent (val)
    -- upvalues: FriendsCallingTelemetryEventType (val)
    -- types: a1: userdata, a2: table
    local v1 = string.lower(HttpService:GenerateGUID(false))
    local v2 = getLogUrl(v1)
    local acf7a0a09d95195b4c5199480f9af1a3a0f8385c0485140f38ce5e9bc280060b = toUnpaddedBase64("acf7a0a09d95195b4c5199480f9af1a3a0f8385c0485140f38ce5e9bc280060b")
    local description = a2.description

    if utf8.len(description) ~= nil and 256 < (utf8.len(description)) then
        description = (string.sub(description, 1, (utf8.offset(description, 257)) - 1)) .. "…"
    end

    local v3 = a2.recentCalls[1]
    local status = if not v3 then
        nil
    else
        if not v3.callingState then nil else v3.callingState.status
    local v4 = {}

    for i, j in a2.recentCalls do
        table.insert(v4, j.callId)
    end

    local v5 = {report_type = "friends_calling_bug_bash", reportId = v1, description = description}
    v5.userId = if a2.userId == nil then "" else tostring(a2.userId)
    v5.username = a2.username or ""
    v5.host = if not a2.isInExperience then "in_app" else "in_experience"
    v5.placeId = tostring(game.PlaceId)
    v5.callId = if not v3 then "" else v3.callId
    v5.callPhase = if not v3 then "" else if not v3.call then "" else v3.call.phase.Name
    v5.callingStatus = if type(status) ~= "string" then "" else status
    v5.recentCallIds = joinIds(v4)
    v5.reportedUserIds = joinIds(a2.reportedUserIds)
    local success, err = pcall(HttpService.JSONEncode, HttpService, (serializeRecentCalls(a2.recentCalls)))

    a1:ReportMultipleLogs(
        acf7a0a09d95195b4c5199480f9af1a3a0f8385c0485140f38ce5e9bc280060b,
        v1,
        "friends_calling_bug_bash",
        v5,
        {
            description = a2.description,
            recentCalls = if not success then ("JSONEncode failed: %*"):format(err) else err,
        },
        2
    )

    if FFlagFriendsCallingDebugTraceLua then
        logFriendsCallingTelemetry(
            FriendsCallingTelemetrySurface.BugBashReport,
            FriendsCallingTelemetryEvent.BugBashReportSubmitted,
            FriendsCallingTelemetryEventType.UserAction,
            v5.callId,
            {
                reportId = v1,
                host = v5.host,
                callPhase = v5.callPhase,
                callingStatus = v5.callingStatus,
                recentCallIds = v5.recentCallIds,
                reportedUserCount = #a2.reportedUserIds,
            }
        )
    end

    return {reportId = v1, logUrl = v2}
end