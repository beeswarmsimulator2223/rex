-- Script path: game:GetService("ReplicatedStorage").WeatherResources.Modules.GetDescription
-- Decompile time: 11.49 ms

local Settings = (game.ReplicatedStorage:WaitForChild("WeatherResources")):WaitForChild("Settings")

function Description(a1, a2, a3, a4) -- Line: 3; upvalues: Settings (val)
    local v1 = {"N", "NNW", "NW", "WNW", "W", "WSW", "SW", "SSW", "S", "SSE", "SE", "ESE", "E", "ENE", "NE", "NNE"}
    local v2 = nil
    local v3 = if a2 ~= "Sunny" then
        if a2 ~= "Clear" then
            if a2 ~= "Partly Cloudy" then
                if a2 ~= "Mostly Cloudy" then
                    if a2 ~= "Cloudy" then
                        if a2 ~= "Drizzle" then
                            if a2 ~= "Freezing Drizzle" then
                                if a2 ~= "Flurries" then
                                    if a2 ~= "Showers" then
                                        if a2 ~= "Rain / Snow Showers" then
                                            if a2 ~= "Snow Showers" then
                                                if a2 ~= "Rain" then
                                                    if a2 ~= "Rain / Snow" then
                                                        if a2 ~= "Snow" then
                                                            if a2 ~= "Heavy Rain" then
                                                                if a2 ~= "Heavy Rain / Snow" then
                                                                    if a2 ~= "Heavy Snow" then
                                                                        if a2 ~= "Isolated Thunderstorms" then
                                                                            if a2 ~= "Scattered Thunderstorms" then
                                                                                if a2 ~= "Thunderstorms" then
                                                                                    if a2
                                                                                        ~= "Strong Thunderstorms" then
                                                                                        "ERROR 404: THIS WEATHER DOESN'T EXIST LOL."
                                                                                    else
                                                                                        "Cloudy with strong thunderstorms.  Storms may contain heavy rain, gusty winds, and hail."
                                                                                else
                                                                                    "Cloudy with thunderstorms."
                                                                            else
                                                                                "Variable clouds with a chance of a scattered thunderstorm."
                                                                        else
                                                                            "Variable clouds with a slight chance of a thunderstorm."
                                                                    else
                                                                        if not (a4 < 32) then
                                                                            if not (a4 < 34) then
                                                                                "Mainly cloudy with rain changing into all snow. Rain and snow may be heavy at times."
                                                                            else
                                                                                "Mainly cloudy with a wintry mix changing into snow. Rain and snow may be heavy at times."
                                                                        else
                                                                            "Mainly cloudy with a steady snow. Snow may be heavy at times."
                                                                else
                                                                    if not (a4 < 32) then
                                                                        if not (a4 < 34) then
                                                                            "Mainly cloudy with rain changing into a wintry mix. Rain and snow may be heavy at times."
                                                                        else
                                                                            "Mainly cloudy with a steady wintry mix. Rain and snow may be heavy at times."
                                                                    else
                                                                        "Mainly cloudy with snow changing into a wintry mix. Rain and snow may be heavy at times."
                                                            else
                                                                if not (a4 < 32) then
                                                                    if not (a4 < 34) then
                                                                        "Mainly cloudy with a steady rain. Rain may be heavy at times."
                                                                    else
                                                                        "Mainly cloudy with a wintry mix changing into rain. Rain and snow may be heavy at times."
                                                                else
                                                                    "Mainly cloudy with snow changing into all rain. Rain and snow may be heavy at times."
                                                        else
                                                            if not (a4 < 32) then
                                                                if not (a4 < 34) then
                                                                    "Mainly cloudy with rain changing into all snow."
                                                                else
                                                                    "Mainly cloudy with a wintry mix changing into snow."
                                                            else
                                                                "Mainly cloudy with a steady snow."
                                                    else
                                                        if not (a4 < 32) then
                                                            if not (a4 < 34) then
                                                                "Mainly cloudy with rain changing into a wintry mix."
                                                            else
                                                                "Mainly cloudy with a steady wintry mix."
                                                        else
                                                            "Mainly cloudy with snow changing into a wintry mix."
                                                else
                                                    if not (a4 < 32) then
                                                        if not (a4 < 34) then
                                                            "Mainly cloudy with a steady rain."
                                                        else
                                                            "Mainly cloudy with a wintry mix changing into rain."
                                                    else
                                                        "Mainly cloudy with snow changing into all rain."
                                            else
                                                if not (a4 < 32) then
                                                    if not (a4 < 34) then
                                                        "Mainly cloudy with a chance of rain showers changing into snow showers."
                                                    else
                                                        "Mainly cloudy with a chance of a wintry mix changing into snow showers."
                                                else
                                                    "Mainly cloudy with a chance of snow showers."
                                        else
                                            if not (a4 < 32) then
                                                if not (a4 < 34) then
                                                    "Mainly cloudy with a chance of rain showers changing into a wintry mix."
                                                else
                                                    "Mainly cloudy with a chance of a wintry mix."
                                            else
                                                "Mainly cloudy with a chance of snow showers changing into a wintry mix."
                                    else
                                        if not (a4 < 32) then
                                            if not (a4 < 34) then
                                                "Mainly cloudy with a chance of rain showers."
                                            else
                                                "Mainly cloudy with a chance of a wintry mix changing into rain showers."
                                        else
                                            "Mainly cloudy with a chance of snow showers changing into rain showers."
                                else
                                    if not (a4 < 32) then
                                        if not (a4 < 34) then
                                            "Mainly cloudy with a slight change of a drizzle changing into flurries."
                                        else
                                            "Mainly cloudy with a slight chance of a freezing drizzle changing into flurries."
                                    else
                                        "Mainly cloudy with a slight chance of flurries."
                            else
                                if not (a4 < 32) then
                                    if not (a4 < 34) then
                                        "Slight chance of a drizzle changing into a freezing drizzle."
                                    else
                                        "Mainly cloudy with a slight chance of freezing drizzle."
                                else
                                    "Slight chance of flurries changing into a freezing drizzle."
                        else
                            if not (a4 < 32) then
                                if not (a4 < 34) then
                                    "Mainly cloudy with a slight chance of drizzle."
                                else
                                    "Slight chance of a freezing drizzle changing into a drizzle."
                            else
                                "Slight chance of flurries changing into a drizzle."
                    else
                        "Mainly cloudy."
                else
                    "Mostly cloudy skies."
            else
                "Partly cloudy skies."
        else
            "Clear skies."
    else
        "Abundant sunshine."

    if a1 == "Day" then
        v2 = if not Settings.UseMetric.Value then
            " High " .. (tostring(a4)) .. "*F."
        else
            " High " .. (tostring((math.floor(0.5555555555555556 * (a4 - 32))))) .. "*C."

        if a4 > 95 then
            v2 = " Hot. " .. v2
        elseif a4 < 25 then
            v2 = " Cold. " .. v2
        end
    elseif a1 == "Night" then
        v2 = if not Settings.UseMetric.Value then
            " Low " .. (tostring(a4)) .. "*F."
        else
            " Low " .. (tostring((math.floor(0.5555555555555556 * (a4 - 32))))) .. "*C."

        if a4 > 95 then
            v2 = " Hot. " .. v2
        elseif a4 < 25 then
            v2 = " Cold. " .. v2
        end
    end

    local v4 = math.random(0, 4) * 5
    local v5 = if not Settings.UseMetric.Value then
        " Winds "
            .. v1[math.random(1, #v1)] .. " at " .. v4 .. " to " .. v4 + 10 .. " mph."
    else
        " Winds "
            .. v1[math.random(1, #v1)]
                .. " at "
                    .. (tostring((math.floor(v4 * 1.609))))
                        .. " to " .. (tostring((math.floor(v4 * 1.609)) + 10)) .. " kph."

    return v3 .. v2 .. v5 .. " Chance of precipitation " .. a3 .. "%."
end

return Description