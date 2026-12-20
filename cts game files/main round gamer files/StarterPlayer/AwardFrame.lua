-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.AwardFrame
-- Decompile time: 62.17 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
;(game:GetService("StarterGui")):SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
;(game:GetService("StarterGui")):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Notification = require(game.ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (PlayerGui:WaitForChild("Notifications")):WaitForChild("Notifications")
local v1 = game.ReplicatedStorage:WaitForChild("onammochange")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local onReward = ReplicatedStorage:WaitForChild("onReward")
local TweenService = game:GetService("TweenService")
local u71 = TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)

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

local u73 = nil
local u74 = nil
local u75 = nil
local u76 = nil
local MouseModule = require(game.ReplicatedStorage.MouseModule)

local function yoh() -- Line: 36; upvalues: MouseModule (val), LocalPlayer (val), u73 (ref), u74 (ref), u75 (ref)
    local v1, v2 = MouseModule.MouseEnterLeaveEvent(LocalPlayer.PlayerGui.SpawnGui.TopBar.Level)
    v1:Connect(function() -- Line: 38; upvalues: u73 (upval), u74 (upval)
        local Level = game.Players.LocalPlayer.PlayerGui.SpawnGui.TopBar.Level
        local v1 = u73
        Level.Text = (comma_value((math.floor(v1)))) .. "/" .. comma_value(u74)
    end)

    v2:Connect(function() -- Line: 41; upvalues: u75 (upval)
        game.Players.LocalPlayer.PlayerGui.SpawnGui.TopBar.Level.Text = "Level " .. u75
    end)

    local v3, v4 = MouseModule.MouseEnterLeaveEvent(LocalPlayer.PlayerGui.SpawnGui.TopBar.MainCurrency)
    v3:Connect(function() -- Line: 45
        local MainCurrency = game.Players.LocalPlayer.PlayerGui.SpawnGui.TopBar.MainCurrency
        MainCurrency.Text = (comma_value(shared.totalPounds2)) .. "💷"
    end)

    v4:Connect(function() -- Line: 48
        local MainCurrency = game.Players.LocalPlayer.PlayerGui.SpawnGui.TopBar.MainCurrency
        MainCurrency.Text = (comma_value((math.floor(shared.totalMoney2)))) .. "💴"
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

    local type_2 = a1.type
    local amount = a1.amount
    local rarity = a1.rarity
    local v3 = if type_2 ~= "Crate" then amount else "1"
    v3 = comma_value((tostring(v3)))

    Notification.New(
        Notifications,
        ("%* You got %* %*"):format(v1[rarity][math.random(1, #v1[rarity])], v3, not (type_2 ~= "Crate") and ("%* %*"):format(amount, type_2) or type_2),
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
    -- upvalues: u73 (ref), u74 (ref), u75 (ref), u76 (ref), LocalPlayer (val)
    if a1 then
        shared.totalMoney2 = a1
    end

    u73 = a2
    u74 = 1000
    u75 = 1

    while true do
        if not (u74 <= u73) then
            break
        end

        u73 = u73 - u74
        u74 = u74 + 500
        u75 = u75 + 1
    end

    u76 = u75
    LocalPlayer.PlayerGui.SpawnGui.TopBar.MainCurrency.Text = (comma_value((math.floor(a1)))) .. "💴"
    LocalPlayer.PlayerGui.SpawnGui.TopBar.Level.Frame.Frame.Size = UDim2.new(u73 / u74, 0, 1, 0)
end)

local u132 = nil
task.spawn(function() -- Line: 146; upvalues: ReplicatedStorage (val), u132 (ref)
    local KillcamRemote = ReplicatedStorage:WaitForChild("KillcamRemote", 120)

    if KillcamRemote then
        KillcamRemote.OnClientEvent:Connect(function(a1) -- Line: 149; upvalues: u132 (upval)
            if type(a1) == "table" and tonumber(a1.respawn) then
                u132 = {t = os.clock(), respawn = tonumber(a1.respawn)}
            end
        end)
    end
end)

local u136 = nil
local u137 = nil
local u138 = 1
local u139 = nil
local u140 = 0
local u141 = 0
local u147 = TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
local u152 = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

local function cancelFadeTask() -- Line: 167; upvalues: u139 (ref)
    if u139 then
        task.cancel(u139)

        u139 = nil
    end
end

local function fadeOutFrame(a1) -- Line: 174; upvalues: TweenService (val), u147 (val)
    if a1 and a1.Parent then
        for i, v in ipairs(a1:GetChildren()) do
            if v:IsA("TextLabel") or v:IsA("TextButton") then
                TweenService:Create(
                    v,
                    u147,
                    {TextTransparency = 1, TextStrokeTransparency = 1}
                ):Play()
            end
        end

        local v1 = TweenService:Create(
            a1,
            u147,
            {BackgroundTransparency = 1}
        )
        v1.Completed:Connect(function() -- Line: 182; upvalues: a1 (val)
            if a1 and a1.Parent then
                a1:Destroy()
            end
        end)

        v1:Play()
    end
end

local function clearActive()
    -- Line: 188
    -- upvalues: u139 (ref), u136 (ref), fadeOutFrame (val), u137 (ref), u138 (ref), u140 (ref), u141 (ref)
    if u139 then
        task.cancel(u139)

        u139 = nil
    end

    if u136 and u136.Parent then
        fadeOutFrame(u136)
    end

    u136 = nil
    u137 = nil
    u138 = 1
    u140 = 0
    u141 = 0
end

local function setFrameTransparent(a1) -- Line: 200
    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("TextLabel") or v:IsA("TextButton") then
            v.TextTransparency = 1
            v.TextStrokeTransparency = 1
        end
    end

    a1.BackgroundTransparency = 1
end

local function fadeInFrame(a1) -- Line: 210; upvalues: TweenService (val), u152 (val)
    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("TextLabel") or v:IsA("TextButton") then
            TweenService:Create(
                v,
                u152,
                {TextTransparency = 0, TextStrokeTransparency = 0.5}
            ):Play()
        end
    end

    TweenService:Create(
        a1,
        u152,
        {BackgroundTransparency = 0.5}
    ):Play()
end

local function scheduleFrameExpiry(a1)
    -- Line: 219
    -- upvalues: u139 (ref), u136 (ref), fadeOutFrame (val), u137 (ref), u138 (ref), u140 (ref), u141 (ref)
    if u139 then
        task.cancel(u139)

        u139 = nil
    end

    u139 = task.delay(
        3,
        function()
            -- Line: 221
            -- upvalues: u136 (upval), a1 (val), fadeOutFrame (upval), u137 (upval), u138 (upval), u140 (upval)
            -- upvalues: u141 (upval), u139 (upval)
            if u136 == a1 then
                fadeOutFrame(a1)

                u136 = nil
                u137 = nil
                u138 = 1
                u140 = 0
                u141 = 0
                u139 = nil
            end
        end
    )
end

local function updateMultiplierText(a1, a2) -- Line: 234; upvalues: u138 (ref)
    a1.Main.Text = u138 > 1 and a2 .. " x" .. u138 or a2
end

local function updateRewardsText(a1, a2) -- Line: 238; upvalues: u140 (ref), u141 (ref)
    local v1

    if workspace:GetAttribute("custom") then
        a1.Rewards.Text = ""
        return
    end

    if not a2 then
        v1 = u140
        a1.Rewards.Text = "<font color=\"rgb(17, 140, 79)\">+"
            .. (comma_value((tostring(v1)))) .. "💴</font>"

        return
    end

    local Rewards = a1.Rewards
    v1 = u140
    local v2 = comma_value((tostring(v1)))
    local v3 = u141
    Rewards.Text = "<font color=\"rgb(17, 140, 79)\">+"
        .. v2
            .. "💴</font><font color=\"rgb(0, 128, 240)\"> +"
                .. (comma_value((tostring(v3)))) .. "XP</font>"
end

local function showAwardFrame(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 248
    -- upvalues: LocalPlayer (val), u137 (ref), u136 (ref), u138 (ref), u140 (ref), u141 (ref), updateRewardsText (val)
    -- upvalues: u139 (ref), fadeOutFrame (val), setFrameTransparent (val), fadeInFrame (val)
    local v1

    if not LocalPlayer.PlayerGui:FindFirstChild("ScreenGui") then
        a1:Destroy()
        return
    end

    if u137 == a2 and u136 and u136.Parent then
        u138 = u138 + (a7 or 1)
        u140 = u140 + (a8 or a4 or 0)
        u141 = u141 + (a9 or a5 or 0)
        u136.Main.Text = u138 > 1 and a3 .. " x" .. u138 or a3
        v1 = true

        if a5 == nil then
            v1 = a9 ~= nil
        end

        updateRewardsText(u136, v1)

        if a6 and u136:FindFirstChild("Extra") then
            u136.Extra.Text = a6
        end

        if u139 then
            task.cancel(u139)

            u139 = nil
        end

        local u88 = u136

        if u139 then
            task.cancel(u139)

            u139 = nil
        end

        u139 = task.delay(
            3,
            function()
                -- Line: 221
                -- upvalues: u136 (upval), u88 (val), fadeOutFrame (upval), u137 (upval), u138 (upval), u140 (upval)
                -- upvalues: u141 (upval), u139 (upval)
                if u136 == u88 then
                    fadeOutFrame(u88)

                    u136 = nil
                    u137 = nil
                    u138 = 1
                    u140 = 0
                    u141 = 0
                    u139 = nil
                end
            end
        )
        a1:Destroy()

        return
    end

    if u139 then
        task.cancel(u139)

        u139 = nil
    end

    if u136 and u136.Parent then
        fadeOutFrame(u136)
    end

    u136 = nil
    u137 = nil
    u138 = 1
    u140 = 0
    u141 = 0
    u140 = a8 or a4 or 0
    u141 = a9 or a5 or 0

    if a6 and a1:FindFirstChild("Extra") then
        a1.Extra.Text = a6
    end

    v1 = true

    if a5 == nil then
        v1 = a9 ~= nil
    end

    updateRewardsText(a1, v1)

    a1.Position = UDim2.new(0.5, 0, 0.26, 0)
    a1.AnchorPoint = Vector2.new(0.5, 0.5)

    setFrameTransparent(a1)

    a1.Parent = LocalPlayer.PlayerGui.ScreenGui
    LocalPlayer.PlayerGui.ScreenGui.DisplayOrder = 2

    if a1:FindFirstChild("Sound") then
        a1.Sound.Playing = true
    end

    u138 = a7 or 1
    a1.Main.Text = a3
    a1.Main.Text = u138 > 1 and a3 .. " x" .. u138 or a3

    fadeInFrame(a1)

    u136 = a1
    u137 = a2

    if u139 then
        task.cancel(u139)

        u139 = nil
    end

    u139 = task.delay(
        3,
        function()
            -- Line: 221
            -- upvalues: u136 (upval), a1 (val), fadeOutFrame (upval), u137 (upval), u138 (upval), u140 (upval)
            -- upvalues: u141 (upval), u139 (upval)
            if u136 == a1 then
                fadeOutFrame(a1)

                u136 = nil
                u137 = nil
                u138 = 1
                u140 = 0
                u141 = 0
                u139 = nil
            end
        end
    )
end

local u162 = {}
local u163 = false
local u164 = 0

local function processAwardQueue()
    -- Line: 308
    -- upvalues: u163 (ref), u162 (val), u164 (ref), u137 (ref), u136 (ref), u138 (ref), u140 (ref), u141 (ref)
    -- upvalues: updateRewardsText (val), u139 (ref), fadeOutFrame (val), showAwardFrame (val)
    local mainText, v1, v2, v3

    if u163 then
        return
    end

    u163 = true

    while true do
        if not (#u162 > 0) then
            break
        end

        v1 = os.clock() - u164

        if v1 < 1.5 and u164 > 0 then
            task.wait(1.5 - v1)
        end

        v1 = table.remove(u162, 1)

        if v1 and v1.frame then
            if u137 ~= v1.frameName or not u136 or not u136.Parent then
                showAwardFrame(v1.frame, v1.frameName, v1.mainText, v1.money, v1.xp, v1.customText, v1.multiplier, v1.totalMoney, v1.totalXP)
            else
                u138 = u138 + v1.multiplier
                u140 = u140 + v1.totalMoney
                u141 = u141 + v1.totalXP
                v2 = u136
                mainText = v1.mainText
                v2.Main.Text = u138 > 1 and mainText .. " x" .. u138 or mainText
                v3 = v1.xp ~= nil

                updateRewardsText(u136, v3)

                if v1.customText and u136:FindFirstChild("Extra") then
                    u136.Extra.Text = v1.customText
                end

                if u139 then
                    task.cancel(u139)

                    u139 = nil
                end

                local u74 = u136

                if u139 then
                    task.cancel(u139)

                    u139 = nil
                end

                u139 = task.delay(
                    3,
                    function()
                        -- Line: 221
                        -- upvalues: u136 (upval), u74 (val), fadeOutFrame (upval), u137 (upval), u138 (upval)
                        -- upvalues: u140 (upval), u141 (upval), u139 (upval)
                        if u136 == u74 then
                            fadeOutFrame(u74)

                            u136 = nil
                            u137 = nil
                            u138 = 1
                            u140 = 0
                            u141 = 0
                            u139 = nil
                        end
                    end
                )
                v1.frame:Destroy()
            end

            u164 = os.clock()
        end
    end

    u163 = false
end

local function enqueueAward(a1, a2, a3, a4, a5, a6)
    -- Line: 340
    -- upvalues: u137 (ref), u136 (ref), u163 (ref), u138 (ref), u140 (ref), u141 (ref), updateRewardsText (val)
    -- upvalues: u139 (ref), fadeOutFrame (val), u162 (val), processAwardQueue (val)
    if u137 == a2 and u136 and u136.Parent and not u163 then
        u138 = u138 + 1
        u140 = u140 + (a4 or 0)
        u141 = u141 + (a5 or 0)
        u136.Main.Text = u138 > 1 and a3 .. " x" .. u138 or a3
        local v1 = a5 ~= nil

        updateRewardsText(u136, v1)

        if a6 and u136:FindFirstChild("Extra") then
            u136.Extra.Text = a6
        end

        if u139 then
            task.cancel(u139)

            u139 = nil
        end

        local u57 = u136

        if u139 then
            task.cancel(u139)

            u139 = nil
        end

        u139 = task.delay(
            3,
            function()
                -- Line: 221
                -- upvalues: u136 (upval), u57 (val), fadeOutFrame (upval), u137 (upval), u138 (upval), u140 (upval)
                -- upvalues: u141 (upval), u139 (upval)
                if u136 == u57 then
                    fadeOutFrame(u57)

                    u136 = nil
                    u137 = nil
                    u138 = 1
                    u140 = 0
                    u141 = 0
                    u139 = nil
                end
            end
        )
        a1:Destroy()

        return
    end

    local v2 = u162[#u162]

    if v2 and v2.frameName == a2 then
        v2.multiplier = v2.multiplier + 1
        v2.totalMoney = v2.totalMoney + (a4 or 0)
        v2.totalXP = v2.totalXP + (a5 or 0)

        if a6 then
            v2.customText = a6
        end

        a1:Destroy()

        return
    end

    table.insert(
        u162,
        {
            multiplier = 1,
            frame = a1,
            frameName = a2,
            mainText = a3,
            money = a4,
            xp = a5,
            customText = a6,
            totalMoney = a4 or 0,
            totalXP = a5 or 0,
        }
    )

    task.spawn(processAwardQueue)
end

;(game.ReplicatedStorage:WaitForChild("Award")).OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 381
    -- upvalues: enqueueAward (val), u132 (ref), LocalPlayer (val), TweenService (val), u73 (ref), u74 (ref), u75 (ref)
    -- upvalues: u76 (ref)
    if a5 then
        shared.totalMoney2 = a5
    end

    if a7 then
        shared.totalPounds2 = a7
    end

    if a2 then
        a2 = math.floor(a2)
    end

    if a3 then
        a3 = math.floor(a3)
    end

    if a1 == "kill" then
        task.defer(function() -- Line: 394; upvalues: enqueueAward (upval), a2 (ref), a3 (ref), a8 (val)
            local v1 = game.ReplicatedStorage.DestroyFrame:Clone()
            local CustomKO = shared.CustomKO
                and 0 < (shared.CustomKO:len()) and shared.CustomKO
                or "Target Destroyed!"

            enqueueAward(v1, "DestroyFrame", CustomKO, a2, a3, a8)
        end)
    elseif a1 == "drone" then
        task.defer(function() -- Line: 400; upvalues: enqueueAward (upval), a2 (ref), a3 (ref), a8 (val)
            local v1 = game.ReplicatedStorage.DroneFrame:Clone()
            enqueueAward(v1, "DroneFrame", "Drone Destroyed!", a2, a3, a8)
        end)
    elseif a1 == "repair" then
        task.defer(function() -- Line: 405; upvalues: enqueueAward (upval), a2 (ref)
            local v1 = game.ReplicatedStorage.RepairFrame:Clone()
            enqueueAward(v1, "RepairFrame", "Teammate Repaired!", a2, nil)
        end)
    elseif a1 == "assist" then
        task.defer(function() -- Line: 410; upvalues: enqueueAward (upval), a2 (ref), a3 (ref)
            local v1 = game.ReplicatedStorage.AssistFrame:Clone()
            local CustomAssists = shared.CustomAssists
                and 0 < (shared.CustomAssists:len()) and shared.CustomAssists
                or "Assist!"

            enqueueAward(v1, "AssistFrame", CustomAssists, a2, a3)
        end)
    elseif a1 == "assist2" then
        task.defer(function() -- Line: 417; upvalues: enqueueAward (upval), a2 (ref), a3 (ref)
            local v1 = game.ReplicatedStorage.AssistFrame2:Clone()
            enqueueAward(v1, "AssistFrame2", "Teammate Kill Confirmed!", a2, a3)
        end)
    elseif a1 == "assist3" then
        task.defer(function() -- Line: 422; upvalues: enqueueAward (upval), a2 (ref), a3 (ref)
            local v1 = game.ReplicatedStorage.AssistFrame3:Clone()
            enqueueAward(v1, "AssistFrame3", "Enemy Kill Denied!", a2, a3)
        end)
    elseif a1 == "intercept" then
        task.defer(function() -- Line: 427; upvalues: enqueueAward (upval), a2 (ref), a3 (ref)
            local InterceptFrame = game.ReplicatedStorage:FindFirstChild("InterceptFrame")
                or game.ReplicatedStorage:FindFirstChild("AssistFrame3")
                    or game.ReplicatedStorage:FindFirstChild("AssistFrame")

            if not InterceptFrame then
                return
            end

            enqueueAward(InterceptFrame:Clone(), InterceptFrame.Name, "Missile Intercepted!", a2, a3)
        end)
    elseif a1 == "challenge_assist" then
        task.defer(function() -- Line: 436; upvalues: enqueueAward (upval), a2 (ref), a3 (ref)
            local v1 = game.ReplicatedStorage.AssistFrame4:Clone()
            enqueueAward(v1, "AssistFrame4", "Challenge Assistance", a2, a3)
        end)
    elseif a1 == "challenge_complete" then
        task.defer(function() -- Line: 441; upvalues: enqueueAward (upval), a2 (ref), a3 (ref)
            local v1 = game.ReplicatedStorage.AssistFrame5:Clone()
            enqueueAward(v1, "AssistFrame5", "Challenge Completed!", a2, a3)
        end)
    elseif a1 == "early_complete" then
        task.defer(function() -- Line: 446; upvalues: enqueueAward (upval), a2 (ref), a3 (ref)
            local v1 = game.ReplicatedStorage.AssistFrame5:Clone()
            enqueueAward(v1, "ChallengeEarly", "Wave Completed Early!", a2, a3)
        end)
    elseif a1 == "cap" then
        task.defer(function() -- Line: 451; upvalues: enqueueAward (upval), a2 (ref), a3 (ref)
            local v1 = game.ReplicatedStorage.CapFrame:Clone()
            local CustomCaps = shared.CustomCaps
                and 0 < (shared.CustomCaps:len()) and shared.CustomCaps
                or "Point Captured!"

            enqueueAward(v1, "CapFrame", CustomCaps, a2, a3)
        end)
    elseif a1 == "hold" then
        task.defer(function() -- Line: 457; upvalues: enqueueAward (upval), a2 (ref), a3 (ref)
            local v1 = game.ReplicatedStorage.HoldFrame:Clone()
            enqueueAward(v1, "HoldFrame", "Holding Point!", a2, a3)
        end)
    elseif a1 == "flagcap" then
        task.defer(function() -- Line: 462; upvalues: enqueueAward (upval), a2 (ref), a3 (ref)
            local v1 = game.ReplicatedStorage.FlagCapFrame:Clone()
            enqueueAward(v1, "FlagCapFrame", "Flag Captured!", a2, a3)
        end)
    elseif a1 == "huntedsurvive" then
        task.defer(function() -- Line: 467; upvalues: enqueueAward (upval), a2 (ref), a3 (ref)
            local v1 = game.ReplicatedStorage.HuntedSurviveFrame:Clone()
            enqueueAward(v1, "HuntedSurviveFrame", "Survived Hunt!", a2, a3)
        end)
    elseif a1 == "WO" then
        local u82 = game.ReplicatedStorage.WOFrame:Clone()
        task.spawn(function() -- Line: 473; upvalues: u82 (val)
            u82.Main.Text = shared.CustomWO or "Wiped Out!"
        end)

        local v1 = {u82.Sound, u82.Sound2, u82.Sound5}
        v1[math.random(1, #v1)]:Play()

        local u102 = os.clock()

        local function respawnLeft() -- Line: 481; upvalues: u132 (upval), u102 (val)
            local respawn = 5

            if u132 and (math.abs(u132.t - u102)) < 5 then
                respawn = u132.respawn
                local killcamSkippedAt = shared.killcamSkippedAt

                if killcamSkippedAt and u102 < killcamSkippedAt then
                    respawn = math.min(respawn, (math.max(5, killcamSkippedAt - u102)))
                end
            end

            return respawn - (os.clock() - u102)
        end

        if u82:FindFirstChild("Timer") then
            local Timer = u82.Timer
            local respawn = 5

            if u132 and (math.abs(u132.t - u102)) < 5 then
                respawn = u132.respawn
                local killcamSkippedAt = shared.killcamSkippedAt

                if killcamSkippedAt and u102 < killcamSkippedAt then
                    respawn = math.min(respawn, (math.max(5, killcamSkippedAt - u102)))
                end
            end

            Timer.Text = "Respawning in " .. math.ceil(respawn - ((os.clock()) - u102)) - 1
        end

        u82.Parent = LocalPlayer.PlayerGui.ScreenGui
        task.defer(function()
            -- Line: 497
            -- upvalues: LocalPlayer (upval), u132 (upval), u102 (val), u82 (val), TweenService (upval)
            local Timer, killcamSkippedAt, killcamSkippedAt_2, respawn, respawn_2
            local v1 = workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)

            while true do
                respawn = 5

                if u132 and (math.abs(u132.t - u102)) < 5 then
                    respawn = u132.respawn
                    killcamSkippedAt = shared.killcamSkippedAt

                    if killcamSkippedAt and u102 < killcamSkippedAt then
                        respawn = math.min(respawn, (math.max(5, killcamSkippedAt - u102)))
                    end
                end

                if not (1 < respawn - (os.clock() - u102)) then
                    break
                end

                if v1 and not v1.Parent then
                    break
                end

                if u82:FindFirstChild("Timer") then
                    Timer = u82.Timer
                    respawn_2 = 5

                    if u132 and (math.abs(u132.t - u102)) < 5 then
                        respawn_2 = u132.respawn
                        killcamSkippedAt_2 = shared.killcamSkippedAt

                        if killcamSkippedAt_2 and u102 < killcamSkippedAt_2 then
                            respawn_2 = math.min(respawn_2, (math.max(5, killcamSkippedAt_2 - u102)))
                        end
                    end

                    Timer.Text = "Respawning in "
                        .. math.ceil(respawn_2 - ((os.clock()) - u102)) - 1
                end

                task.wait(0.25)
            end

            if u82:FindFirstChild("Timer") then
                u82.Timer.Text = "Respawning..."
                TweenService:Create(
                    u82.Main,
                    TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {TextTransparency = 1}
                ):Play()

                TweenService:Create(
                    u82.Main,
                    TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {TextStrokeTransparency = 1}
                ):Play()

                TweenService:Create(
                    u82.Timer,
                    TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {TextTransparency = 1}
                ):Play()

                TweenService:Create(
                    u82.Timer,
                    TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {TextStrokeTransparency = 1}
                ):Play()

                TweenService:Create(
                    u82,
                    TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {BackgroundTransparency = 1}
                ):Play()
            end

            task.wait(1)
            u82:Destroy()

            return nil
        end)
    elseif a1 == "RoundEnd"
        and workspace.Drones:FindFirstChild((("Drone%*"):format(LocalPlayer.Name)))
        and _G.drone then
        _G.droneremove()
    end

    u73 = a6
    u74 = 1000
    u75 = 1

    while true do
        if not (u74 <= u73) then
            break
        end

        u73 = u73 - u74
        u74 = u74 + 500
        u75 = u75 + 1
    end

    if u76 < u75 then
        print("level up from " .. u76 .. " to " .. u75)

        LocalPlayer.PlayerGui.SpawnGui.TopBar.Level.Frame.Frame.Size = UDim2.new(u73 / u74, 0, 1, 0)
    end

    u76 = u75

    if a1 ~= "WO" then
        LocalPlayer.PlayerGui.SpawnGui.TopBar.MainCurrency.Text = (comma_value((math.floor(a5)))) .. "💴"
        LocalPlayer.PlayerGui.SpawnGui.TopBar.Level.Frame.Frame.Size = UDim2.new(u73 / u74, 0, 1, 0)
    end
end)

game.ReplicatedStorage.Loaded.OnClientEvent:Connect(function(a1)
    -- Line: 542
    -- upvalues: u73 (ref), u74 (ref), u75 (ref), u76 (ref), yoh (val)
    u73 = a1.xp
    u74 = 1000
    u75 = 1

    while true do
        if not (u74 <= u73) then
            break
        end

        u73 = u73 - u74
        u74 = u74 + 500
        u75 = u75 + 1
    end

    u76 = u75
    pcall(function() -- Line: 554; upvalues: yoh (upval), u73 (upval), u74 (upval), u75 (upval)
        yoh(u73, u74, u75)
    end)
end)

v1.OnClientEvent:Connect(function(a1) -- Line: 559; upvalues: LocalPlayer (val), TweenService (val), u71 (val)
    if LocalPlayer.PlayerGui:FindFirstChild("Warnings") then
        local Ammo = LocalPlayer.PlayerGui.Warnings:FindFirstChild("Ammo")

        if Ammo then
            Ammo.Text = ("+%* Ready rack"):format(a1)
            pcall(function() -- Line: 566; upvalues: LocalPlayer (upval)
                LocalPlayer.PlayerGui.Warnings.dink:Play()
            end)

            TweenService:Create(
                Ammo,
                u71,
                {TextTransparency = 0, TextStrokeTransparency = 0.8}
            ):Play()

            task.wait(4)

            TweenService:Create(
                Ammo,
                u71,
                {TextTransparency = 1, TextStrokeTransparency = 1}
            ):Play()
        end
    end
end)

game.ReplicatedStorage.tuff.OnClientEvent:Connect(function() -- Line: 577
    while true do end
end)