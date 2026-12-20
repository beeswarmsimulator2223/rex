-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["AwardFrame.local 2"]
-- Decompile time: 10.39 ms

local LocalPlayer = game:GetService("Players").LocalPlayer

function comma_value(a1) -- Line: 3
    local v1, v2
    local v3 = a1

    repeat
        v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", "%1,%2")
        k = v2
        v3 = v1
    until k == 0

    return v3
end

local onammochange = game.ReplicatedStorage:WaitForChild("onammochange")
local TweenService = game:GetService("TweenService")
local u22 = TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)

local function yuh(a1, a2, a3, a4) -- Line: 18; upvalues: LocalPlayer (val)
    if a1.Name == "DestroyFrame" then
        a1.Extra.Text = a4
    end

    a1.Rewards.Text = "<font color=\"rgb(17, 140, 79)\">"
        .. "+"
            .. (comma_value(a2))
                .. "💴"
                    .. "</font>"
                        .. "<font color=\"rgb(0, 128, 240)\">" .. " +" .. (comma_value(a3)) .. "XP</font>"
    local v1 = LocalPlayer.PlayerGui.ScreenGui:FindFirstChild(a1.Name)

    if v1 then
        v1:Destroy()
    end

    a1.Parent = LocalPlayer.PlayerGui.ScreenGui
    a1.Sound.Playing = true

    task.delay(
        3,
        function() -- Line: 25; upvalues: a1 (val)
            if a1:FindFirstChild("Main") then
                if a1.Name == "DestroyFrame" then
                    (game:GetService("TweenService")):Create(
                        a1.Extra,
                        TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {TextTransparency = 1}
                    ):Play()

                    ;(game:GetService("TweenService")):Create(
                        a1.Extra,
                        TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                        {TextStrokeTransparency = 1}
                    ):Play()
                end

                ;(game:GetService("TweenService")):Create(
                    a1.Main,
                    TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {TextTransparency = 1}
                ):Play()

                ;(game:GetService("TweenService")):Create(
                    a1.Main,
                    TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {TextStrokeTransparency = 1}
                ):Play()

                ;(game:GetService("TweenService")):Create(
                    a1.Rewards,
                    TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {TextTransparency = 1}
                ):Play()

                ;(game:GetService("TweenService")):Create(
                    a1.Rewards,
                    TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {TextStrokeTransparency = 1}
                ):Play()

                ;(game:GetService("TweenService")):Create(
                    a1,
                    TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {BackgroundTransparency = 1}
                ):Play()

                task.delay(
                    1,
                    function() -- Line: 36; upvalues: a1 (upval)
                        if a1 then
                            a1:Destroy()
                        end
                    end
                )
            end
        end
    )
end

;(game.ReplicatedStorage:WaitForChild("Award")).OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 41
    -- upvalues: yuh (val), LocalPlayer (val)
    shared.totalMoney2 = a5
    shared.totalPounds2 = a7

    if a1 == "kill" then
        task.defer(function() -- Line: 45; upvalues: yuh (upval)
            local u5 = game.ReplicatedStorage.DestroyFrame:Clone()
            task.spawn(function() -- Line: 47; upvalues: u5 (val)
                u5.Main.Text = shared.CustomKO or "Target Destroyed!"
            end)

            yuh(u5, 0, 0, "cuh")

            return nil
        end)
        return
    end

    if a1 == "repair" then
        task.defer(function() -- Line: 52; upvalues: a2 (val)
            local u5 = game.ReplicatedStorage.RepairFrame:Clone()
            task.spawn(function() -- Line: 54; upvalues: u5 (val)
                u5.Main.Text = "Teammate Repaired!"
            end)

            yuh2(u5, a2)

            return nil
        end)
        return
    end

    if a1 == "assist" then
        task.defer(function() -- Line: 59; upvalues: yuh (upval)
            local u5 = game.ReplicatedStorage.AssistFrame:Clone()
            task.spawn(function() -- Line: 61; upvalues: u5 (val)
                u5.Main.Text = shared.CustomAssist or "Assist!"
            end)

            yuh(u5, 6666, 666)

            return nil
        end)
        return
    end

    if a1 == "cap" then
        task.defer(function() -- Line: 66; upvalues: yuh (upval)
            local u5 = game.ReplicatedStorage.CapFrame:Clone()
            task.spawn(function() -- Line: 68; upvalues: u5 (val)
                u5.Main.Text = shared.CustomCaps or "Point Captured!"
            end)

            yuh(u5, 6666, 666)

            return nil
        end)
        return
    end

    if a1 ~= "WO" then
        if a1 == "RoundEnd" then
            print("round end")
        end

        return
    end

    _G.controllingdrone = false
    local u29 = game.ReplicatedStorage.WOFrame:Clone()

    task.spawn(function() -- Line: 76; upvalues: u29 (val)
        u29.Main.Text = shared.CustomWO or "Wiped Out!"
    end)

    local v1 = {u29.Sound, u29.Sound2, u29.Sound3, u29.Sound4, u29.Sound5}
    v1[math.random(1, #v1)]:Play()

    u29.Parent = LocalPlayer.PlayerGui.ScreenGui
    task.defer(function() -- Line: 85; upvalues: u29 (val)
        local v1 = 15

        for i = 1, 14 do
            v1 = v1 - 1

            if u29:FindFirstChild("Timer") then
                u29.Timer.Text = "Respawning in " .. v1
            end

            wait(1)
        end

        if u29:FindFirstChild("Timer") then
            u29.Timer.Text = "Respawning..."
            ;(game:GetService("TweenService")):Create(
                u29.Main,
                TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                {TextTransparency = 1}
            ):Play()

            ;(game:GetService("TweenService")):Create(
                u29.Main,
                TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                {TextStrokeTransparency = 1}
            ):Play()

            ;(game:GetService("TweenService")):Create(
                u29.Timer,
                TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                {TextTransparency = 1}
            ):Play()

            ;(game:GetService("TweenService")):Create(
                u29.Timer,
                TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                {TextStrokeTransparency = 1}
            ):Play()

            ;(game:GetService("TweenService")):Create(
                u29,
                TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                {BackgroundTransparency = 1}
            ):Play()
        end

        wait(1)
        u29:Destroy()

        return nil
    end)
end)

onammochange.OnClientEvent:Connect(function(a1)
    -- Line: 111
    -- upvalues: LocalPlayer (val), TweenService (val), u22 (val)
    if LocalPlayer.PlayerGui:FindFirstChild("Warnings") then
        local Ammo = LocalPlayer.PlayerGui.Warnings:FindFirstChild("Ammo")

        if Ammo then
            Ammo.Text = ("+%* Ready rack"):format(a1)
            pcall(function() -- Line: 118; upvalues: LocalPlayer (upval)
                LocalPlayer.PlayerGui.Warnings.dink:Play()
            end)

            TweenService:Create(
                Ammo,
                u22,
                {TextTransparency = 0, TextStrokeTransparency = 0.8}
            ):Play()

            task.wait(4)

            TweenService:Create(
                Ammo,
                u22,
                {TextTransparency = 1, TextStrokeTransparency = 1}
            ):Play()
        end
    end
end)