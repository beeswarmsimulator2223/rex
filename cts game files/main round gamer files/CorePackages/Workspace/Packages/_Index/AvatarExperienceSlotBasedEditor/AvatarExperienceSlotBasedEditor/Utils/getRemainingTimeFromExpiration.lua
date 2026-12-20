-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Utils.getRemainingTimeFromExpiration
-- Decompile time: 0.98 ms

local function convertSecondsToTimeFrames(a1) -- Line: 26; types: a1: number
    if a1 >= 86400 then
        return {unit = "days", value = math.ceil(a1 / 86400)}
    end

    if a1 >= 3600 then
        return {unit = "hours", value = math.ceil(a1 / 3600)}
    end

    return {unit = "minutes", value = math.ceil(a1 / 60)}
end

return function(a1, a2) -- Line: 36; upvalues: convertSecondsToTimeFrames (val); types: a1: string?, a2: userdata?
    if not a1 then
        return nil
    end

    local v1 = DateTime.fromIsoDate(a1)

    if not v1 then
        return nil
    end

    local v2 = math.max(v1.UnixTimestamp - (if not a2 then DateTime.now() else a2).UnixTimestamp, 0)

    if v2 <= 0 then
        return nil
    end

    return (convertSecondsToTimeFrames(v2))
end