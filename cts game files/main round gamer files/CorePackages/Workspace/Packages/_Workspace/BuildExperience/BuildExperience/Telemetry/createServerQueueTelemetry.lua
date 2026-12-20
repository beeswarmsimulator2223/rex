-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.createServerQueueTelemetry
-- Decompile time: 2.07 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local u9 = {
    mode = "SERVER_QUEUE_MODE",
    enqueued = "SERVER_QUEUE_ENQUEUED",
    edited = "SERVER_QUEUE_EDITED",
    removed = "SERVER_QUEUE_REMOVED",
    reordered = "SERVER_QUEUE_REORDERED",
    sent = "SERVER_QUEUE_SENT",
    send_now = "SERVER_QUEUE_SEND_NOW",
    paused = "SERVER_QUEUE_PAUSED",
    resumed = "SERVER_QUEUE_RESUMED",
    claim_conflict = "SERVER_QUEUE_CLAIM_CONFLICT",
    unavailable = "SERVER_QUEUE_UNAVAILABLE",
    abandoned = "SERVER_QUEUE_ABANDONED",
    send_now_gave_up = "SERVER_QUEUE_SEND_NOW_GAVE_UP",
    outbox_dropped = "SERVER_QUEUE_OUTBOX_DROPPED",
}
local u10 = {
    text = true,
    prompt = true,
    content = true,
    body = true,
    message = true,
}

return function(a1) -- Line: 52; upvalues: sendBuildExperienceEvent (val), u9 (val), u10 (val); types: a1: table
    local send = a1.send

    if not send then
        send = sendBuildExperienceEvent
    end

    return {
        track = function(a1_2, a2)
            -- Line: 56
            -- upvalues: u9 (upval), u10 (upval), a1 (val), send (val)
            -- types: a1_2: string, a2: table?
            local v1 = u9[a1_2]

            if v1 == nil then
                return
            end

            local v2 = {}

            if a2 ~= nil then
                for i, j in a2 do
                    if u10[string.lower(i)] ~= true then
                        v2[i] = (tostring(j))
                    end
                end
            end

            send(
                v1,
                {
                    universeId = a1.universeId,
                    placeId = a1.placeId,
                    conversationId = a1.conversationId(),
                },
                if next(v2) == nil then nil else v2
            )
        end,
    }
end