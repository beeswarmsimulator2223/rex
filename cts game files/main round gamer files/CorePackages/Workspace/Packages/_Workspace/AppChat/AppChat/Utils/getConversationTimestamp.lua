-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getConversationTimestamp
-- Decompile time: 2.35 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("AppChat").Parent
local DateTime_2 = require(Parent.Time).DateTime
local u22 = (require(Parent.RobloxAppLocales)).Localization.new(LocalizationService.RobloxLocaleId)

return function(a1) -- Line: 20; upvalues: u22 (val)
    local v1
    local v2 = DateTime.now().UnixTimestamp - a1.dateTime.UnixTimestamp

    if v2 < 60 then
        return u22:Format("Feature.Chat.Label.TimestampNow")
    end

    if v2 < 3600 then
        v1 = math.floor(v2 / 60)

        if v1 == 1 then
            return u22:Format("Feature.Chat.Label.TimestampOneMinuteAbbreviated")
        end

        return u22:Format(
            "Feature.Chat.Label.TimestampMinutesAbbreviatedPlural",
            {num_minutes = v1}
        )
    end

    if v2 < 86400 then
        v1 = math.floor(v2 / 3600)

        if v1 == 1 then
            return u22:Format("Feature.Chat.Label.TimestampOneHourAbbreviated")
        end

        return u22:Format(
            "Feature.Chat.Label.TimestampHoursAbbreviatedPlural",
            {num_hours = v1}
        )
    end

    if v2 < 604800 then
        v1 = math.floor(v2 / 86400)

        if v1 == 1 then
            return u22:Format("Feature.Chat.Label.TimestampOneDayAbbreviated")
        end

        return u22:Format(
            "Feature.Chat.Label.TimestampDaysAbbreviatedPlural",
            {num_days = v1}
        )
    end

    if not (v2 < 2592000) then
        return a1:Format("ll")
    end

    v1 = math.floor(v2 / 604800)

    if v1 == 1 then
        return u22:Format("Feature.Chat.Label.TimestampOneWeekAbbreviated")
    end

    return u22:Format(
        "Feature.Chat.Label.TimestampWeeksAbbreviatedPlural",
        {num_weeks = v1}
    )
end