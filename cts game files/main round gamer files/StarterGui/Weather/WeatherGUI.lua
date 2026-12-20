-- Script path: game:GetService("StarterGui").Weather.WeatherGUI
-- Decompile time: 6.01 ms

wait(1)

local LocalPlayer = game.Players.LocalPlayer
local New = script.Parent.New
local Weather = game.ReplicatedStorage:WaitForChild("WeatherResources").Weather
local Value = Weather.Day.DayBegin.Value
local Value_2 = Weather.Day.NightBegin.Value
local Settings = Weather.Parent.Settings
local Current = Weather.Current
local Monthly = Weather.Monthly
local ForecastDay = Weather.ForecastDay
local ForecastNight = Weather.ForecastNight
local u28 = {
    Sunny = 210606383,
    Clear = 211037338,
    ["Partly Cloudy"] = 211037317,
    ["Partly Cloudy Night"] = 211037326,
    ["Mostly Cloudy"] = 211037317,
    ["Mostly Cloudy Night"] = 211037326,
    Cloudy = 211037334,
    Flurries = 211037337,
    ["Snow Showers"] = 211037312,
    Snow = 211037312,
    ["Heavy Snow"] = 211037325,
    ["Freezing Drizzle"] = 211037320,
    ["Rain / Snow Showers"] = 211037320,
    ["Rain / Snow"] = 211037320,
    ["Heavy Rain / Snow"] = 211037320,
    Drizzle = 211037321,
    Showers = 211037321,
    Rain = 211037321,
    ["Heavy Rain"] = 211037330,
    Thunderstorms = 211037310,
    ["Strong Thunderstorms"] = 211037310,
    ["Isolated Thunderstorms"] = 211037319,
    ["Isolated Thunderstorms Night"] = 211037319,
    ["Scattered Thunderstorms"] = 211037319,
    ["Scattered Thunderstorms Night"] = 211037319,
}

function GetCurrentWeather()
    -- Line: 44
    -- upvalues: Current (val), Value (val), Value_2 (val), u28 (val), New (val), Settings (val)
    local MinutesAfterMidnight = game.Lighting:GetMinutesAfterMidnight()
    local Value_3 = Current.Weather.Value
    local v1 = if not (Value < MinutesAfterMidnight) then
        if not u28[Value_3 .. " Night"] then u28[Value_3] else u28[Value_3 .. " Night"]
    else
        if not (MinutesAfterMidnight < Value_2) then
            if not u28[Value_3 .. " Night"] then u28[Value_3] else u28[Value_3 .. " Night"]
        else
            u28[Value_3]
    local v2 = if Value_3 == "Strong Thunderstorms" then
        true
    else
        if Value_3 == "Heavy Rain" then
            true
        else
            if Value_3 == "Heavy Rain / Snow" then true else not (Value_3 ~= "Heavy Snow")
    New.CurrentWeather.Image = "rbxassetid://" .. v1

    if not v2 then
        New.CurrentWeather.Alert.Image = ""
    else
        New.CurrentWeather.Alert.Image = "rbxassetid://210639854"
    end

    if not Settings.UseMetric.Value then
        New.CurrentTemp.Text = Current.Temperature.Value .. "*F"
        return
    end

    New.CurrentTemp.Text = (math.floor((Current.Temperature.Value - 32) * 0.5555555555555556))
        .. "*C"
end

function GetForecastImage(a1, a2) -- Line: 73; upvalues: Value (val), Value_2 (val), u28 (val)
    local MinutesAfterMidnight = game.Lighting:GetMinutesAfterMidnight()
    local v1 = if not (Value < MinutesAfterMidnight) then
        if not u28[a1 .. " Night"] then u28[a1] else u28[a1 .. " Night"]
    else
        if not (MinutesAfterMidnight < Value_2) then
            if not u28[a1 .. " Night"] then u28[a1] else u28[a1 .. " Night"]
        else
            u28[a1]
    local v2 = if a1 == "Strong Thunderstorms" then
        true
    else
        if a1 == "Heavy Rain" then
            true
        else
            if a1 == "Heavy Rain / Snow" then true else not (a1 ~= "Heavy Snow")
    a2.Image = "rbxassetid://" .. v1

    if v2 then
        a2.Alert.Image = "rbxassetid://210639854"
        return
    end

    a2.Alert.Image = ""
end

function UpdateWeather() -- Line: 92
end

New.Date.Text = Current.Parent.Day.Value

Current.Parent.Day.Changed:Connect(function(a1) -- Line: 98; upvalues: New (val)
    New.Date.Text = a1
end)

Current.Temperature.Changed:Connect(GetCurrentWeather)
Current.Weather.Changed:Connect(GetCurrentWeather)

game.Lighting.Changed:Connect(function(a1) -- Line: 101
    if a1 == "TimeOfDay" then
        UpdateWeather()
    end
end)

GetCurrentWeather()
UpdateWeather()