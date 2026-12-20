-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.LarpFrame.LARPPPP_
-- Decompile time: 14.87 ms

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Bar = script.Parent.Bar
local Player = Bar.Player
local Command = Bar.Command
local EasterEggAirspace = Bar:WaitForChild("EasterEggAirspace")
EasterEggAirspace.Visible = false
local RadioSend = script:WaitForChild("RadioSend")
local RadioReceive = script:WaitForChild("RadioReceive")
local RadioUrgent = script:WaitForChild("RadioUrgent")
local RadioDanger = script:WaitForChild("RadioDanger")
local Commands = require(ReplicatedStorage:WaitForChild("Commands"))
local LocalPlayer = Players.LocalPlayer
local Parent = Bar.Parent
local LarpRemote = ReplicatedStorage:WaitForChild("LarpRemote")
local u68 = UDim2.new(0.5, 0, 0.6, 0)
local u69 = false
local u70 = nil
local u71 = nil
local u72 = nil
local u73 = {}

Workspace.Vehicles.ChildAdded:Connect(function(a1) -- Line: 36; upvalues: LocalPlayer (val), u73 (val)
    if a1.Name:sub(1, 7) == "Chassis" and a1.Name ~= "Chassis" .. LocalPlayer.Name then
        table.insert(u73, a1)
    end
end)

Workspace.Vehicles.ChildRemoved:Connect(function(a1) -- Line: 42; upvalues: u73 (val)
    for i, v in ipairs(u73) do
        if v == a1 then
            table.remove(u73, i)
            return
        end
    end
end)

for i, v in ipairs(Workspace.Vehicles:GetChildren()) do
    if v.Name:sub(1, 7) == "Chassis" and v.Name ~= "Chassis" .. LocalPlayer.Name then
        table.insert(u73, v)
    end
end

local function getTargetName() -- Line: 57; upvalues: Workspace (val), u73 (val), Players (val), LocalPlayer (val)
    local Magnitude, PrimaryPart, v1, v2
    local CurrentCamera = Workspace.CurrentCamera
    local v3 = Vector2.new(CurrentCamera.ViewportSize.X / 2, CurrentCamera.ViewportSize.Y / 2)
    local v4 = CurrentCamera.ViewportSize.X * 0.2
    local v5 = nil
    local v6 = (1 / 0)

    for i, v in ipairs(u73) do
        PrimaryPart = v.PrimaryPart or v:FindFirstChildWhichIsA("BasePart")

        if PrimaryPart then
            v1, v2 = CurrentCamera:WorldToScreenPoint(PrimaryPart.Position)

            if v2 then
                Magnitude = (Vector2.new(v1.X, v1.Y) - v3).Magnitude

                if Magnitude < v6 and Magnitude <= v4 then
                    v6 = Magnitude
                    v5 = v
                end
            end
        end
    end

    if not v5 then
        return nil
    end

    v6 = v5.Name:gsub("^Chassis", "")
    v4 = Players:FindFirstChild(v6)

    if v4 and v4 ~= LocalPlayer then
        return v4
    end

    return {Name = v5.Name, DisplayName = v6}
end

Bar.Visible = false

local function getNameColour(a1) -- Line: 91; upvalues: LocalPlayer (val)
    if a1 == LocalPlayer then
        return Color3.fromRGB(255, 140, 0)
    end

    if a1.Team == LocalPlayer.Team then
        return Color3.fromRGB(80, 140, 255)
    end

    return Color3.fromRGB(255, 60, 60)
end

local function resolveDisplay(a1, a2, a3) -- Line: 101; upvalues: LocalPlayer (val)
    if not a1:find("{target}") then
        return a1, false
    end

    if not a2 then
        return ((a1:gsub("{target}%s*", "")):gsub("%s+", " ")):match("^%s*(.-)%s*$"), false
    end

    return (a1:gsub("{target}", (string.format("<font color=\"%s\"><b>%s</b></font>", if not a3 then if not a2.Team then "rgb(255,60,60)" else if a2.Team ~= LocalPlayer.Team then "rgb(255,60,60)" else "rgb(80,140,255)" else "rgb(255,140,0)", a2.DisplayName)))),
        true
end

local function showSubtitle(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 129
    -- upvalues: resolveDisplay (val), Player (val), getNameColour (val), Command (val), EasterEggAirspace (val)
    -- upvalues: Bar (val), u71 (ref), RadioDanger (val), RadioUrgent (val), RadioSend (val), RadioReceive (val)
    local v1 = resolveDisplay(a2, a6, a7)
    Player.Text = a1.DisplayName
    Player.TextColor3 = getNameColour(a1)
    Command.RichText = true
    Command.Text = v1
    local v2 = a3 and Color3.fromRGB(255, 60, 60) or Color3.fromRGB(220, 220, 220)
    Command.TextColor3 = v2
    EasterEggAirspace.Visible = a8 == true
    Bar.Visible = true

    if u71 then
        task.cancel(u71)
    end

    u71 = task.delay(
        4,
        function() -- Line: 144; upvalues: Bar (upval), EasterEggAirspace (upval)
            Bar.Visible = false
            EasterEggAirspace.Visible = false
        end
    )

    if a4 then
        RadioDanger:Play()
        return
    end

    if a3 then
        RadioUrgent:Play()
        return
    end

    if a5 then
        RadioSend:Play()
        return
    end

    RadioReceive:Play()
end

local u119 = {
    [0] = "Zero",
    "One",
    "Two",
    "Three",
    "Four",
    "Five",
    "Six",
    "Seven",
    "Eight",
    "Nine",
    "Ten",
    "Eleven",
    "Twelve",
}

game.ReplicatedStorage.fromscout.OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 176
    -- upvalues: u119 (val), Player (val), getNameColour (val), Command (val), Bar (val), u71 (ref)
    -- upvalues: EasterEggAirspace (val), RadioReceive (val)
    local v1 = a3

    for k, v in pairs(a2) do
        v1 = v1:gsub(("{%*}"):format(k), (tostring(v)))
    end

    local v2 = workspace.Vehicles:FindFirstChild("Chassis" .. (tostring(game.Players.LocalPlayer.Name)))
    local Vehicles_2 = workspace.Vehicles
    local v3 = "Chassis"
    local v4 = Vehicles_2:FindFirstChild(v3 .. (tostring(a2.target and a2.target.Name or "")))

    if not v2 or not v4 then
        v1 = v1:gsub("{azimuth}", "?"):gsub("{dist}", "?")
    else
        local v5 = v4.PrimaryPart.Position - v2.PrimaryPart.Position
        local v6 = Vector3.new(v5.X, 0, v5.Z)
        v3 = Vector3.new(v2.PrimaryPart.CFrame.LookVector.X, 0, v2.PrimaryPart.CFrame.LookVector.Z)
        local v7 = math.round((math.round(-(math.deg((math.atan2(v3.X * v6.Z - v3.Z * v6.X, v3.X * v6.X + v3.Z * v6.Z)))) % 360)) / 30)
            % 12

        if v7 == 0 then
            v7 = 12
        end

        math.round(v5.Magnitude / 3.57)

        v3 = {}

        for i in string.format("%03d", v3):gmatch("%d") do
            table.insert(v3, u119[(tonumber(i))])
        end

        v6 = table.concat(v3, " ")
        v1 = v1:gsub("{azimuth}", u119[v7] .. " O'clock"):gsub("{dist}", v6)
    end

    Player.Text = a1.DisplayName
    Player.TextColor3 = getNameColour(a1)
    Command.RichText = true
    Command.Text = v1
    Command.TextColor3 = Color3.fromRGB(255, 255, 255)
    Bar.Visible = true

    if u71 then
        task.cancel(u71)
    end

    u71 = task.delay(
        4,
        function() -- Line: 223; upvalues: Bar (upval), EasterEggAirspace (upval)
            Bar.Visible = false
            EasterEggAirspace.Visible = false
        end
    )
    RadioReceive:Play()
end)

LarpRemote.OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 231
    -- upvalues: Players (val), LocalPlayer (val), showSubtitle (val)
    local v1 = Players:FindFirstChild(a1)

    if not v1 then
        return
    end

    local v2 = a6 and Players:FindFirstChild(a6) or nil
    local v3 = false

    if v2 ~= nil then
        v3 = v2 == LocalPlayer
    end

    showSubtitle(v1, a3, a4, a5, false, v2, v3, a7)
end)

local function buildPanel(a1, a2, a3) -- Line: 241; upvalues: u72 (ref), u68 (val), Parent (val)
    local v1, v2

    if u72 then
        u72:Destroy()

        u72 = nil
    end

    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(0, 640, 0, a2 * 38 + (a2 - 1) * 6)
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = u68
    Frame.BackgroundTransparency = 1
    Frame.Parent = Parent
    u72 = Frame
    local v3 = a2

    for i, v in ipairs(a1) do
        v1 = i <= v3 and i - 1 or i - v3 - 1
        local TextButton = Instance.new("TextButton")
        TextButton.Size = UDim2.new(0, 220, 0, 38)
        TextButton.Position = UDim2.new(0, (if not (i <= v3) then 1 else 0) * 420, 0, v1 * 44)
        TextButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        TextButton.BackgroundTransparency = 0.2
        TextButton.BorderSizePixel = 0
        TextButton.TextColor3 = Color3.fromRGB(220, 220, 220)
        TextButton.TextXAlignment = Enum.TextXAlignment.Left
        TextButton.Font = Enum.Font.GothamMedium
        TextButton.TextSize = 14
        TextButton.Text = v.key .. ".   " .. v.label
        TextButton.Parent = Frame
        v2 = Instance.new("UICorner", TextButton)
        v2.CornerRadius = UDim.new(0, 4)
        v2 = Instance.new("UIPadding", TextButton)
        v2.PaddingLeft = UDim.new(0, 10)

        TextButton.MouseEnter:Connect(function() -- Line: 272; upvalues: TextButton (val)
            TextButton.BackgroundColor3 = Color3.fromRGB(60, 90, 150)
        end)

        TextButton.MouseLeave:Connect(function() -- Line: 273; upvalues: TextButton (val)
            TextButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        end)

        TextButton.MouseButton1Click:Connect(function() -- Line: 274; upvalues: a3 (val), v (val)
            a3(v._data)
        end)
    end
end

local function buildCategoryPanel() -- Line: 278; upvalues: u70 (ref), Commands (val), buildPanel (val)
    u70 = nil
    local v1 = {}

    for i, v in ipairs(Commands) do
        table.insert(
            v1,
            {key = v.key, label = v.name, _data = v}
        )
    end

    buildPanel(
        v1,
        math.ceil(#v1 / 2),
        function(a1) -- Line: 284
            selectCategory(a1)
        end
    )
end

function selectCategory(a1) -- Line: 289; upvalues: u70 (ref), buildPanel (val)
    u70 = a1
    local v1 = {}

    for i, v in ipairs(a1.commands) do
        table.insert(
            v1,
            {key = v.key, label = v.display:gsub("{target}", "[target]"), _data = v}
        )
    end

    buildPanel(
        v1,
        math.ceil(#v1 / 2),
        function(a1) -- Line: 295
            selectCommand(a1)
        end
    )
end

function selectCommand(a1)
    -- Line: 300
    -- upvalues: u70 (ref), getTargetName (val), showSubtitle (val), LocalPlayer (val), LarpRemote (val)
    local v1 = nil
    local v2 = nil

    if u70 and u70.directive then
        v1 = getTargetName()
        v2 = v1 and v1.Name or nil
    end

    showSubtitle(LocalPlayer, a1.display, a1.urgent, a1.danger, true, v1, false, a1.easterEgg)
    LarpRemote:FireServer(a1.display, a1.urgent, a1.danger, v2, a1.easterEgg)
    closeMenu()
end

function openMenu() -- Line: 316; upvalues: u69 (ref), buildCategoryPanel (val)
    u69 = true
    buildCategoryPanel()
end

function closeMenu() -- Line: 321; upvalues: u69 (ref), u70 (ref), u72 (ref)
    u69 = false
    u70 = nil

    if u72 then
        u72:Destroy()

        u72 = nil
    end
end

local u160 = {
    One = 1,
    Two = 2,
    Three = 3,
    Four = 4,
    Five = 5,
    Six = 6,
    Seven = 7,
    Eight = 8,
    Nine = 9,
}

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 329
    -- upvalues: u69 (ref), u70 (ref), buildCategoryPanel (val), u160 (val), Commands (val)
    if a2 then
        return
    end

    if a1.KeyCode == Enum.KeyCode.T then
        if u69 then
            closeMenu()
            return
        end

        openMenu()

        return
    end

    if not u69 then
        return
    end

    if a1.KeyCode == Enum.KeyCode.Escape then
        if u70 then
            buildCategoryPanel()
            return
        end

        closeMenu()

        return
    end

    local v1 = u160[a1.KeyCode.Name]

    if not v1 then
        return
    end

    if not u70 then
        if not Commands[v1] then
            return
        end

        selectCategory(Commands[v1])

        return
    end

    local v2 = u70.commands[v1]

    if v2 then
        selectCommand(v2)
    end
end)