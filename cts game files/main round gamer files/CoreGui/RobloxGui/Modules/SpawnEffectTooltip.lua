-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SpawnEffectTooltip
-- Decompile time: 6.07 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local AppStorageService = game:GetService("AppStorageService")
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local Foundation = require(CorePackages.Packages.Foundation)
local SpawnEffectTooltipApp = require(script.SpawnEffectTooltipApp)
local u41 = game:DefineFastInt("SpawnEffectTooltipDelaySeconds", 3)
local u47 = game:DefineFastInt("SpawnEffectTooltipMaxPollSeconds", 60)

local function hasSeenTooltip() -- Line: 17; upvalues: AppStorageService (val)
    local success, err = pcall(function() -- Line: 18; upvalues: AppStorageService (upval)
        return AppStorageService:GetItem("HasSeenFirstSpawnEffect")
    end)
    return success and err == "true"
end

local function markTooltipSeen() -- Line: 24; upvalues: AppStorageService (val)
    pcall(function() -- Line: 25; upvalues: AppStorageService (upval)
        AppStorageService:SetItem("HasSeenFirstSpawnEffect", "true")
        AppStorageService:Flush()
    end)
end

local function showToast()
    -- Line: 31
    -- upvalues: CoreGui (val), ReactRoblox (val), AppStorageService (val), React (val), Foundation (val)
    -- upvalues: SpawnEffectTooltipApp (val)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "SpawnEffectTooltip"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 10
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = CoreGui
    local u11 = ReactRoblox.createRoot(ScreenGui)

    pcall(function() -- Line: 25; upvalues: AppStorageService (upval)
        AppStorageService:SetItem("HasSeenFirstSpawnEffect", "true")
        AppStorageService:Flush()
    end)

    u11:render(
        (React.createElement(
            Foundation.FoundationProvider,
            {colorMode = Foundation.Enums.ColorMode.Dark},
            {
                App = React.createElement(
                    SpawnEffectTooltipApp,
                    {
                        onDismissed = function() -- Line: 47; upvalues: u11 (val), ScreenGui (val)
                            task.defer(function() -- Line: 48; upvalues: u11 (upval), ScreenGui (upval)
                                u11:unmount()
                                ScreenGui:Destroy()
                            end)
                        end,
                    }
                ),
            }
        ))
    )
end

return function() -- Line: 57; upvalues: Players (val), AppStorageService (val), u47 (val), u41 (val), showToast (val)
    if game:GetEngineFeature("SpawnEffectPlayedSignal") and game:GetEngineFeature("HasSeenFirstSpawnEffect") then
        local LocalPlayer = Players.LocalPlayer

        if not LocalPlayer then
            return
        end

        local EngineFeature = game:GetEngineFeature("ReadHasRobloxSubscriptionLua")
            and LocalPlayer.HasRobloxSubscription

        if not EngineFeature then
            return
        end

        local success, err = pcall(function() -- Line: 18; upvalues: AppStorageService (upval)
            return AppStorageService:GetItem("HasSeenFirstSpawnEffect")
        end)

        if success and err == "true" then
            return
        end

        local function hasSpawnEffectPlayed() -- Line: 79; upvalues: LocalPlayer (val)
            return LocalPlayer:HasSpawnEffectPlayed()
        end

        task.spawn(function()
            -- Line: 86
            -- upvalues: LocalPlayer (val), u47 (upval), u41 (upval), AppStorageService (upval), showToast (upval)
            local v1 = 0

            while not LocalPlayer:HasSpawnEffectPlayed() do
                if u47 <= v1 then
                    return
                end

                task.wait(0.5)

                v1 = v1 + 0.5
            end

            task.delay(
                u41,
                function() -- Line: 96; upvalues: AppStorageService (upval), showToast (upval)
                    local success, err = pcall(function() -- Line: 18; upvalues: AppStorageService (upval)
                        return AppStorageService:GetItem("HasSeenFirstSpawnEffect")
                    end)

                    if not success or not (err == "true") then
                        showToast()
                    end
                end
            )
        end)
    end
end