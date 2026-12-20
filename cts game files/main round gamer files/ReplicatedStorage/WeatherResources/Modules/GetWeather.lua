-- Script path: game:GetService("ReplicatedStorage").WeatherResources.Modules.GetWeather
-- Decompile time: 4.08 ms

return {
    Number = function(a1) -- Line: 3
        game.Lighting:GetMinutesAfterMidnight()

        if a1 ~= "Sunny" and a1 ~= "Clear" then
            if a1 == "Partly Cloudy" then
                return 2
            end

            if a1 == "Mostly Cloudy" then
                return 3
            end

            if a1 == "Cloudy" then
                return 4
            end

            if a1 ~= "Flurries" and a1 ~= "Freezing Drizzle" and a1 ~= "Drizzle" then
                if a1 ~= "Snow Showers" and a1 ~= "Rain / Snow Showers" and a1 ~= "Showers" then
                    if a1 ~= "Snow" and a1 ~= "Rain / Snow" and a1 ~= "Rain" then
                        if a1 ~= "Heavy Snow"
                            and a1 ~= "Heavy Rain / Snow"
                            and a1 ~= "Heavy Rain"
                            and a1 ~= "Scattered Thunderstorms"
                            and a1 ~= "Isolated Thunderstorms"
                            and a1 ~= "Thunderstorms" then
                            if a1 == "Strong Thunderstorms" then
                                return 9
                            end

                            return
                        end

                        return 8
                    end

                    return 7
                end

                return 6
            end

            return 5
        end

        return 1
    end,
    String = function(a1, a2, a3, a4) -- Line: 27
        if a1 == 1 then
            if a3 == "Day" then
                return "Sunny"
            end

            return "Clear"
        end

        if a1 == 2 then
            return "Partly Cloudy"
        end

        if a1 == 3 then
            return "Mostly Cloudy"
        end

        if a1 == 4 then
            return "Cloudy"
        end

        if a1 == 5 then
            if a2 < 31 then
                return "Flurries"
            end

            if a2 < 34 then
                return "Freezing Drizzle"
            end

            return "Drizzle"
        end

        if a1 == 6 then
            if a4 == 1 then
                return "Isolated Thunderstorms"
            end

            if a4 == 2 then
                return "Thunderstorms"
            end

            if a2 < 31 then
                return "Snow Showers"
            end

            if a2 < 34 then
                return "Rain / Snow Showers"
            end

            return "Showers"
        end

        if a1 == 7 then
            if a4 == 1 then
                return "Scattered Thunderstorms"
            end

            if a4 == 2 then
                return "Thunderstorms"
            end

            if a2 < 31 then
                return "Snow"
            end

            if a2 < 34 then
                return "Rain / Snow"
            end

            return "Rain"
        end

        if a1 ~= 8 then
            if a1 == 9 then
                return "Strong Thunderstorms"
            end

            return
        end

        if a4 == 1 or a4 == 2 then
            return "Thunderstorms"
        end

        if a2 < 31 then
            return "Heavy Snow"
        end

        if a2 < 34 then
            return "Heavy Rain / Snow"
        end

        return "Heavy Rain"
    end,
}