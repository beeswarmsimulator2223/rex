-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Adornments.getRelativeTimestampLabel
-- Decompile time: 0.87 ms

local u0 = {
    {
        limitMs = 3600000,
        unitMs = 60000,
        oneKey = "TimestampOneMinuteAbbreviated",
        pluralKey = "TimestampMinutesAbbreviatedPlural",
        argName = "num_minutes",
    },
    {
        limitMs = 86400000,
        unitMs = 3600000,
        oneKey = "TimestampOneHourAbbreviated",
        pluralKey = "TimestampHoursAbbreviatedPlural",
        argName = "num_hours",
    },
    {
        limitMs = 604800000,
        unitMs = 86400000,
        oneKey = "TimestampOneDayAbbreviated",
        pluralKey = "TimestampDaysAbbreviatedPlural",
        argName = "num_days",
    },
    {
        limitMs = 2592000000,
        unitMs = 604800000,
        oneKey = "TimestampOneWeekAbbreviated",
        pluralKey = "TimestampWeeksAbbreviatedPlural",
        argName = "num_weeks",
    },
}
return function(a1, a2, a3, a4)
    -- Line: 52
    -- upvalues: u0 (val)
    -- types: a1: number, a2: number, a3: function, a4: function
    local v1
    local v2 = math.max(a2 - a1, 0)

    if v2 < 60000 then
        return a3("Feature.Chat.Label.TimestampNow")
    end

    for i, j in u0 do
        if v2 < j.limitMs then
            v1 = v2 // j.unitMs

            if v1 == 1 then
                return a3("Feature.Chat.Label." .. j.oneKey)
            end

            return a3(
                "Feature.Chat.Label." .. j.pluralKey,
                {[j.argName] = v1}
            )
        end
    end

    return a4(a1, a2)
end