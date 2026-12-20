-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.SoundManager
-- Decompile time: 7.45 ms

local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local Shell = CoreGui:FindFirstChild("RobloxGui"):FindFirstChild("Modules"):FindFirstChild("Shell")
local Utility = require(Shell:FindFirstChild("Utility"))
local u33 = {
    BackgroundLoop = "RobloxMusic.ogg",
    Error = "Error.mp3",
    ButtonPress = "ButtonPress.mp3",
    MoveSelection = "MoveSelection.mp3",
    OverlayOpen = "OverlayOpen.mp3",
    PopUp = "PopUp.mp3",
    PurchaseSuccess = "PurchaseSuccess.mp3",
    ScreenChange = "ScreenChange.mp3",
    SideMenuSlideIn = "SideMenuSlideIn.mp3",
}
local u43 = {}

local function EaseOutCirc(a1, a2, a3, a4) -- Line: 33
    local v1 = a1 / a4 - 1
    return a3 * math.sqrt(1 - v1 * v1) + a2
end

local function IsGameRunning() -- Line: 39; upvalues: RunService (val)
    if UserSettings().GameSettings:InStudioMode()
        and (game:GetService("UserInputService"):GetPlatform()) ~= Enum.Platform.Windows then
        return RunService:IsRunning()
    end

    return true
end

function GetSoundManager()
    -- Line: 46
    -- upvalues: u43 (val), u33 (val), IsGameRunning (val), Utility (val), CoreGui (val), GuiService (val)
    local u0 = {SoundHolder = nil}
    local u2 = {}

    local function FindSoundObjectForName(a1) -- Line: 53; upvalues: u43 (upval)
        if u43[a1] then
            local v1 = table.remove(u43[a1], 1)

            if v1 then
                table.insert(u43[a1], v1)
                return v1
            end
        end
    end

    function u0.CreateSound(a1, a2) -- Line: 63; upvalues: u33 (upval)
        local v1 = "rbxasset://sounds/ui/Shell/" .. u33[a2]
        local Sound = Instance.new("Sound")
        Sound.Name = a2
        Sound.SoundId = v1

        return Sound
    end

    function u0.Play(a1, a2, a3, a4, a5, ...)
        -- Line: 74
        -- upvalues: u33 (upval), u43 (upval), u2 (val), IsGameRunning (upval)
        local v1
        local v2 = nil

        if not u33[a2] then
            spawn(function() -- Line: 95; upvalues: a2 (val)
                error("Unable to find sound: " .. tostring(a2))
            end)
            return v2
        end

        if not u43[a2] then
            v1 = nil
        else
            local v3 = table.remove(u43[a2], 1)

            if not v3 then
                v1 = nil
            else
                table.insert(u43[a2], v3)

                v1 = v3
            end
        end

        if not v1 then
            return v2
        end

        v1.Volume = a3 or 1
        v1.Looped = a4 or false
        v1.Pitch = a5 or 1

        v1:Play(...)

        u2[v1] = v1.Volume

        if not IsGameRunning() then
            v1.Volume = 0
        end

        return v1
    end

    function u0.IsPlaying(a1, a2) -- Line: 103; upvalues: u0 (val)
        local v1 = u0.SoundHolder:FindFirstChild(a2)

        if v1 then
            return v1.IsPlaying
        end

        return false
    end

    function u0.Stop(a1, a2, ...) -- Line: 111; upvalues: u0 (val), u33 (upval)
        if u0.SoundHolder and u33[a2] then
            local v1 = u0.SoundHolder:FindFirstChild(a2)

            if v1 then
                v1:Stop()
            end
        end
    end

    function u0.TweenSound(a1, a2, a3, a4) -- Line: 120; upvalues: u2 (val), Utility (upval), IsGameRunning (upval)
        u2[a2] = nil
        Utility.PropertyTweener(
            a2,
            "Volume",
            a2.Volume,
            a3,
            a4,
            function(...) -- Line: 123; upvalues: IsGameRunning (upval), Utility (upval)
                return IsGameRunning() and Utility.EaseInOutQuad(...) or 0
            end,
            true,
            function() -- Line: 127; upvalues: u2 (upval), a2 (val), a3 (val)
                u2[a2] = a3
            end
        )
    end

    ;(function()
        -- Line: 138
        -- upvalues: CoreGui (upval), u0 (val), u33 (upval), u43 (upval), GuiService (upval), IsGameRunning (upval)
        -- upvalues: u2 (val)
        local Folder_2, v1
        local Folder = Instance.new("Folder")
        Folder.Name = "AppShellSounds"
        Folder.Parent = CoreGui
        u0.SoundHolder = Folder

        for k, v in pairs(u33) do
            Folder_2 = Instance.new("Folder")
            Folder_2.Name = k
            Folder_2.Parent = u0.SoundHolder
            u43[k] = {}
            v1 = u0:CreateSound(k)
            v1.Parent = Folder_2

            table.insert(u43[k], v1)

            v1 = u0:CreateSound(k)
            v1.Parent = Folder_2

            table.insert(u43[k], v1)

            v1 = u0:CreateSound(k)
            v1.Parent = Folder_2

            table.insert(u43[k], v1)
        end

        local u18 = nil
        ;(GuiService:GetPropertyChangedSignal("SelectedCoreObject")):connect(function()
            -- Line: 159
            -- upvalues: GuiService (upval), u18 (ref)
            local SelectedCoreObject = GuiService.SelectedCoreObject

            if SelectedCoreObject and u18 then
                local MoveSelection = SelectedCoreObject:FindFirstChild("MoveSelection")

                if MoveSelection and MoveSelection:IsA("Sound") then
                    MoveSelection.Volume = 0.35
                    MoveSelection:Play()
                end
            end

            u18 = SelectedCoreObject
        end)

        if not IsGameRunning() then
            spawn(function() -- Line: 172; upvalues: IsGameRunning (upval), u2 (upval)
                while not IsGameRunning() do
                    wait(0.1)
                end

                for k, v in pairs(u2) do
                    k.Volume = v
                end
            end)
        end
    end)()

    return u0
end

return GetSoundManager()