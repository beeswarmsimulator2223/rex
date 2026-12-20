-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Helpers.getActiveInterventionTimeoutEnd
-- Decompile time: 0.73 ms

return function(a1, a2) -- Line: 11; types: a1: table, a2: number
    local timeoutDurationSeconds = a1.timeoutDurationSeconds

    if timeoutDurationSeconds ~= nil and not (timeoutDurationSeconds < 0) then
        if timeoutDurationSeconds == 0 then
            return true, nil
        end

        local timeoutStartTime = a1.timeoutStartTime
        local v1 = if not timeoutStartTime then
            nil
        else
            if timeoutStartTime == "" then nil else DateTime.fromIsoDate(timeoutStartTime)
        local v2 = (if not v1 then a2 else v1.UnixTimestamp) + timeoutDurationSeconds

        if v2 <= a2 then
            return false, nil
        end

        return true, v2
    end

    return false, nil
end