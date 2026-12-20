-- Script path: game:GetService("StarterGui").SpawnGui.MapVote.VoteHandler
-- Decompile time: 13.93 ms

local v1, v2
local MouseModule = require(game.ReplicatedStorage:WaitForChild("MouseModule"))
local Parent = script.Parent
local MapTblRemote = game.ReplicatedStorage:WaitForChild("MapTblRemote")
local LocalPlayer = game:GetService("Players").LocalPlayer
local u203 = {
    ["Advance to Yew Kay"] = "rbxassetid://12175632522",
    Afghantis = "rbxassetid://13179474556",
    ["Arctic Sea"] = "rbxassetid://12175630587",
    ["Fields of Ae"] = "rbxassetid://13065797927",
    Karelia = "rbxassetid://12313806429",
    ["Red Desert"] = "rbxassetid://12175627526",
    ["Red Desert Central"] = "rbxassetid://12175627526",
    ["The Square"] = "rbxassetid://12175625422",
    ["The Square (Full)"] = "rbxassetid://12175625422",
    ["Broken Arrow"] = "rbxassetid://12314665640",
    ["3Fort"] = "rbxassetid://12314666991",
    ["[BASEPLATE]"] = "rbxassetid://12314691309",
    ["Production Line"] = "rbxassetid://12824968885",
    ["The Moon"] = "rbxassetid://13976089288",
    ["Nuclear Winter"] = "rbxassetid://13976088923",
    ["Middle East"] = "rbxassetid://15159395384",
    Sinai = "rbxassetid://15234638432",
    ["Arctic Base"] = "rbxassetid://16287247078",
    ["Point Alpha"] = "rbxassetid://87303280338003",
    Garage = "rbxassetid://90646110726440",
    ["Point Beta"] = "rbxassetid://87303280338003",
    ["Advance to Middle East"] = "rbxassetid://91882346629509",
    ["Business District"] = "rbxassetid://88549601100566",
    Jungle = "rbxassetid://87057858692748",
}
local u205 = {TDM = 0, ["1Cap"] = 1, ["2Caps"] = 2, ["3Caps"] = 3}
local u206 = nil
local u207 = nil
local u208 = {}
local u195 = {}
local _next = next
local Children, Children_2 = Parent:GetChildren()

for k, v in _next, Children, Children_2 do
    if v:IsA("TextButton") then
        table.insert(u208, v)
    end

    if v:IsA("ImageButton") then
        table.insert(u195, v)
    end
end

for k2, i in next, u208 do
    local Size_2 = i.Size
    v1, v2 = MouseModule.MouseEnterLeaveEvent(i)

    v1:Connect(function() -- Line: 53; upvalues: i (val), Size_2 (val)
        (game:GetService("TweenService")):Create(
            i,
            TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
            {
                Size = UDim2.new(Size_2.X.Scale * 1.2, 0, Size_2.Y.Scale * 1.2, 0),
            }
        ):Play()
    end)

    v2:Connect(function() -- Line: 54; upvalues: i (val), Size_2 (val)
        (game:GetService("TweenService")):Create(
            i,
            TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
            {Size = Size_2}
        ):Play()
    end)

    i.MouseButton1Click:Connect(function()
        -- Line: 55
        -- upvalues: i (val), u207 (ref), u208 (val), MapTblRemote (val), u205 (val)
        local TweenService_2, v1, v2
        local TweenService = game:GetService("TweenService")
        local v3 = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0)
        local v4 = {}
        local v5 = not (u207 ~= i) and Color3.fromRGB(0, 0, 0)
            or Color3.fromRGB(189, 203, 255)
        v4.BackgroundColor3 = v5

        TweenService:Create(i, v3, v4):Play()

        for k, v in next, u208 do
            if v ~= i then
                TweenService_2 = game:GetService("TweenService")
                v1 = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0)
                v2 = {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}

                TweenService_2:Create(v, v1, v2):Play()
            end
        end

        MapTblRemote:FireServer("gm", u205[i.Name])

        u207 = not (u207 == i) and i or nil
    end)
end

for k3, j in next, u195 do
    local Size = j.Size
    v1, v2 = MouseModule.MouseEnterLeaveEvent(j)

    v1:Connect(function() -- Line: 66; upvalues: j (val), Size (val)
        (game:GetService("TweenService")):Create(
            j,
            TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
            {
                Size = UDim2.new(Size.X.Scale * 1.05, 0, Size.Y.Scale * 1.05, 0),
            }
        ):Play()
    end)

    v2:Connect(function() -- Line: 67; upvalues: j (val), Size (val)
        (game:GetService("TweenService")):Create(
            j,
            TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
            {Size = Size}
        ):Play()
    end)

    j.MouseButton1Click:Connect(function() -- Line: 68; upvalues: j (val), u206 (ref), u195 (val), MapTblRemote (val)
        local TweenService = game:GetService("TweenService")
        local UIStroke = j.UIStroke

        TweenService:Create(
            UIStroke,
            TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
            {Thickness = if u206 ~= j then 3 else 0}
        ):Play()

        for k, v in next, u195 do
            if v ~= j then
                (game:GetService("TweenService")):Create(
                    v.UIStroke,
                    TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
                    {Thickness = 0}
                ):Play()
            end
        end

        MapTblRemote:FireServer("map", (tonumber((j.Name:sub(#j.Name, #j.Name)))))

        u206 = not (u206 == j) and j or nil
    end)
end

MapTblRemote.OnClientEvent:Connect(function(a1, ...)
    -- Line: 76
    -- upvalues: u206 (ref), u207 (ref), u208 (val), u195 (val), Parent (val), u203 (val)
    local TweenService_2, v1, v2, v3
    local v4 = {...}

    if a1 ~= "init" then
        if a1 == "ret" then
            Parent.Map1.CurrentVotes.Text = v4[1][1]
            Parent.Map2.CurrentVotes.Text = v4[1][2]
            Parent.Map3.CurrentVotes.Text = v4[1][3]
            Parent.TDM.CurrentVotes.Text = v4[2][1]
            Parent["1Cap"].CurrentVotes.Text = v4[2][2]
            Parent["2Caps"].CurrentVotes.Text = v4[2][3]
            Parent["3Caps"].CurrentVotes.Text = v4[2][4]
        end

        return
    end

    u206 = nil
    u207 = nil

    for k, v in next, u208 do
        TweenService_2 = game:GetService("TweenService")
        v1 = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0)
        v2 = {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}

        TweenService_2:Create(v, v1, v2):Play()
    end

    for k2, i in next, u195 do
        (game:GetService("TweenService")):Create(
            i.UIStroke,
            TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0),
            {Thickness = 0}
        ):Play()
    end

    for k3, j in next, v4[1] do
        v3 = Parent["Map" .. tostring(k3)]
        v3.Image = u203[j]
        v3.TextLabel.Text = j
    end

    Parent.Map1.CurrentVotes.Text = 0
    Parent.Map2.CurrentVotes.Text = 0
    Parent.Map3.CurrentVotes.Text = 0
    Parent.TDM.CurrentVotes.Text = 0
    Parent["1Cap"].CurrentVotes.Text = 0
    Parent["2Caps"].CurrentVotes.Text = 0
    Parent["3Caps"].CurrentVotes.Text = 0
end)

local u102 = {
    "slot1",
    "slot2",
    "slot3",
    "slot4",
    "slot5",
    "Summary",
    "TextLabel",
    "GameOptions",
    "GameOptionsBG",
    "GraphicsOptions",
    "GraphicsOptionsBG",
    "EntireBG",
}
;(game.ReplicatedStorage.Voting:GetPropertyChangedSignal("Value")):Connect(function()
    -- Line: 108
    -- upvalues: LocalPlayer (val), u102 (val)
    if not game.ReplicatedStorage.Voting.Value
        and game.ReplicatedStorage.Intermission.Value then
        local v1
        local SpawnGui = LocalPlayer.PlayerGui.SpawnGui
        SpawnGui.MapVote.Visible = false
        SpawnGui.Summary.Visible = true

        for k, v in pairs(u102) do
            if SpawnGui:FindFirstChild(v) and v ~= "Summary" then
                v1 = SpawnGui:FindFirstChild(v)
                v1.Visible = false
            end
        end

        for k2, i in pairs(LocalPlayer.PlayerGui:WaitForChild("GameGui"):GetChildren()) do
            if i.Name == "MapBG" or i.Name == "DailyQuest" or i.Name == "MapBGDetail" then
                i.Visible = false
            end
        end
    end
end)