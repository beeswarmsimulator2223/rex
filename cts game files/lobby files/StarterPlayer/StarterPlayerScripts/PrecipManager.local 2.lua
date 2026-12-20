-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["PrecipManager.local 2"]
-- Decompile time: 7.06 ms

wait(1)
math.randomseed(tick())

local LocalPlayer = game.Players.LocalPlayer
local CurrentCamera_2 = game.Workspace.CurrentCamera
local TweenService = game:GetService("TweenService")
local WeatherResources = game.ReplicatedStorage.WeatherResources
local Current = WeatherResources.Weather.Current
local Parts = WeatherResources.Parts
local u24 = {167060276, 236328564, 236328548, 236328533}
local u29 = {167060296, 236328809, 236328781, 236328758}
local u34 = {167060342, 167060366, 236328734, 236328715, 236328701, 236328669, 236328595}
local Clouds = if not workspace.Terrain:FindFirstChild("Clouds") then
    Instance.new("Clouds")
else
    workspace.Terrain.Clouds
local Rain = require(WeatherResources.Modules.PrecipitationHandlers.Rain)
local Snow = require(WeatherResources.Modules.PrecipitationHandlers.Snow)
local Hail = require(WeatherResources.Modules.PrecipitationHandlers.Hail)
Clouds.Cover = 0.3
Clouds.Density = 0.5
Clouds.Parent = workspace.Terrain

function SetPrecip() -- Line: 32; upvalues: Current (val), Rain (ref), Hail (ref), Snow (ref), WeatherResources (val)
    local success, err = pcall(function()
        -- Line: 33
        -- upvalues: Current (upval), Rain (upval), Hail (upval), Snow (upval)
        if Current.Weather.Value == "Drizzle" then
            Rain:SetIntensityRatio(0.1)
            Rain:Enable()
            Hail:Disable()
            Snow:Disable()

            return
        end

        if Current.Weather.Value == "Showers" then
            Rain:SetIntensityRatio(0.2)
            Rain:Enable()
            Hail:Disable()
            Snow:Disable()

            return
        end

        if Current.Weather.Value == "Rain" then
            Rain:SetIntensityRatio(0.3)
            Rain:Enable()
            Hail:Disable()
            Snow:Disable()

            return
        end

        if Current.Weather.Value ~= "Heavy Rain" and Current.Weather.Value ~= "Thunderstorms" then
            if Current.Weather.Value == "Strong Thunderstorms" then
                Rain:SetIntensityRatio(0.5)
                Rain:Enable()
                Hail:SetIntensityRatio(0.25)
                Hail:Enable()
                Snow:Disable()

                return
            end

            if Current.Weather.Value == "Flurries" then
                Rain:Disable()
                Hail:Disable()
                Snow:SetIntensityRatio(0.1)
                Snow:Enable()

                return
            end

            if Current.Weather.Value == "Snow Showers" then
                Rain:Disable()
                Hail:Disable()
                Snow:SetIntensityRatio(0.2)
                Snow:Enable()

                return
            end

            if Current.Weather.Value == "Snow" then
                Rain:Disable()
                Hail:Disable()
                Snow:SetIntensityRatio(0.3)
                Snow:Enable()

                return
            end

            if Current.Weather.Value == "Heavy Snow" then
                Rain:Disable()
                Hail:Disable()
                Snow:SetIntensityRatio(0.4)
                Snow:Enable()

                return
            end

            if Current.Weather.Value == "Freezing Drizzle" then
                Rain:SetIntensityRatio(0.1)
                Rain:Enable()
                Hail:Disable()
                Snow:SetIntensityRatio(0.1)
                Snow:Enable()

                return
            end

            if Current.Weather.Value == "Rain / Snow Showers" then
                Rain:SetIntensityRatio(0.2)
                Rain:Enable()
                Hail:Disable()
                Snow:SetIntensityRatio(0.2)
                Snow:Enable()

                return
            end

            if Current.Weather.Value == "Rain / Snow" then
                Rain:SetIntensityRatio(0.3)
                Rain:Enable()
                Hail:Disable()
                Snow:SetIntensityRatio(0.3)
                Snow:Enable()

                return
            end

            if Current.Weather.Value ~= "Heavy Rain / Snow" then
                Rain:Disable()
                Hail:Disable()
                Snow:Disable()

                return
            end

            Rain:SetIntensityRatio(0.4)
            Rain:Enable()
            Hail:Disable()
            Snow:SetIntensityRatio(0.4)
            Snow:Enable()

            return
        end

        Rain:SetIntensityRatio(0.4)
        Rain:Enable()
        Hail:Disable()
        Snow:Disable()
    end)

    if not success then
        warn("REDON TECH WEATHER SYSTEM HAS RELOADED ITS RAIN MODULES THIS MAY CAUSE LAG PLEASE **REMOVE ACS** TO PREVENT THIS ISSUE | Error: ", err)

        local PrecipitationHandlers = WeatherResources.Modules.PrecipitationHandlers
        local v1 = PrecipitationHandlers:Clone()

        PrecipitationHandlers:Destroy()

        v1.Parent = WeatherResources.Modules
        Rain = require(v1.Rain)
        Snow = require(v1.Snow)
        Hail = require(v1.Hail)
    end
end

function Precipitate() -- Line: 125; upvalues: Clouds (ref), Current (val), TweenService (val)
    local v1

    if not Clouds then
        Clouds = Instance.new("Clouds")
        Clouds.Parent = workspace.Terrain
    end

    wait(1)

    if Current.Weather.Value == "Drizzle"
        or Current.Weather.Value == "Showers"
        or Current.Weather.Value == "Rain"
        or Current.Weather.Value == "Heavy Rain"
        or Current.Weather.Value == "Thunderstorms"
        or Current.Weather.Value == "Strong Thunderstorms"
        or Current.Weather.Value == "Flurries"
        or Current.Weather.Value == "Snow Showers"
        or Current.Weather.Value == "Snow"
        or Current.Weather.Value == "Heavy Snow"
        or Current.Weather.Value == "Freezing Drizzle"
        or Current.Weather.Value == "Rain / Snow Showers"
        or Current.Weather.Value == "Rain / Snow"
        or Current.Weather.Value == "Heavy Rain / Snow"
        or Current.Weather.Value == "Cloudy" then
        v1 = TweenInfo.new(5)
        TweenService:Create(
            Clouds,
            v1,
            {Cover = 1, Density = 1}
        ):Play()
    elseif Current.Weather.Value == "Partly Cloudy" then
        v1 = TweenInfo.new(5)
        TweenService:Create(
            Clouds,
            v1,
            {Cover = 0.3, Density = 0.5}
        ):Play()
    elseif Current.Weather.Value ~= "Mostly Cloudy" then
        v1 = TweenInfo.new(5)
        TweenService:Create(
            Clouds,
            v1,
            {Cover = 0, Density = 0}
        ):Play()
    else
        v1 = TweenInfo.new(5)
        TweenService:Create(
            Clouds,
            v1,
            {Cover = 0.684, Density = 0.5}
        ):Play()
    end

    SetPrecip()
end

local Function = Rain.CollisionMode.Function

Rain:SetCollisionMode(
    Function,
    function(a1) -- Line: 168
        return a1.Transparency <= 0.97
    end
)

local Function_2 = Rain.CollisionMode.Function
Snow:SetCollisionMode(
    Function_2,
    function(a1) -- Line: 174
        return a1.Transparency <= 0.97
    end
)

local Function_3 = Rain.CollisionMode.Function
Hail:SetCollisionMode(
    Function_3,
    function(a1) -- Line: 180
        return a1.Transparency <= 0.97
    end
)

SetPrecip()
Precipitate()
Current.Weather.Changed:Connect(Precipitate)

local LocalPlayer_2 = game.Players.LocalPlayer
local CurrentCamera = workspace.CurrentCamera

game.Workspace.ChildAdded:Connect(function(a1)
    -- Line: 193
    -- upvalues: CurrentCamera (val), u24 (val), u29 (val), u34 (val)
    if a1.Name == "Lightning" then
        local v1 = if not ((CurrentCamera.CFrame.Position - a1:WaitForChild("Lightning").Position).magnitude
            < 1000) then
            if not ((CurrentCamera.CFrame.Position - a1:WaitForChild("Lightning").Position).magnitude
                < 3000) then
                u34[math.random(1, #u34)]
            else
                u29[math.random(1, #u29)]
        else
            u24[math.random(1, #u24)]
        local Sound = Instance.new("Sound")
        Sound.Parent = script
        Sound.SoundId = "rbxassetid://" .. v1
        Sound.Volume = 1
        Sound.PlaybackSpeed = 1 + math.random(-2, 2) / 10

        Sound:Play()
        wait(20)
        Sound:remove()
    end
end)

game.Workspace.Terrain.ChildRemoved:Connect(function(a1) -- Line: 213; upvalues: Clouds (ref), LocalPlayer (val)
    if a1 == Clouds then
        if 0 < LocalPlayer.Character.Humanoid.Health then
            repeat
                wait(1)
            until LocalPlayer.Character.Humanoid.Health < 0
        end

        Clouds = Instance.new(Clouds)
        Clouds.Parent = workspace.Terrain

        SetPrecip()
        Precipitate()
    end
end)

SetPrecip()