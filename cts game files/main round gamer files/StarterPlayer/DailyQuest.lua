-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.DailyQuest
-- Decompile time: 26.65 ms

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Debris = game:GetService("Debris")
local CollectionService = game:GetService("CollectionService")
local u30 = Players.LocalPlayer:WaitForChild("PlayerGui")
local GameGui = u30:WaitForChild("GameGui")
local dailyquest = GameGui:WaitForChild("dailyquest")
local topbar = dailyquest:WaitForChild("topbar")
local resetlbl = topbar:WaitForChild("resetlbl")
local right = topbar:WaitForChild("right")
local v1 = right:WaitForChild("close")
local reroll = right:WaitForChild("reroll")
local u64 = dailyquest:WaitForChild("contents")
local list = u64:WaitForChild("list")
local template = list:WaitForChild("template")
local ToastNotifications = require(ReplicatedStorage:WaitForChild("ToastNotifications"))
local Prompt = require(ReplicatedStorage:WaitForChild("Prompt"))
local MissionText = require(ReplicatedStorage:WaitForChild("MissionText"))
local DQRemote = ReplicatedStorage:WaitForChild("DQRemote")
local DQReroll = ReplicatedStorage:WaitForChild("DQReroll")
local Loaded = ReplicatedStorage:WaitForChild("Loaded")
local KillFeed = ReplicatedStorage:WaitForChild("KillFeed")
local Size = template.progressbar.bar.Size
local u114 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local u119 = TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)
local u124 = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local u129 = Color3.fromRGB(255, 255, 255)
local u134 = Color3.fromRGB(150, 150, 150)
local AnchorPoint = dailyquest.AnchorPoint
local Position = dailyquest.Position
local Size_2 = dailyquest.Size
local u138 = {}
local u139 = false
local BindableFunction = Instance.new("BindableFunction")
local UISizeConstraint = Instance.new("UISizeConstraint")

function refit()
    -- Line: 57
    -- upvalues: dailyquest (val), UISizeConstraint (val), u64 (val), template (val), GameGui (val)
    if dailyquest:GetAttribute("dock") then
        UISizeConstraint.MinSize = Vector2.zero
        return
    end

    local UIPadding = u64:FindFirstChildOfClass("UIPadding")
    local Y = template.Size.Y
    local v1 = math.ceil(((26 - Y.Offset) / Y.Scale + (UIPadding and UIPadding.PaddingTop.Offset + UIPadding.PaddingBottom.Offset or 0) - u64.Size.Y.Offset) / u64.Size.Y.Scale)
    UISizeConstraint.MinSize = Vector2.new(math.floor((math.min(v1 * 2.1, GameGui.AbsoluteSize.X * 0.55))), v1)
end

function dock() -- Line: 73; upvalues: dailyquest (val), AnchorPoint (val), Position (val), Size_2 (val)
    local Attribute = dailyquest:GetAttribute("dock")

    if typeof(Attribute) ~= "Rect" then
        dailyquest.AnchorPoint = AnchorPoint
        dailyquest.Position = Position
        dailyquest.Size = Size_2
    else
        dailyquest.AnchorPoint = Vector2.zero
        dailyquest.Position = UDim2.fromOffset(Attribute.Min.X, Attribute.Min.Y)
        dailyquest.Size = UDim2.fromOffset(Attribute.Width, Attribute.Height)
    end

    refit()
end

function untilreset() -- Line: 89
    local v1 = os.date("!*t", os.time() + 86400)
    return (os.time({
        hour = 0,
        min = 0,
        sec = 0,
        year = v1.year,
        month = v1.month,
        day = v1.day,
    }))
        - os.time()
end

function hms(a1) -- Line: 95
    local v1 = math.max(math.floor(a1), 0)
    return (("%*h %*m"):format(math.floor(v1 / 3600), (math.floor(v1 / 60)) % 60))
end

function rowof(a1) -- Line: 101; upvalues: u138 (val), template (val), list (val)
    local v1 = u138[a1]

    if not v1 then
        v1 = template:Clone()
        v1.Name = ("quest%*"):format(a1)
        v1.LayoutOrder = a1
        v1.Visible = true
        v1.Parent = list
        u138[a1] = v1
    end

    return v1
end

function fill(a1, a2)
    -- Line: 117
    -- upvalues: MissionText (val), u134 (val), u129 (val), TweenService (val), u114 (val), Size (val)
    local v1 = rowof(a1)
    local v2 = tonumber(a2[2]) or 0
    local v3 = math.clamp(tonumber(a2[6]) or 0, 0, v2)
    local v4 = v2 <= v3
    v1.mission.Text = MissionText.escape(MissionText.describe(a2))
    local v5 = v4 and u134 or u129
    v1.mission.TextColor3 = v5
    v1.progress.Text = if not v4 then
        ("<font color=\"rgb(240, 70, 70)\">%*</font>/%*"):format(MissionText.comma((math.round(v3))), (MissionText.comma(v2)))
    else
        "✅"
    v5 = v4 and u134 or u129
    v1.progress.TextColor3 = v5
    local bar = v1.progressbar.bar

    TweenService:Create(
        bar,
        u114,
        {
            Size = UDim2.new(v2 > 0 and v3 / v2 or 0, Size.X.Offset, Size.Y.Scale, Size.Y.Offset),
        }
    ):Play()
end

function apply(a1) -- Line: 133; upvalues: u138 (val), reroll (val)
    local v1
    local v2 = 0

    for k, v in pairs(a1) do
        if typeof(v) == "table" then
            fill(k, v)

            v1 = tonumber(v[6]) or 0

            if (tonumber(v[2]) or 0) <= v1 then
                v2 = v2 + 1
            end
        end
    end

    for k2, i in pairs(u138) do
        v1 = typeof(a1[k2]) == "table"
        i.Visible = v1
    end

    reroll.Visible = v2 == 0
end

function seed(a1) -- Line: 153
    if typeof(a1) ~= "table" then
        return
    end

    local v1 = false

    if typeof(a1.DailyQuest) == "table" then
        v1 = a1.DailyQuest[2]
    end

    if typeof(v1) == "table" then
        apply(v1)
    end
end

function feedpush(a1)
    -- Line: 163
    -- upvalues: GameGui (val), KillFeed (val), TweenService (val), u119 (val), Debris (val), u124 (val)
    if shared.killfeedPush then
        shared.killfeedPush(a1)
        return
    end

    local moohonk = GameGui:FindFirstChild("moohonk")

    if not moohonk then
        return
    end

    shared.guiFeedIndex = (shared.guiFeedIndex or 1) + 1
    local u20 = KillFeed:Clone()
    u20.ZIndex = shared.guiFeedIndex
    u20.TextSize = GameGui.AbsoluteSize.Y / 70
    u20.Text = a1

    task.spawn(function()
        -- Line: 181
        -- upvalues: moohonk (val), TweenService (upval), u119 (upval), Debris (upval), u124 (upval)
        local v1, v2, v3
        local Children = moohonk:GetChildren()
        local v4 = #Children

        for k, v in pairs(Children) do
            if not (4 <= v4 - k) then
                v3 = TweenService
                v1 = u124
                v2 = {Position = UDim2.new(1, 0, 0.5 - (v4 + 1 - k) * 1.2, 0)}

                v3:Create(v, v1, v2):Play()
            else
                TweenService:Create(
                    v,
                    u119,
                    {BackgroundTransparency = 1}
                ):Play()

                TweenService:Create(
                    v,
                    u119,
                    {TextTransparency = 1}
                ):Play()

                Debris:AddItem(v, 0.1)
            end
        end
    end)

    TweenService:Create(
        u20,
        u119,
        {BackgroundTransparency = 0.5}
    ):Play()

    TweenService:Create(
        u20,
        u119,
        {TextTransparency = 0}
    ):Play()

    u20.Parent = moohonk
    task.delay(
        9.9,
        function() -- Line: 202; upvalues: TweenService (upval), u20 (val), u119 (upval)
            TweenService:Create(
                u20,
                u119,
                {BackgroundTransparency = 1}
            ):Play()

            TweenService:Create(
                u20,
                u119,
                {TextTransparency = 1}
            ):Play()
        end
    )

    Debris:AddItem(u20, 10)
end

function notify(a1) -- Line: 210; upvalues: ToastNotifications (val), u30 (val), CollectionService (val)
    local v1 = math.floor((tick()) * 1000)
    ToastNotifications.CreateToast(v1, "Mission Completed!", a1, "rbxassetid://10557487434", Color3.fromRGB(255, 255, 255), 7)

    local Toasts = u30:FindFirstChild("Toasts")
    local Frame = Toasts
        and Toasts:FindFirstChild("Frame") and Toasts.Frame:FindFirstChild((tostring(v1)))
    local v2 = Frame
        and Frame:FindFirstChild("TextBuffer") and Frame.TextBuffer:FindFirstChild("Lower")

    if v2 then
        CollectionService:AddTag(v2, "AutoMarquee")
    end

    feedpush(a1)
end

function BindableFunction.OnInvoke(a1) -- Line: 226; upvalues: u139 (ref), DQReroll (val)
    u139 = false

    if a1 == "Yes" then
        DQReroll:FireServer("Buy")
    end
end

reroll.Visible = false
UISizeConstraint.Name = "fit"
UISizeConstraint.Parent = dailyquest

dock()
;(GameGui:GetPropertyChangedSignal("AbsoluteSize")):Connect(refit)
;(dailyquest:GetAttributeChangedSignal("dock")):Connect(dock)

v1.MouseButton1Click:Connect(function() -- Line: 244; upvalues: dailyquest (val)
    dailyquest.Visible = false
end)

reroll.MouseButton1Click:Connect(function() -- Line: 248; upvalues: u139 (ref), DQReroll (val)
    if u139 then
        return
    end

    DQReroll:FireServer("Query")
end)

DQReroll.OnClientEvent:Connect(function(a1)
    -- Line: 254
    -- upvalues: u139 (ref), Prompt (val), MissionText (val), BindableFunction (val)
    if a1 == "Successful" then
        u139 = false
        return
    end

    if a1 == "Unsuccessful" then
        u139 = false
        Prompt.Send({Title = "Reroll Failed", Text = "Not enough 💴!", Duration = 5})

        return
    end

    if a1 == "Unsuccessful2" then
        u139 = false
        Prompt.Send({Title = "Reroll Failed", Text = "You have already finished a mission today!", Duration = 5})

        return
    end

    if not u139 then
        u139 = true
        Prompt.Send({
            Title = "Reroll Daily Missions",
            Duration = 15,
            Button1 = "Yes",
            Button2 = "No",
            Text = ("Reroll for %*💴?"):format((MissionText.comma(a1))),
            Callback = BindableFunction,
        })

        task.delay(
            15,
            function() -- Line: 285; upvalues: u139 (upval)
                u139 = false
            end
        )
    end
end)

DQRemote.OnClientEvent:Connect(function(a1) -- Line: 291
    if typeof(a1) == "table" then
        apply(a1)
        return
    end

    notify((tostring(a1)))
end)

Loaded.OnClientEvent:Connect(seed)
seed(shared.plrdata)

task.spawn(function() -- Line: 303; upvalues: resetlbl (val)
    while true do
        resetlbl.Text = ("RESETS IN %*"):format((hms((untilreset()))))
        task.wait(1)
    end
end)