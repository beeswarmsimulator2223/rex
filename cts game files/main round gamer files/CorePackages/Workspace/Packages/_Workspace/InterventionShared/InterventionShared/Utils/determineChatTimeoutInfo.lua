-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Utils.determineChatTimeoutInfo
-- Decompile time: 4.98 ms

local Parent = (script:FindFirstAncestor("InterventionShared")).Parent
local LocalizationService = game:GetService("LocalizationService")
local u17 = require(Parent.RobloxAppLocales).Localization.new(LocalizationService.RobloxLocaleId)
local u18 = {}
local v1 = {
    threshold = 3600,
    headingPlural = "Feature.InExperienceIntervention.Heading.ChatSuspension.MultiHour",
    headingSingle = "Feature.InExperienceIntervention.Heading.ChatSuspension.1Hour",
    descriptionActive = "Feature.InExperienceIntervention.Description.ChatSuspension.Hours",
    descriptionExpired = "Feature.InExperienceIntervention.Description.ChatSuspension.Hour.Expired",
    unitInSeconds = 3600,
    descriptionActiveFormatFunction = function(a1) -- Line: 31; upvalues: LocalizationService (val); types: a1: number
        return (DateTime.fromUnixTimestamp(a1)):FormatUniversalTime("HH:mm", LocalizationService.RobloxLocaleId)
    end,
}
local v2 = {
    threshold = 1,
    headingPlural = "Feature.InExperienceIntervention.Heading.ChatSuspension.MultiMinute",
    headingSingle = "Feature.InExperienceIntervention.Heading.ChatSuspension.1Minute",
    descriptionActive = "Feature.InExperienceIntervention.Description.ChatSuspension.Minutes",
    descriptionExpired = "Feature.InExperienceIntervention.Description.ChatSuspension.Minute.Expired",
    unitInSeconds = 60,
    descriptionActiveFormatFunction = function(a1) -- Line: 45; upvalues: LocalizationService (val); types: a1: number
        return (DateTime.fromUnixTimestamp(a1)):FormatUniversalTime("mm:ss", LocalizationService.RobloxLocaleId)
    end,
}
u18[1] = {
    threshold = 86400,
    headingPlural = "Feature.InExperienceIntervention.Heading.ChatSuspension.Plural",
    headingSingle = "Feature.InExperienceIntervention.Heading.ChatSuspension.1Day",
    descriptionActive = "Feature.InExperienceIntervention.Description.ChatSuspension.Days",
    descriptionExpired = "Feature.InExperienceIntervention.Description.ChatSuspension.Day.Expired",
    unitInSeconds = 86400,
    descriptionActiveFormatFunction = function(a1) -- Line: 20; types: a1: number
        return (tostring((math.ceil(a1 / 86400))))
    end,
}
u18[2] = v1
u18[3] = v2

local function u25(a1, a2) -- Line: 58; upvalues: u17 (val), u18 (val); types: a1: number, a2: boolean
    local v1

    if a2 then
        return u17:Format("Feature.InExperienceIntervention.Heading.ChatSuspension.Expired")
    end

    for i, j in u18 do
        if a1 == j.unitInSeconds then
            return (u17:Format(j.headingSingle))
        end

        if j.threshold < a1 then
            v1 = math.ceil(a1 / j.unitInSeconds)
            return (u17:Format(
                j.headingPlural,
                {number = v1}
            ))
        end
    end

    return ""
end

return function(a1, a2) -- Line: 83; upvalues: u25 (val), u18 (val), u17 (val); types: a1: userdata?, a2: number?
    if a1 ~= nil and a2 ~= nil then
        local v1
        local v2 = math.max(a1.UnixTimestamp - (DateTime.now()).UnixTimestamp, 0)
        local v3 = a2 / 1000000000
        local v4 = ""
        local v5 = u25(v3, v2 <= 0)
        local v6 = nil
        local v7 = nil

        for i, j in u18, v6, v7 do
            if not v1 then
                if j.threshold <= v2 then
                    v4 = u17:Format(
                        j.descriptionActive,
                        {number = j.descriptionActiveFormatFunction(v2)}
                    )
                    break
                end
            elseif j.threshold <= v3 then
                v4 = u17:Format(
                    j.descriptionExpired,
                    {number = math.ceil(v3 / j.unitInSeconds)}
                )
                break
            end
        end

        return v2, v5, v4
    end

    return 0, "", ""
end