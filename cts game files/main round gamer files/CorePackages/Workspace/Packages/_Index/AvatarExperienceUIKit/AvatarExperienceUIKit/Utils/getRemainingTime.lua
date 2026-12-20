-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.Utils.getRemainingTime
-- Decompile time: 2.19 ms

local function convertSecondsToTimeFrames(a1) -- Line: 33; types: a1: number
    if a1 >= 86400 then
        return {unit = "days", value = math.floor(a1 / 86400), secondsRemaining = a1}
    end

    if a1 >= 3600 then
        return {unit = "hours", value = math.floor(a1 / 3600), secondsRemaining = a1}
    end

    if a1 >= 60 then
        return {unit = "minutes", value = math.floor(a1 / 60), secondsRemaining = a1}
    end

    return {unit = "seconds", value = math.floor(a1), secondsRemaining = a1}
end

return function(a1, a2) -- Line: 61; upvalues: convertSecondsToTimeFrames (val); types: a1: string?, a2: userdata?
    if not a1 then
        return nil
    end

    local v1 = DateTime.fromIsoDate(a1)

    if not v1 then
        return nil
    end

    local v2 = v1.UnixTimestamp - (if not a2 then DateTime.now() else a2).UnixTimestamp

    if v2 <= 0 then
        return {value = -1, unit = "seconds", secondsRemaining = v2}
    end

    return (convertSecondsToTimeFrames(v2))
end