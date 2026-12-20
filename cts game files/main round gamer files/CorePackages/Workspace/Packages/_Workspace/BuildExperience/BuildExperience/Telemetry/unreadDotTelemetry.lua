-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.unreadDotTelemetry
-- Decompile time: 12.26 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
require(Parent.DataHydration.CreatorAgentChat)

local FFlagBuildExperienceUnreadDotPolish = require(Parent.SharedFlags).FFlagBuildExperienceUnreadDotPolish
local sendBuildExperienceEvent = require(script.Parent.sendBuildExperienceEvent)
local u19 = {openGame = "OpenGame", leaveChat = "LeaveChat", launchPlaytest = "LaunchPlaytest"}
local u20 = {
    timeout = "Timeout",
    transport = "Transport",
    http = "Http",
    rpc_error = "RpcError",
    unknown = "Unknown",
}
local u21 = {}
local u22 = {}
local u23 = {}

local function elapsedMs(a1) -- Line: 32; types: a1: number
    return (tostring((math.round(((os.clock()) - a1) * 1000))))
end

local function joinReasons(a1) -- Line: 37; types: a1: table?
    if a1 ~= nil and #a1 ~= 0 then
        local v1 = table.clone(a1)
        table.sort(v1)

        return table.concat(v1, ",")
    end

    return nil
end

local function toBooleanString(a1) -- Line: 46; types: a1: boolean
    if a1 then
        return "true"
    end

    return "false"
end

local function rowGranularity(a1, a2) -- Line: 51; types: a1: number?, a2: table?
    return {
        universeId = a1,
        placeId = if a2 == nil then nil else a2.placeId,
        conversationId = if a2 == nil then nil else a2.conversationId,
    }
end

local function mergeIds(a1, a2) -- Line: 63; types: a1: table?, a2: table?
    if a2 == nil then
        return a1
    end

    if a1 == nil then
        return a2
    end

    local v1 = {}
    local placeId = a2.placeId or a1.placeId
    v1.placeId = placeId
    local conversationId = a2.conversationId or a1.conversationId
    v1.conversationId = conversationId

    return v1
end

local function shownParameters(a1, a2, a3) -- Line: 77; types: a1: string, a2: string, a3: table?
    local v1
    local v2 = {trigger = a1, kind = a2}

    if a3 == nil then
        v1 = nil
    else
        local at = a3.at
        v1 = tostring((math.round(((os.clock()) - at) * 1000)))
    end

    v2.msSinceShown = v1
    v2.shownReasons = if a3 == nil then nil else a3.reasons

    return v2
end

local u35 = {summary = "Summary", game = "GameList", playtest = "PlaytestList"}

local function optionalString(a1) -- Line: 200
    if a1 == nil then
        return nil
    end

    if typeof(a1) ~= "boolean" then
        return (tostring(a1))
    end

    if a1 then
        return "true"
    end

    return "false"
end

return {
    reportUnreadAck = function(a1)
        -- Line: 89
        -- upvalues: FFlagBuildExperienceUnreadDotPolish (val), u19 (val), u23 (val), sendBuildExperienceEvent (val)
        -- upvalues: u20 (val)
        local v1, v2
        local trigger = (if not FFlagBuildExperienceUnreadDotPolish then nil else a1.trigger)
            or u19[a1.event or ""]
                or (if a1.kind ~= "playtest" then "OpenGame" else "LaunchPlaytest")
        local v3 = if a1.kind ~= "playtest" then "Game" else "Playtest"
        local v4 = a1.kind .. ":" .. a1.universeId
        local v5 = u23[v4]
        local v6 = tonumber(a1.universeId)
        local ids = if not FFlagBuildExperienceUnreadDotPolish then
            nil
        else
            if v5 == nil then nil else if trigger ~= "OpenGame" then nil else v5.ids
        local v7 = {
            universeId = v6,
            placeId = if ids == nil then nil else ids.placeId,
            conversationId = if ids == nil then nil else ids.conversationId,
        }

        if a1.result == "Cleared" then
            v2 = {trigger = trigger, kind = v3}

            if v5 == nil then
                v1 = nil
            else
                local at = v5.at
                v1 = tostring((math.round(((os.clock()) - at) * 1000)))
            end

            v2.msSinceShown = v1
            v2.shownReasons = if v5 == nil then nil else v5.reasons

            sendBuildExperienceEvent("BUILD_UNREAD_DOT_CLEARED", v7, v2)

            u23[v4] = nil

            return
        end

        if a1.result == "StillUnread" then
            v2 = {trigger = trigger, kind = v3}

            if v5 == nil then
                v1 = nil
            else
                local at_2 = v5.at
                v1 = tostring((math.round(((os.clock()) - at_2) * 1000)))
            end

            v2.msSinceShown = v1
            v2.shownReasons = if v5 == nil then nil else v5.reasons

            sendBuildExperienceEvent("BUILD_UNREAD_ACK_STILL_UNREAD", v7, v2)

            return
        end

        local failure = a1.failure
        v1 = {trigger = trigger, kind = v3}
        v1.error = not (failure == nil) and u20[failure.kind] or "Unknown"
        v1.httpStatusCode = if failure == nil or failure.httpStatusCode == nil then
            nil
        else
            tostring(failure.httpStatusCode)

        sendBuildExperienceEvent("BUILD_UNREAD_ACK_FAILED", v7, v1)
    end,
    reportUnreadDotShown = function(a1, a2, a3, a4, a5)
        -- Line: 122
        -- upvalues: FFlagBuildExperienceUnreadDotPolish (val), u23 (val), u21 (val), sendBuildExperienceEvent (val)
        -- types: a1: string, a2: string, a3: string?, a4: table?, a5: table?
        local v1
        local v2 = a1 .. ":" .. (a3 or "")
        local v3 = if a3 == nil then nil else (if a2 ~= "Playtest" then "game:" else "playtest:") .. a3
        local v4 = if not FFlagBuildExperienceUnreadDotPolish then nil else a5
        local v5 = if v3 == nil then nil else u23[v3]

        if u21[v2] then
            if v5 ~= nil then
                local ids = v5.ids

                if v4 == nil then
                    v1 = ids
                elseif ids ~= nil then
                    v1 = {}
                    local placeId = v4.placeId or ids.placeId
                    v1.placeId = placeId
                    local conversationId = v4.conversationId or ids.conversationId
                    v1.conversationId = conversationId
                else
                    v1 = v4
                end

                v5.ids = v1
            end

            return
        end

        u21[v2] = true

        if a4 == nil then
            v1 = nil
        elseif #a4 ~= 0 then
            local v6 = table.clone(a4)
            table.sort(v6)

            v1 = table.concat(v6, ",")
        else
            v1 = nil
        end

        if v3 ~= nil then
            local v7
            local v8 = {at = os.clock(), reasons = v1}
            local ids_2 = if v5 == nil then nil else v5.ids

            if v4 == nil then
                v7 = ids_2
            elseif ids_2 ~= nil then
                v7 = {}
                local placeId_2 = v4.placeId or ids_2.placeId
                v7.placeId = placeId_2
                local conversationId_2 = v4.conversationId or ids_2.conversationId
                v7.conversationId = conversationId_2
            else
                v7 = v4
            end

            v8.ids = v7
            u23[v3] = v8
        end

        sendBuildExperienceEvent(
            "BUILD_UNREAD_DOT_SHOWN",
            {
                universeId = if a3 == nil then nil else tonumber(a3),
                placeId = if v4 == nil then nil else v4.placeId,
                conversationId = if v4 == nil then nil else v4.conversationId,
            },
            {surface = a1, kind = a2, reasons = v1}
        )
    end,
    forgetDot = function(a1, a2) -- Line: 166; upvalues: u21 (val), u22 (val); types: a1: string, a2: string?
        local v1 = a1 .. ":" .. (a2 or "")
        u21[v1] = nil
        u22[v1] = nil
    end,
    reportUnreadDotOpened = function(a1) -- Line: 173; upvalues: u22 (val), sendBuildExperienceEvent (val); types: a1: string
        local v1 = a1 .. ":"

        if u22[v1] then
            return
        end

        u22[v1] = true
        sendBuildExperienceEvent(
            "BUILD_UNREAD_DOT_OPENED",
            {},
            {surface = a1}
        )
    end,
    reportUnreadRefresh = function(a1) -- Line: 208; upvalues: sendBuildExperienceEvent (val), u35 (val), u20 (val)
        local failure = a1.failure
        local summary = a1.summary
        local v1 = {
            request = u35[a1.request] or "Unknown",
            context = a1.source,
            result = if failure ~= nil then "Failed" else "Ready",
            durationMs = tostring((math.round(a1.durationMs))),
        }
        local count = a1.count
        v1.count = if count ~= nil then
            if typeof(count) ~= "boolean" then
                tostring(count)
            else
                if not count then "false" else "true"
        else
            nil
        local hasUnreadGames = if summary == nil then nil else summary.hasUnreadGames
        v1.summaryHasGames = if hasUnreadGames ~= nil then
            if typeof(hasUnreadGames) ~= "boolean" then
                tostring(hasUnreadGames)
            else
                if not hasUnreadGames then "false" else "true"
        else
            nil
        local hasUnreadPlaytests = if summary == nil then nil else summary.hasUnreadPlaytests
        v1.summaryHasPlaytests = if hasUnreadPlaytests ~= nil then
            if typeof(hasUnreadPlaytests) ~= "boolean" then
                tostring(hasUnreadPlaytests)
            else
                if not hasUnreadPlaytests then "false" else "true"
        else
            nil
        local reasonsVersion = if summary == nil then nil else summary.reasonsVersion
        v1.reasonsVersion = if reasonsVersion ~= nil then
            if typeof(reasonsVersion) ~= "boolean" then
                tostring(reasonsVersion)
            else
                if not reasonsVersion then "false" else "true"
        else
            nil
        v1.error = if failure == nil then nil else u20[failure.kind] or "Unknown"
        local httpStatusCode = if failure == nil then nil else failure.httpStatusCode
        v1.httpStatusCode = if httpStatusCode ~= nil then
            if typeof(httpStatusCode) ~= "boolean" then
                tostring(httpStatusCode)
            else
                if not httpStatusCode then "false" else "true"
        else
            nil

        sendBuildExperienceEvent(
            "BUILD_UNREAD_REFRESH",
            {},
            v1
        )
    end,
    reasonsByUniverseId = function(a1) -- Line: 183; types: a1: table?
        local v1 = {}

        if a1 == nil then
            return v1
        end

        for i, j in a1 do
            v1[j.universeId] = j.reasons
        end

        return v1
    end,
    resetShownDots = function() -- Line: 233; upvalues: u21 (val), u22 (val), u23 (val)
        table.clear(u21)
        table.clear(u22)
        table.clear(u23)
    end,
}