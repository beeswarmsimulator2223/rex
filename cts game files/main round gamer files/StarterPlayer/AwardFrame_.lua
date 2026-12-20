-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.AwardFrame_
-- Decompile time: 40.79 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
;(game:GetService("StarterGui")):SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
;(game:GetService("StarterGui")):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Notification = require(game.ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (PlayerGui:WaitForChild("Notifications")):WaitForChild("Notifications")
local v1 = game.ReplicatedStorage:WaitForChild("onammochange")
local onReward = game:GetService("ReplicatedStorage"):WaitForChild("onReward")
local u67 = game:GetService("TweenService")
local u72 = TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)

function comma_value(a1) -- Line: 17
    local v1 = a1

    if a1 then
        local v2, v3

        repeat
            v2, v3 = string.gsub(v1, "^(-?%d+)(%d%d%d)", "%1,%2")
            k = v3
            v1 = v2
        until k == 0
    end

    return v1
end

local u74 = nil
local u75 = nil
local u76 = nil
local u77 = nil
local MouseModule = require(game.ReplicatedStorage.MouseModule)

local function yoh() -- Line: 36; upvalues: MouseModule (val), LocalPlayer (val), u74 (ref), u75 (ref), u76 (ref)
    local v1, v2 = MouseModule.MouseEnterLeaveEvent(LocalPlayer.PlayerGui.SpawnGui.TopBar.Level)
    v1:Connect(function() -- Line: 38; upvalues: u74 (upval), u75 (upval)
        local Level = game.Players.LocalPlayer.PlayerGui.SpawnGui.TopBar.Level
        local v1 = u74
        Level.Text = (comma_value((math.floor(v1)))) .. "/" .. comma_value(u75)
    end)

    v2:Connect(function() -- Line: 41; upvalues: u76 (upval)
        game.Players.LocalPlayer.PlayerGui.SpawnGui.TopBar.Level.Text = "Level " .. u76
    end)

    local v3, v4 = MouseModule.MouseEnterLeaveEvent(LocalPlayer.PlayerGui.SpawnGui.TopBar.MainCurrency)
    v3:Connect(function() -- Line: 45
        local MainCurrency = game.Players.LocalPlayer.PlayerGui.SpawnGui.TopBar.MainCurrency
        MainCurrency.Text = (comma_value(shared.totalPounds2)) .. "💷"
    end)

    v4:Connect(function() -- Line: 48
        local MainCurrency = game.Players.LocalPlayer.PlayerGui.SpawnGui.TopBar.MainCurrency
        MainCurrency.Text = (comma_value(shared.totalMoney2)) .. "💴"
    end)

    return nil
end

onReward.OnClientEvent:Connect(function(a1)
    -- Line: 54
    -- upvalues: LocalPlayer (val), Notification (val), Notifications (val)
    local u5 = Instance.new("Sound", LocalPlayer.PlayerGui)
    u5.SoundId = "rbxassetid://12222152"
    u5.Volume = 0.8
    u5.PlaybackSpeed = 1.2
    u5.SoundGroup = game.SoundService.Unaffected

    u5:Play()
    task.wait(0.5)

    local v1 = {
        Common = {"Nice!", "Cool!"},
        Uncommon = {"Ooh!", "Wow!"},
        Rare = {"Awesome!", "Woah!"},
        Legendary = {"WHAT!", "HOW!"},
        Ultra = {"OMG!", "NO WAY!"},
    }
    local v2 = {
        Common = Color3.fromRGB(234, 234, 234),
        Uncommon = Color3.fromRGB(170, 234, 156),
        Rare = Color3.fromRGB(94, 136, 234),
        Legendary = Color3.fromRGB(255, 92, 108),
        Ultra = Color3.fromRGB(157, 71, 255),
    }
    local u64 = Instance.new("Sound", LocalPlayer.PlayerGui)
    u64.SoundId = "rbxassetid://118248543183940"
    u64.Volume = 0.8
    u64.SoundGroup = game.SoundService.Unaffected

    u64:Play()

    local type = a1.type
    local amount = a1.amount
    local rarity = a1.rarity
    local v3 = if type ~= "Crate" then amount else "1"
    v3 = comma_value((tostring(v3)))

    Notification.New(
        Notifications,
        ("%* You got %* %*"):format(v1[rarity][math.random(1, #v1[rarity])], v3, not (type ~= "Crate") and ("%* %*"):format(amount, type) or type),
        true,
        {TextColor3 = v2[rarity]}
    )

    task.spawn(function() -- Line: 95; upvalues: u5 (val), u64 (val)
        task.wait(5)
        u5:Destroy()
        u64:Destroy()
    end)
end)

;(game.ReplicatedStorage:WaitForChild("PlaytimeReward")).OnClientEvent:Connect(function()
    -- Line: 102
    -- upvalues: Notification (val), Notifications (val)
    Notification.New(
        Notifications,
        "Earned 🎫 1 Wheel Spin Ticket!",
        true,
        {TextColor3 = Color3.fromRGB(139, 228, 255)}
    )
end)

;(game.ReplicatedStorage:WaitForChild("alertnotif")).OnClientEvent:Connect(function(a1, a2)
    -- Line: 106
    -- upvalues: Notification (val), Notifications (val)
    Notification.New(
        Notifications,
        a1,
        true,
        a2 or {TextColor3 = Color3.fromRGB(255, 255, 255)}
    )
end)

;(game.ReplicatedStorage:WaitForChild("actionreward")).OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6)
    -- Line: 110
    -- upvalues: Notification (val), Notifications (val)
    local v1

    if a1 == "action" then
        local New = Notification.New
        v1 = a3 and (" for %*"):format(a3) or ""

        New(
            Notifications,
            ("Earned %* %*%*%*"):format(a5, a4, if not (a5 > 1) then "" else "s", v1),
            true,
            {TextColor3 = a6 or Color3.fromRGB(125, 194, 255)}
        )

        return
    end

    if a1 == "receive" then
        local New_2 = Notification.New
        v1 = if not a5 then "" else if not (a5 > 1) then "" else "s"

        New_2(
            Notifications,
            ("%* by %* (%*%*)"):format(a3, a2, a4 and ("+%* %*"):format(a5, a4) or "", v1),
            true,
            {TextColor3 = a6 or Color3.fromRGB(119, 255, 250)}
        )

        return
    end

    if a1 == "teamwork" then
        local New_3 = Notification.New
        v1 = if not a5 then "" else if not (a5 > 1) then "" else "s"

        New_3(
            Notifications,
            ("Teamwork! %*%*%*%*"):format(if not a5 then "" else "+", a5 or "", a4 and (" %*"):format(a4) or "", v1),
            false,
            {TextColor3 = a6 or Color3.fromRGB(87, 198, 82)}
        )

        return
    end

    if a1 == "teamwork2" then
        local New_4 = Notification.New
        v1 = if not a5 then "" else if not (a5 > 1) then "" else "s"

        New_4(
            Notifications,
            ("Protecting flag! %*%*%*%*"):format(if not a5 then "" else "+", a5 or "", a4 and (" %*"):format(a4) or "", v1),
            false,
            {TextColor3 = a6 or Color3.fromRGB(174, 225, 79)}
        )
    end
end)

;(game.ReplicatedStorage:WaitForChild("currencyupdate")).OnClientEvent:Connect(function(a1, a2)
    -- Line: 122
    -- upvalues: u74 (ref), u75 (ref), u76 (ref), u77 (ref), LocalPlayer (val)
    if a1 then
        shared.totalMoney2 = a1
    end

    u74 = a2
    u75 = 1000
    u76 = 1

    while true do
        if not (u75 <= u74) then
            break
        end

        u74 = u74 - u75
        u75 = u75 + 500
        u76 = u76 + 1
    end

    u77 = u76
    LocalPlayer.PlayerGui.SpawnGui.TopBar.MainCurrency.Text = (comma_value(a1)) .. "💴"
    LocalPlayer.PlayerGui.SpawnGui.TopBar.Level.Frame.Frame.Size = UDim2.new(u74 / u75, 0, 1, 0)
end)

local u133 = nil
local u134 = nil
local u135 = 1
local u136 = nil
local u137 = 0
local u138 = 0
local u144 = TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
local u149 = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

local function cancelFadeTask() -- Line: 153; upvalues: u136 (ref)
    if u136 then
        task.cancel(u136)

        u136 = nil
    end
end

local function fadeOutFrame(a1) -- Line: 160; upvalues: u67 (val), u144 (val)
    if a1 and a1.Parent then
        for i, v in ipairs(a1:GetChildren()) do
            if v:IsA("TextLabel") or v:IsA("TextButton") then
                u67:Create(
                    v,
                    u144,
                    {TextTransparency = 1, TextStrokeTransparency = 1}
                ):Play()
            end
        end

        local v1 = u67:Create(
            a1,
            u144,
            {BackgroundTransparency = 1}
        )
        v1.Completed:Connect(function() -- Line: 168; upvalues: a1 (val)
            if a1 and a1.Parent then
                a1:Destroy()
            end
        end)

        v1:Play()
    end
end

local function clearActive()
    -- Line: 174
    -- upvalues: u136 (ref), u133 (ref), fadeOutFrame (val), u134 (ref), u135 (ref), u137 (ref), u138 (ref)
    if u136 then
        task.cancel(u136)

        u136 = nil
    end

    if u133 and u133.Parent then
        fadeOutFrame(u133)
    end

    u133 = nil
    u134 = nil
    u135 = 1
    u137 = 0
    u138 = 0
end

local function setFrameTransparent(a1) -- Line: 186
    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("TextLabel") or v:IsA("TextButton") then
            v.TextTransparency = 1
            v.TextStrokeTransparency = 1
        end
    end

    a1.BackgroundTransparency = 1
end

local function fadeInFrame(a1) -- Line: 196; upvalues: u67 (val), u149 (val)
    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("TextLabel") or v:IsA("TextButton") then
            u67:Create(
                v,
                u149,
                {TextTransparency = 0, TextStrokeTransparency = 0.5}
            ):Play()
        end
    end

    u67:Create(
        a1,
        u149,
        {BackgroundTransparency = 0.5}
    ):Play()
end

local function scheduleFrameExpiry(a1)
    -- Line: 205
    -- upvalues: u136 (ref), u133 (ref), fadeOutFrame (val), u134 (ref), u135 (ref), u137 (ref), u138 (ref)
    if u136 then
        task.cancel(u136)

        u136 = nil
    end

    u136 = task.delay(
        3,
        function()
            -- Line: 207
            -- upvalues: u133 (upval), a1 (val), fadeOutFrame (upval), u134 (upval), u135 (upval), u137 (upval)
            -- upvalues: u138 (upval), u136 (upval)
            if u133 == a1 then
                fadeOutFrame(a1)

                u133 = nil
                u134 = nil
                u135 = 1
                u137 = 0
                u138 = 0
                u136 = nil
            end
        end
    )
end

local function updateMultiplierText(a1, a2) -- Line: 220; upvalues: u135 (ref)
    a1.Main.Text = u135 > 1 and a2 .. " x" .. u135 or a2
end

local function updateRewardsText(a1, a2) -- Line: 224; upvalues: u137 (ref), u138 (ref)
    local v1

    if not a2 then
        v1 = u137
        a1.Rewards.Text = "<font color=\"rgb(17, 140, 79)\">+"
            .. (comma_value((tostring(v1)))) .. "💴</font>"

        return
    end

    local Rewards = a1.Rewards
    v1 = u137
    local v2 = comma_value((tostring(v1)))
    local v3 = u138
    Rewards.Text = "<font color=\"rgb(17, 140, 79)\">+"
        .. v2
            .. "💴</font><font color=\"rgb(0, 128, 240)\"> +"
                .. (comma_value((tostring(v3)))) .. "XP</font>"
end

local function showAwardFrame(a1, a2, a3, a4, a5, a6)
    -- Line: 232
    -- upvalues: LocalPlayer (val), u134 (ref), u133 (ref), u135 (ref), u137 (ref), u138 (ref), updateRewardsText (val)
    -- upvalues: u136 (ref), fadeOutFrame (val), setFrameTransparent (val), fadeInFrame (val)
    if not LocalPlayer.PlayerGui:FindFirstChild("ScreenGui") then
        a1:Destroy()
        return
    end

    if u134 == a2 and u133 and u133.Parent then
        u135 = u135 + 1
        u137 = u137 + (a4 or 0)
        u138 = u138 + (a5 or 0)
        u133.Main.Text = u135 > 1 and a3 .. " x" .. u135 or a3
        local v1 = a5 ~= nil

        updateRewardsText(u133, v1)

        if a6 and u133:FindFirstChild("Extra") then
            u133.Extra.Text = a6
        end

        if u136 then
            task.cancel(u136)

            u136 = nil
        end

        local u65 = u133

        if u136 then
            task.cancel(u136)

            u136 = nil
        end

        u136 = task.delay(
            3,
            function()
                -- Line: 207
                -- upvalues: u133 (upval), u65 (val), fadeOutFrame (upval), u134 (upval), u135 (upval), u137 (upval)
                -- upvalues: u138 (upval), u136 (upval)
                if u133 == u65 then
                    fadeOutFrame(u65)

                    u133 = nil
                    u134 = nil
                    u135 = 1
                    u137 = 0
                    u138 = 0
                    u136 = nil
                end
            end
        )
        a1:Destroy()

        return
    end

    if u136 then
        task.cancel(u136)

        u136 = nil
    end

    if u133 and u133.Parent then
        fadeOutFrame(u133)
    end

    u133 = nil
    u134 = nil
    u135 = 1
    u137 = 0
    u138 = 0
    u137 = a4 or 0
    u138 = a5 or 0

    if a6 and a1:FindFirstChild("Extra") then
        a1.Extra.Text = a6
    end

    updateRewardsText(a1, a5 ~= nil)

    a1.Position = UDim2.new(0.5, 0, 0.26, 0)
    a1.AnchorPoint = Vector2.new(0.5, 0.5)

    setFrameTransparent(a1)

    a1.Parent = LocalPlayer.PlayerGui.ScreenGui

    if a1:FindFirstChild("Sound") then
        a1.Sound.Playing = true
    end

    u135 = 1
    a1.Main.Text = a3

    fadeInFrame(a1)

    u133 = a1
    u134 = a2

    if u136 then
        task.cancel(u136)

        u136 = nil
    end

    u136 = task.delay(
        3,
        function()
            -- Line: 207
            -- upvalues: u133 (upval), a1 (val), fadeOutFrame (upval), u134 (upval), u135 (upval), u137 (upval)
            -- upvalues: u138 (upval), u136 (upval)
            if u133 == a1 then
                fadeOutFrame(a1)

                u133 = nil
                u134 = nil
                u135 = 1
                u137 = 0
                u138 = 0
                u136 = nil
            end
        end
    )
end

;(game.ReplicatedStorage:WaitForChild("Award")).OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 285
    -- upvalues: showAwardFrame (val), LocalPlayer (val), u67 (val), u74 (ref), u75 (ref), u76 (ref), u77 (ref)
    if a5 then
        shared.totalMoney2 = a5
    end

    if a7 then
        shared.totalPounds2 = a7
    end

    if a1 == "kill" then
        task.defer(function() -- Line: 290; upvalues: showAwardFrame (upval), a2 (val), a3 (val), a8 (val)
            local v1 = game.ReplicatedStorage.DestroyFrame:Clone()
            local CustomKO = shared.CustomKO
                and 0 < (shared.CustomKO:len()) and shared.CustomKO
                or "Target Destroyed!"

            showAwardFrame(v1, "DestroyFrame", CustomKO, a2, a3, a8)
        end)
    elseif a1 == "drone" then
        task.defer(function() -- Line: 296; upvalues: showAwardFrame (upval), a2 (val), a3 (val), a8 (val)
            local v1 = game.ReplicatedStorage.DroneFrame:Clone()
            showAwardFrame(v1, "DroneFrame", "Drone Destroyed!", a2, a3, a8)
        end)
    elseif a1 == "repair" then
        task.defer(function() -- Line: 302; upvalues: showAwardFrame (upval), a2 (val)
            local v1 = game.ReplicatedStorage.RepairFrame:Clone()
            showAwardFrame(v1, "RepairFrame", "Teammate Repaired!", a2, nil)
        end)
    elseif a1 == "assist" then
        task.defer(function() -- Line: 307; upvalues: showAwardFrame (upval), a2 (val), a3 (val)
            local v1 = game.ReplicatedStorage.AssistFrame:Clone()
            local CustomAssists = shared.CustomAssists
                and 0 < (shared.CustomAssists:len()) and shared.CustomAssists
                or "Assist!"

            showAwardFrame(v1, "AssistFrame", CustomAssists, a2, a3)
        end)
    elseif a1 == "assist2" then
        task.defer(function() -- Line: 314; upvalues: showAwardFrame (upval), a2 (val), a3 (val)
            local v1 = game.ReplicatedStorage.AssistFrame2:Clone()
            showAwardFrame(v1, "AssistFrame2", "Teammate Kill Confirmed!", a2, a3)
        end)
    elseif a1 == "assist3" then
        task.defer(function() -- Line: 319; upvalues: showAwardFrame (upval), a2 (val), a3 (val)
            local v1 = game.ReplicatedStorage.AssistFrame3:Clone()
            showAwardFrame(v1, "AssistFrame3", "Enemy Kill Denied!", a2, a3)
        end)
    elseif a1 == "cap" then
        task.defer(function() -- Line: 324; upvalues: showAwardFrame (upval), a2 (val), a3 (val)
            local v1 = game.ReplicatedStorage.CapFrame:Clone()
            local CustomCaps = shared.CustomCaps
                and 0 < (shared.CustomCaps:len()) and shared.CustomCaps
                or "Point Captured!"

            showAwardFrame(v1, "CapFrame", CustomCaps, a2, a3)
        end)
    elseif a1 == "hold" then
        task.defer(function() -- Line: 330; upvalues: showAwardFrame (upval), a2 (val), a3 (val)
            local v1 = game.ReplicatedStorage.HoldFrame:Clone()
            showAwardFrame(v1, "HoldFrame", "Holding Point!", a2, a3)
        end)
    elseif a1 == "flagcap" then
        task.defer(function() -- Line: 335; upvalues: showAwardFrame (upval), a2 (val), a3 (val)
            local v1 = game.ReplicatedStorage.FlagCapFrame:Clone()
            showAwardFrame(v1, "FlagCapFrame", "Flag Captured!", a2, a3)
        end)
    elseif a1 == "huntedsurvive" then
        task.defer(function() -- Line: 340; upvalues: showAwardFrame (upval), a2 (val), a3 (val)
            local v1 = game.ReplicatedStorage.HuntedSurviveFrame:Clone()
            showAwardFrame(v1, "HuntedSurviveFrame", "Survived Hunt!", a2, a3)
        end)
    elseif a1 == "WO" then
        local u54 = game.ReplicatedStorage.WOFrame:Clone()
        task.spawn(function() -- Line: 346; upvalues: u54 (val)
            u54.Main.Text = shared.CustomWO or "Wiped Out!"
        end)

        local v1 = {u54.Sound, u54.Sound2, u54.Sound3, u54.Sound4, u54.Sound5}
        v1[math.random(1, #v1)]:Play()

        u54.Parent = LocalPlayer.PlayerGui.ScreenGui
        task.defer(function() -- Line: 355; upvalues: u54 (val), u67 (upval)
            local v1 = 15

            for i = 1, 14 do
                v1 = v1 - 1

                if u54:FindFirstChild("Timer") then
                    u54.Timer.Text = "Respawning in " .. v1
                end

                wait(1)
            end

            if u54:FindFirstChild("Timer") then
                u54.Timer.Text = "Respawning..."
                u67:Create(
                    u54.Main,
                    TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {TextTransparency = 1}
                ):Play()

                u67:Create(
                    u54.Main,
                    TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {TextStrokeTransparency = 1}
                ):Play()

                u67:Create(
                    u54.Timer,
                    TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {TextTransparency = 1}
                ):Play()

                u67:Create(
                    u54.Timer,
                    TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {TextStrokeTransparency = 1}
                ):Play()

                u67:Create(
                    u54,
                    TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {BackgroundTransparency = 1}
                ):Play()
            end

            wait(1)
            u54:Destroy()

            return nil
        end)
    elseif a1 == "RoundEnd"
        and workspace.Drones:FindFirstChild((("Drone%*"):format(LocalPlayer.Name)))
        and _G.drone then
        _G.droneremove()
    end

    u74 = a6
    u75 = 1000
    u76 = 1

    while true do
        if not (u75 <= u74) then
            break
        end

        u74 = u74 - u75
        u75 = u75 + 500
        u76 = u76 + 1
    end

    if u77 < u76 then
        print("level up from " .. u77 .. " to " .. u76)

        LocalPlayer.PlayerGui.SpawnGui.TopBar.Level.Frame.Frame.Size = UDim2.new(u74 / u75, 0, 1, 0)
    end

    u77 = u76

    if a1 ~= "WO" then
        LocalPlayer.PlayerGui.SpawnGui.TopBar.MainCurrency.Text = (comma_value(a5)) .. "💴"
        LocalPlayer.PlayerGui.SpawnGui.TopBar.Level.Frame.Frame.Size = UDim2.new(u74 / u75, 0, 1, 0)
    end
end)

game.ReplicatedStorage.Loaded.OnClientEvent:Connect(function(a1)
    -- Line: 401
    -- upvalues: u74 (ref), u75 (ref), u76 (ref), u77 (ref), yoh (val)
    u74 = a1.xp
    u75 = 1000
    u76 = 1

    while true do
        if not (u75 <= u74) then
            break
        end

        u74 = u74 - u75
        u75 = u75 + 500
        u76 = u76 + 1
    end

    u77 = u76
    pcall(function() -- Line: 413; upvalues: yoh (upval), u74 (upval), u75 (upval), u76 (upval)
        yoh(u74, u75, u76)
    end)
end)

v1.OnClientEvent:Connect(function(a1) -- Line: 418; upvalues: LocalPlayer (val), u67 (val), u72 (val)
    if LocalPlayer.PlayerGui:FindFirstChild("Warnings") then
        local Ammo = LocalPlayer.PlayerGui.Warnings:FindFirstChild("Ammo")

        if Ammo then
            Ammo.Text = ("+%* Ready rack"):format(a1)
            pcall(function() -- Line: 425; upvalues: LocalPlayer (upval)
                LocalPlayer.PlayerGui.Warnings.dink:Play()
            end)

            u67:Create(
                Ammo,
                u72,
                {TextTransparency = 0, TextStrokeTransparency = 0.8}
            ):Play()

            task.wait(4)

            u67:Create(
                Ammo,
                u72,
                {TextTransparency = 1, TextStrokeTransparency = 1}
            ):Play()
        end
    end
end)

game.ReplicatedStorage.tuff.OnClientEvent:Connect(function() -- Line: 436
    while true do end
end)