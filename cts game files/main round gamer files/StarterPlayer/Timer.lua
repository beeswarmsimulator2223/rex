-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.Timer
-- Decompile time: 13.81 ms

local Attribute, Vehicles, v1
local LocalPlayer = game.Players.LocalPlayer
local GameGui = LocalPlayer.PlayerGui:WaitForChild("GameGui")
local PreMatchTimer = game.ReplicatedStorage:WaitForChild("PreMatchTimer")
local TweenService = game:GetService("TweenService")

function Format(a1) -- Line: 7
    return string.format("%02i", a1)
end

function convertToMS(a1) -- Line: 11
    local v1 = (a1 - a1 % 60) / 60
    local v2 = a1 - v1 * 60

    return (Format(v1)) .. ":" .. Format(v2)
end

local u21 = nil
local u22 = nil

local function watviewport(a1) -- Line: 21; upvalues: u21 (ref), LocalPlayer (val), TweenService (val)
    if u21 == a1 then
        return
    end

    u21 = a1
    local _next = next
    local Children, Children_2 = LocalPlayer.PlayerGui.SpawnGui:GetChildren()

    for k, v in _next, Children, Children_2 do
        if v:IsA("TextButton") and string.find(v.Name, "slot") then
            TweenService:Create(
                v.ViewportFrame,
                TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                {ImageTransparency = a1}
            ):Play()
        end
    end
end

local function gameStartGui(a1) -- Line: 32; upvalues: u22 (ref), GameGui (val), TweenService (val)
    if u22 == a1 then
        return
    end

    u22 = a1

    if a1 == "hide" then
        GameGui.GameStart.TextLabel.Text = "TANMK!"
        TweenService:Create(
            GameGui.GameStart.TextLabel,
            TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {BackgroundTransparency = 1}
        ):Play()

        TweenService:Create(
            GameGui.GameStart.TextLabel,
            TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {TextTransparency = 1}
        ):Play()

        TweenService:Create(
            GameGui.GameStart,
            TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {BackgroundTransparency = 1}
        ):Play()

        return
    end

    if a1 == "show" then
        TweenService:Create(
            GameGui.GameStart.TextLabel,
            TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {BackgroundTransparency = 0}
        ):Play()

        TweenService:Create(
            GameGui.GameStart.TextLabel,
            TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {TextTransparency = 0}
        ):Play()

        TweenService:Create(
            GameGui.GameStart,
            TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
            {BackgroundTransparency = 0}
        ):Play()
    end
end

local u25 = {"spawn", "gameplay"}

local function hudreplaced() -- Line: 50; upvalues: u25 (val), LocalPlayer (val)
    local v1

    for i, v in ipairs(u25) do
        v1 = LocalPlayer.PlayerGui:FindFirstChild(v)

        if v1 and v1:IsA("ScreenGui") and v1.Enabled then
            return true
        end
    end

    return false
end

local u29 = false

function _G.refreshgameguivis() -- Line: 60; upvalues: u29 (ref), hudreplaced (val), GameGui (val)
    local v1 = u29 and not hudreplaced()
    GameGui.Timer.Visible = v1

    if GameGui:FindFirstChild("ImageLabel") then
        GameGui.ImageLabel.Visible = v1
    end
end

local function gameguic(a1) -- Line: 71; upvalues: u29 (ref), hudreplaced (val), GameGui (val)
    local v1 = a1 and not hudreplaced()
    GameGui.Timer.Visible = v1

    if GameGui:FindFirstChild("ImageLabel") then
        GameGui.ImageLabel.Visible = v1
    end
end

task.defer(function()
    -- Line: 76
    -- upvalues: gameStartGui (val), u29 (ref), hudreplaced (val), GameGui (val), watviewport (val)
    gameStartGui("show")

    u29 = false
    local v1 = u29 and not hudreplaced()
    GameGui.Timer.Visible = v1

    if GameGui:FindFirstChild("ImageLabel") then
        GameGui.ImageLabel.Visible = v1
    end

    watviewport(0.5)
end)

;((game.ReplicatedStorage:WaitForChild("Shared")):WaitForChild("RemoteEvent")).OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 83
    -- upvalues: u22 (ref), GameGui (val)
    if a1 == "updatetime" then
        u22 = nil
        GameGui.GameStart.BackgroundTransparency = 0
        GameGui.GameStart.TextLabel.TextTransparency = 0
        GameGui.GameStart.TextLabel.BackgroundTransparency = 0
        GameGui.GameStart.TextLabel.Text = ("%*: %*s"):format(a2, a3)
    end
end)

task.defer(function() -- Line: 94; upvalues: u29 (ref), hudreplaced (val), GameGui (val), gameStartGui (val)
    (game.ReplicatedStorage:WaitForChild("GUIC")).OnClientEvent:Connect(function(a1)
        -- Line: 96
        -- upvalues: u29 (upval), hudreplaced (upval), GameGui (upval), gameStartGui (upval)
        local v1

        if a1 == "hide game gui" then
            u29 = false
            v1 = u29 and not hudreplaced()
            GameGui.Timer.Visible = v1

            if GameGui:FindFirstChild("ImageLabel") then
                GameGui.ImageLabel.Visible = v1
            end

            gameStartGui("show")

            return
        end

        if a1 == "show game gui" then
            u29 = true
            v1 = u29 and not hudreplaced()
            GameGui.Timer.Visible = v1

            if GameGui:FindFirstChild("ImageLabel") then
                GameGui.ImageLabel.Visible = v1
            end

            gameStartGui("hide")
        end
    end)
    return nil
end)

task.defer(function() -- Line: 109; upvalues: watviewport (val), gameStartGui (val), GameGui (val)
    local Intermission = game.ReplicatedStorage:WaitForChild("Intermission")
    local u6 = nil

    Intermission.Changed:Connect(function(a1)
        -- Line: 112
        -- upvalues: watviewport (upval), gameStartGui (upval), u6 (ref), GameGui (upval)
        if a1 then
            watviewport(0.5)
            gameStartGui("show")

            u6 = game.ReplicatedStorage.IntermissionTimer.Changed:Connect(function(a1)
                -- Line: 117
                -- upvalues: GameGui (upval)
                GameGui.GameStart.TextLabel.Text = "Next Round Starts in: " .. a1
            end)

            return
        end

        watviewport(0)

        if u6 then
            u6:Disconnect()
        end
    end)

    return nil
end)

task.defer(function() -- Line: 130; upvalues: gameStartGui (val), watviewport (val), GameGui (val)
    (game.ReplicatedStorage:WaitForChild("WaitingTimerRemote")).OnClientEvent:Connect(function(a1)
        -- Line: 132
        -- upvalues: gameStartGui (upval), watviewport (upval), GameGui (upval)
        if a1 ~= 0 then
            GameGui.GameStart.TextLabel.Text = "Starting in " .. a1
            task.spawn(function() -- Line: 147
                local v1 = game.ReplicatedStorage.GameStartTimer:Clone()
                v1.Parent = workspace.Projectiles

                v1:Play()
                wait(v1.TimeLength)
                v1:Destroy()
            end)

            return
        end

        gameStartGui("hide")
        watviewport(0)

        task.spawn(function() -- Line: 138
            local v1 = game.ReplicatedStorage.GameStartSound:Clone()
            v1.Parent = workspace.Projectiles

            v1:Play()
            wait(v1.TimeLength)
            v1:Destroy()
        end)
    end)
    return nil
end)

task.defer(function() -- Line: 159; upvalues: GameGui (val), LocalPlayer (val)
    (game.ReplicatedStorage:WaitForChild("MatchTimerRemote")).OnClientEvent:Connect(function(a1)
        -- Line: 161
        -- upvalues: GameGui (upval), LocalPlayer (upval)
        GameGui.Timer.TextLabel.Text = convertToMS(a1)
        pcall(function() -- Line: 164; upvalues: LocalPlayer (upval), a1 (val)
            if LocalPlayer:GetAttribute("ref") then
                local Tournament = (LocalPlayer.PlayerGui:WaitForChild("Freecam")):WaitForChild("Tournament")

                if Tournament:FindFirstChild("Top") then
                    local Top = Tournament:FindFirstChild("Top")

                    if Top and Top:FindFirstChild("Timer") then
                        Top.Timer.Text = convertToMS(a1)
                    end
                end
            end
        end)
    end)
    return nil
end)

while task.wait(1) do
    if workspace:FindFirstChild("Vehicles") then
        Vehicles = workspace.Vehicles
        Attribute = LocalPlayer:GetAttribute("CrewChassis") or ("Chassis%*"):format(LocalPlayer.Name)

        if Vehicles:FindFirstChild(Attribute) or not game.ReplicatedStorage.Intermission.Value then
            u29 = true
            v1 = u29 and not hudreplaced()
            GameGui.Timer.Visible = v1

            if GameGui:FindFirstChild("ImageLabel") then
                GameGui.ImageLabel.Visible = v1
            end

            if not PreMatchTimer.Value then
                gameStartGui("hide")
            end
        end
    elseif not game.ReplicatedStorage.Intermission.Value then
        u29 = true
        v1 = u29 and not hudreplaced()
        GameGui.Timer.Visible = v1

        if GameGui:FindFirstChild("ImageLabel") then
            GameGui.ImageLabel.Visible = v1
        end

        if not PreMatchTimer.Value then
            gameStartGui("hide")
        end
    end

    if not game.ReplicatedStorage.Intermission.Value then
        watviewport(0)
    else
        u29 = false
        v1 = u29 and not hudreplaced()
        GameGui.Timer.Visible = v1

        if GameGui:FindFirstChild("ImageLabel") then
            GameGui.ImageLabel.Visible = v1
        end

        watviewport(0.5)
    end
end