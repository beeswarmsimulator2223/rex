-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.LarpFrame.LARPPPP
-- Decompile time: 46.01 ms

local Value
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local StarterGui = game:GetService("StarterGui")
local TweenService = game:GetService("TweenService")
local Bar = script.Parent.Bar
local Player = Bar.Player
local Command = Bar.Command
local EasterEggAirspace = Bar:FindFirstChild("EasterEggAirspace")

if EasterEggAirspace then
    EasterEggAirspace.Visible = false
end

local RadioSend = script:WaitForChild("RadioSend")
local RadioReceive = script:WaitForChild("RadioReceive")
local RadioUrgent = script:WaitForChild("RadioUrgent")
local RadioDanger = script:WaitForChild("RadioDanger")
local Commands = require(ReplicatedStorage:WaitForChild("Commands"))
local LocalPlayer = Players.LocalPlayer
local Parent = Bar.Parent
local LarpRemote = ReplicatedStorage:WaitForChild("LarpRemote")
local onSpawn = ReplicatedStorage:WaitForChild("onSpawn")
shared.quickChatOpen = false
local u86 = UDim2.new(0.5, 0, 0.735, 0)
local u90 = NumberRange.new(155, 220)
local u94 = UDim2.fromScale(0.22, 0.072)
local u98 = UDim2.fromScale(0.13, 0.085)
local u103 = Color3.fromRGB(15, 15, 15)
local THEME = ReplicatedStorage:FindFirstChild("THEME")

if not THEME then
    Value = Color3.fromRGB(60, 120, 220)
else
    Value = THEME.Value

    if not Value then
        Value = Color3.fromRGB(60, 120, 220)
    end
end

local u115 = false
local u116 = nil
local u117 = nil
local u118 = nil
local u119 = nil
local u120 = nil
local buildCategoryPanel = nil
local selectCategory = nil
local selectCommand = nil
local closeMenu = nil
local TouchEnabled = UserInputService.TouchEnabled

if TouchEnabled then
    TouchEnabled = not UserInputService.MouseEnabled
end

local u133 = {"LeftFire", "RightFire", "RightMG", "RightRkt", "MobileAim"}
local u139 = {}

local function isCombatButton(a1) -- Line: 71; upvalues: u133 (val)
    for i, v in ipairs(u133) do
        if a1:sub(1, #v) == v then
            return true
        end
    end

    return false
end

local function setCombatButtonsHidden(a1)
    -- Line: 80
    -- upvalues: TouchEnabled (val), LocalPlayer (val), isCombatButton (val), u139 (ref)
    if not TouchEnabled then
        return
    end

    if not a1 then
        for k, v in pairs(u139) do
            if k.Parent then
                k.Visible = v
            end
        end

        u139 = {}

        return
    end

    local ViewPort = LocalPlayer.PlayerGui:FindFirstChild("ViewPort")

    if not ViewPort then
        return
    end

    for i, i2 in ipairs(ViewPort:GetChildren()) do
        if i2:IsA("GuiButton") and isCombatButton(i2.Name) and u139[i2] == nil then
            u139[i2] = i2.Visible
            i2.Visible = false
        end
    end
end

local u146 = {}

Workspace.Vehicles.ChildAdded:Connect(function(a1) -- Line: 107; upvalues: LocalPlayer (val), u146 (val)
    if a1.Name:sub(1, 7) == "Chassis" and a1.Name ~= "Chassis" .. LocalPlayer.Name then
        table.insert(u146, a1)
    end
end)

Workspace.Vehicles.ChildRemoved:Connect(function(a1) -- Line: 113; upvalues: u146 (val)
    for i, v in ipairs(u146) do
        if v == a1 then
            table.remove(u146, i)
            return
        end
    end
end)

for i, v in ipairs(Workspace.Vehicles:GetChildren()) do
    if v.Name:sub(1, 7) == "Chassis" and v.Name ~= "Chassis" .. LocalPlayer.Name then
        table.insert(u146, v)
    end
end

local function isHostile(a1) -- Line: 128; upvalues: LocalPlayer (val)
    if a1 and a1 ~= LocalPlayer then
        local Team_2 = LocalPlayer.Team
        local Team = a1.Team
        local v1 = false

        if Team_2 ~= nil then
            v1 = false

            if Team ~= nil then
                v1 = Team_2 ~= Team
            end
        end

        return v1
    end

    return false
end

local function targetableOwner(a1) -- Line: 137; upvalues: Players (val), LocalPlayer (val)
    local v1 = Players:FindFirstChild((a1.Name:gsub("^Chassis", "")))

    if v1 and v1 ~= LocalPlayer then
        local v2

        if not v1 then
            v2 = false
        elseif v1 ~= LocalPlayer then
            local Team = LocalPlayer.Team
            local Team_2 = v1.Team
            v2 = false

            if Team ~= nil then
                v2 = false

                if Team_2 ~= nil then
                    v2 = Team ~= Team_2
                end
            end
        else
            v2 = false
        end

        if not v2 then
            return v1
        end
    end

    return nil
end

local function getTargetName() -- Line: 146; upvalues: Workspace (val), u146 (val), Players (val), LocalPlayer (val)
    local Magnitude, PrimaryPart, Team, Team_2, v1, v2, v3
    local CurrentCamera = Workspace.CurrentCamera
    local v4 = Vector2.new(CurrentCamera.ViewportSize.X / 2, CurrentCamera.ViewportSize.Y / 2)
    local v5 = CurrentCamera.ViewportSize.X * 0.2
    local v6 = nil
    local v7 = (1 / 0)

    for i, v in ipairs(u146) do
        v2 = Players:FindFirstChild((v.Name:gsub("^Chassis", "")))

        if not v2 or v2 == LocalPlayer then
            v1 = nil
        else
            if not v2 then
                v3 = false
            elseif v2 ~= LocalPlayer then
                Team = LocalPlayer.Team
                Team_2 = v2.Team
                v3 = false

                if Team ~= nil then
                    v3 = false

                    if Team_2 ~= nil then
                        v3 = Team ~= Team_2
                    end
                end
            else
                v3 = false
            end

            v1 = if v3 then nil else v2
        end

        PrimaryPart = v1 and (v.PrimaryPart or v:FindFirstChildWhichIsA("BasePart"))

        if PrimaryPart then
            v2, v3 = CurrentCamera:WorldToScreenPoint(PrimaryPart.Position)

            if v3 then
                Magnitude = (Vector2.new(v2.X, v2.Y) - v4).Magnitude

                if Magnitude < v7 and Magnitude <= v5 then
                    v7 = Magnitude
                    v6 = v1
                end
            end
        end
    end

    return v6
end

Bar.Visible = false

local function getNameColour(a1) -- Line: 174; upvalues: LocalPlayer (val)
    if a1 == LocalPlayer then
        return Color3.fromRGB(255, 140, 0)
    end

    if a1.Team == LocalPlayer.Team then
        return Color3.fromRGB(80, 140, 255)
    end

    return Color3.fromRGB(255, 60, 60)
end

local function nameColour(a1) -- Line: 184; upvalues: getNameColour (val)
    if typeof(_G.allycolor) == "Color3" then
        return _G.allycolor
    end

    return getNameColour(a1)
end

local function resolveDisplay(a1, a2, a3) -- Line: 191; upvalues: LocalPlayer (val)
    if not a1:find("{target}") then
        return a1, false
    end

    if not a2 then
        return ((a1:gsub("{target}%s*", "")):gsub("%s+", " ")):match("^%s*(.-)%s*$"), false
    end

    return (a1:gsub("{target}", (string.format("<font color=\"%s\"><b>%s</b></font>", if not a3 then if not a2.Team then "rgb(255,60,60)" else if a2.Team ~= LocalPlayer.Team then "rgb(255,60,60)" else "rgb(80,140,255)" else "rgb(255,140,0)", a2.DisplayName)))),
        true
end

local Frame = Instance.new("Frame")
Frame.Name = "LarpStack"
Frame.BackgroundTransparency = 1
Frame.BorderSizePixel = 0
Frame.AnchorPoint = Vector2.new(Bar.AnchorPoint.X, 1)
local Position_2 = TouchEnabled and Bar.Position - UDim2.fromScale(0, 0.12)
    or Bar.Position
Frame.Position = Position_2
Frame.Size = UDim2.new(Bar.Size.X.Scale, Bar.Size.X.Offset, 0, 0)
Frame.AutomaticSize = Enum.AutomaticSize.Y
Frame.ZIndex = Bar.ZIndex
Frame.Parent = Parent
local UIListLayout = Instance.new("UIListLayout")
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.FillDirection = Enum.FillDirection.Vertical
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
UIListLayout.Padding = UDim.new(0, 4)
UIListLayout.Parent = Frame
local u240 = {}
local u241 = {}
local u242 = 0
local u243 = nil

local function playRadio(a1)
    -- Line: 243
    -- upvalues: RadioDanger (val), RadioUrgent (val), RadioSend (val), RadioReceive (val)
    if a1 == "danger" then
        RadioDanger:Play()
        return
    end

    if a1 == "urgent" then
        RadioUrgent:Play()
        return
    end

    if a1 == "local" then
        RadioSend:Play()
        return
    end

    RadioReceive:Play()
end

local function pumpQueue() -- Line: 255; upvalues: u240 (val), u241 (val), u243 (ref)
    while true do
        if not (#u240 < 3) or not (#u241 > 0) then
            break
        end

        u243(table.remove(u241, 1))
    end
end

function u243(a1)
    -- Line: 261
    -- upvalues: Bar (val), u242 (ref), Frame (val), u240 (val), RadioDanger (val), RadioUrgent (val), RadioSend (val)
    -- upvalues: RadioReceive (val), pumpQueue (val)
    local u4 = Bar:Clone()
    u4.Name = "Msg"
    local EasterEggAirspace = u4:FindFirstChild("EasterEggAirspace")

    if EasterEggAirspace then
        EasterEggAirspace:Destroy()
    end

    local Y = Bar.AbsoluteSize.Y

    if Y < 1 then
        Y = 28
    end

    u4.AutomaticSize = Enum.AutomaticSize.None
    u4.Size = UDim2.new(1, 0, 0, Y)
    u242 = u242 + 1
    u4.LayoutOrder = u242
    u4.Visible = true
    local Player = u4:FindFirstChild("Player")
    local Command = u4:FindFirstChild("Command")

    if Player then
        Player.Text = a1.name
        Player.TextColor3 = a1.nameCol
    end

    if Command then
        Command.RichText = true
        Command.Text = a1.text
        Command.TextColor3 = a1.cmdCol
    end

    u4.Parent = Frame
    table.insert(u240, u4)

    local soundKind = a1.soundKind

    if soundKind == "danger" then
        RadioDanger:Play()
    elseif soundKind == "urgent" then
        RadioUrgent:Play()
    elseif soundKind ~= "local" then
        RadioReceive:Play()
    else
        RadioSend:Play()
    end

    task.delay(
        4,
        function() -- Line: 295; upvalues: u240 (upval), u4 (val), pumpQueue (upval)
            local v1 = table.find(u240, u4)

            if v1 then
                table.remove(u240, v1)
            end

            if u4.Parent then
                u4:Destroy()
            end

            pumpQueue()
        end
    )
end

local function pushMessage(a1, a2, a3, a4, a5) -- Line: 307; upvalues: u240 (val), u243 (ref), u241 (val)
    local v1 = {
        name = a1,
        nameCol = a2,
        text = a3,
        cmdCol = a4,
        soundKind = a5,
    }

    if #u240 < 3 then
        u243(v1)
        return
    end

    table.insert(u241, v1)

    while true do
        if not (#u241 > 4) then
            break
        end

        table.remove(u241, 1)
    end
end

local function showSubtitle(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 319
    -- upvalues: resolveDisplay (val), pushMessage (val), getNameColour (val)
    local v1 = resolveDisplay(a2, a6, a7)
    local v2 = if not a4 then
        if not a3 then if not a5 then "receive" else "local" else "urgent"
    else
        "danger"

    pushMessage(a1.DisplayName, if typeof(_G.allycolor) ~= "Color3" then getNameColour(a1) else _G.allycolor, v1, a3 and Color3.fromRGB(255, 60, 60) or Color3.fromRGB(220, 220, 220), v2)
end

local u265 = {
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
    -- Line: 342
    -- upvalues: LocalPlayer (val), u265 (val), pushMessage (val), getNameColour (val)
    local v1, v2

    if not a1 then
        v2 = false
    elseif a1 ~= LocalPlayer then
        local Team = LocalPlayer.Team
        local Team_2 = a1.Team
        v2 = false

        if Team ~= nil then
            v2 = false

            if Team_2 ~= nil then
                v2 = Team ~= Team_2
            end
        end
    else
        v2 = false
    end

    if v2 then
        return
    end

    for k, v in pairs(a2) do
        a3 = a3:gsub(("{%*}"):format(k), (tostring(v)))
    end

    v2 = workspace.Vehicles:FindFirstChild("Chassis" .. (tostring(game.Players.LocalPlayer.Name)))
    local Vehicles_2 = workspace.Vehicles
    local v3 = "Chassis"
    local v4 = Vehicles_2:FindFirstChild(v3 .. (tostring(a2.target and a2.target.Name or "")))

    if not v2 or not v4 then
        v1 = a3:gsub("{azimuth}", "?"):gsub("{dist}", "?")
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
            table.insert(v3, u265[(tonumber(i))])
        end

        v6 = table.concat(v3, " ")
        v1 = a3:gsub("{azimuth}", u265[v7] .. " O'clock"):gsub("{dist}", v6)
    end

    pushMessage(a1.DisplayName, if typeof(_G.allycolor) ~= "Color3" then getNameColour(a1) else _G.allycolor, v1, Color3.fromRGB(255, 255, 255), "receive")
end)

LarpRemote.OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 392
    -- upvalues: Players (val), LocalPlayer (val), showSubtitle (val)
    local v1
    local v2 = Players:FindFirstChild(a1)

    if not v2 then
        return
    end

    if not v2 then
        v1 = false
    elseif v2 ~= LocalPlayer then
        local Team = LocalPlayer.Team
        local Team_2 = v2.Team
        v1 = false

        if Team ~= nil then
            v1 = false

            if Team_2 ~= nil then
                v1 = Team ~= Team_2
            end
        end
    else
        v1 = false
    end

    if v1 then
        return
    end

    v1 = a6 and Players:FindFirstChild(a6) or nil
    local v3 = false

    if v1 ~= nil then
        v3 = v1 == LocalPlayer
    end

    if a3 and string.find(a3, "{sec}", 1, true) then
        local v4 = tonumber(a7)
        a3 = a3:gsub("{sec}", v4 and tostring((math.max(0, (math.floor(v4))))) or "?")
    end

    showSubtitle(v2, a3, a4, a5, false, v1, v3)
end)

local function vehicleSeconds(a1) -- Line: 415
    local reloadRemaining = nil

    if a1 == "reload" then
        reloadRemaining = shared.reloadRemaining
    elseif a1 == "repair" then
        reloadRemaining = shared.repairRemaining
    end

    if type(reloadRemaining) == "number" and reloadRemaining > 0.5 then
        return (math.max(0, (math.ceil(reloadRemaining))))
    end

    return 0
end

local function applyTextStroke(a1, a2) -- Line: 428
    local UIStroke = a1:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke")
    UIStroke.Thickness = math.max(UIStroke.Thickness, 1)
    UIStroke.Transparency = 0.7

    if a2 then
        UIStroke.Color = a2
    end

    UIStroke.Parent = a1
end

local function setBoldFont(a1) -- Line: 438
    if not pcall(function() -- Line: 439; upvalues: a1 (val)
        a1.FontFace = Font.fromName("Montserrat", Enum.FontWeight.Bold)
    end) then
        pcall(function() -- Line: 443; upvalues: a1 (val)
            a1.Font = Enum.Font.GothamBold
        end)
    end
end

local function addUIShadow(a1, a2, a3) -- Line: 449
    pcall(function() -- Line: 450; upvalues: a3 (val), a2 (val), a1 (val)
        local UIShadow = Instance.new("UIShadow")
        UIShadow.Name = "UIShadow"

        pcall(function() -- Line: 453; upvalues: UIShadow (val)
            UIShadow.Color = Color3.fromRGB(0, 0, 0)
        end)

        pcall(function() -- Line: 456; upvalues: UIShadow (val), a3 (upval)
            UIShadow.Transparency = a3
        end)

        pcall(function() -- Line: 459; upvalues: UIShadow (val)
            UIShadow.ZIndex = -1
        end)

        if not pcall(function() -- Line: 463; upvalues: UIShadow (val), a2 (upval)
            UIShadow.BlurRadius = UDim.new(a2, 0)
        end) then
            pcall(function() -- Line: 466; upvalues: UIShadow (val), a2 (upval)
                UIShadow.BlurRadius = a2
            end)
        end

        UIShadow.Parent = a1
    end)
end

local function makeBarOption(a1, a2, a3) -- Line: 474; upvalues: Bar (val), u103 (val), Value (val), setBoldFont (val)
    local v1
    local u395 = Bar:Clone()
    u395.Name = if not a3 then "RadialOption" else "RadialHub"
    u395.Visible = true
    u395.Interactable = true
    u395.AnchorPoint = Vector2.new(0.5, 0.5)
    u395.AutomaticSize = Enum.AutomaticSize.None
    u395.BackgroundColor3 = u103
    u395.BackgroundTransparency = if not a3 then 0.12 else 1
    u395.BorderSizePixel = 0
    u395.ZIndex = 2
    local EasterEggAirspace = u395:FindFirstChild("EasterEggAirspace")

    if EasterEggAirspace then
        EasterEggAirspace:Destroy()
    end

    local v2, v3, v4 = a3, a2, a1

    for i, v in ipairs(u395:GetChildren()) do
        v1 = v:IsA("UIGridStyleLayout")
            or v:IsA("UITableLayout") or v:IsA("UIAspectRatioConstraint") or v:IsA("UISizeConstraint")

        if v:IsA("ImageLabel") then
            if v.Name ~= "Player" and v.Name ~= "Command" then
                v1 = true
            end
        elseif v:IsA("ImageButton") and v.Name ~= "Player" and v.Name ~= "Command" then
            v1 = true
        end

        if v1 then
            v:Destroy()
        end
    end

    if u395:IsA("ImageLabel") or u395:IsA("ImageButton") then
        u395.Image = ""
    end

    local UICorner = u395:FindFirstChildOfClass("UICorner") or Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 4)
    UICorner.Parent = u395
    local UIStroke = u395:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke")
    UIStroke.Color = Value
    UIStroke.Thickness = 2
    UIStroke.Transparency = if not v2 then 0.45 else 1
    UIStroke.Parent = u395
    local Player = u395:FindFirstChild("Player")
    local Command = u395:FindFirstChild("Command")

    if v2 then
        if Player then
            Player.Visible = false
        end

        if Command then
            Command.Visible = true
            Command.RichText = false
            Command.Text = v3 or "RADIO"
            Command.TextColor3 = Color3.fromRGB(255, 255, 255)
            Command.TextXAlignment = Enum.TextXAlignment.Center
            Command.TextYAlignment = Enum.TextYAlignment.Center
            Command.TextWrapped = true
            Command.AnchorPoint = Vector2.new(0.5, 0.5)
            Command.Position = UDim2.fromScale(0.5, 0.5)
            Command.Size = UDim2.fromScale(0.92, 0.82)
            Command.ZIndex = 3

            setBoldFont(Command)

            local UIStroke_2 = Command:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke")
            UIStroke_2.Thickness = math.max(UIStroke_2.Thickness, 1)
            UIStroke_2.Transparency = 0.7
            UIStroke_2.Parent = Command
        end

        return u395
    end

    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "Texture"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = "rbxassetid://78091330615237"
    ImageLabel.ScaleType = Enum.ScaleType.Tile
    ImageLabel.TileSize = UDim2.new(0, 200, 0, 200)
    ImageLabel.ImageTransparency = 0.68
    ImageLabel.ImageColor3 = Color3.fromRGB(255, 255, 255)
    ImageLabel.Size = UDim2.fromScale(1, 1)
    ImageLabel.Position = UDim2.fromScale(0, 0)
    ImageLabel.ZIndex = 1
    local v5 = Instance.new("UICorner", ImageLabel)
    v5.CornerRadius = UDim.new(0, 4)
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.737),
        NumberSequenceKeypoint.new(0.488, 0.842),
        (NumberSequenceKeypoint.new(1, 1)),
    })
    UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(98, 130, 170)),
        (ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))),
    })
    UIGradient.Parent = ImageLabel
    ImageLabel.Parent = u395

    if Player then
        Player.Visible = true
        Player.RichText = false
        Player.Text = v4 or ""
        Player.TextColor3 = Value
        Player.TextXAlignment = Enum.TextXAlignment.Center
        Player.TextYAlignment = Enum.TextYAlignment.Center
        Player.AnchorPoint = Vector2.new(0, 0.5)
        Player.Position = UDim2.fromScale(0.045, 0.5)
        Player.Size = UDim2.fromScale(0.12, 0.72)
        Player.ZIndex = 3

        setBoldFont(Player)

        local v6 = Value
        v5 = Player:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke")
        v5.Thickness = math.max(v5.Thickness, 1)
        v5.Transparency = 0.7

        if v6 then
            v5.Color = v6
        end

        v5.Parent = Player
    end

    if Command then
        Command.Visible = true
        Command.RichText = false
        Command.Text = v3 or ""
        Command.TextColor3 = Color3.fromRGB(235, 235, 235)
        Command.TextXAlignment = Enum.TextXAlignment.Left
        Command.TextYAlignment = Enum.TextYAlignment.Center
        Command.TextTruncate = Enum.TextTruncate.AtEnd
        Command.AnchorPoint = Vector2.new(0, 0.5)
        Command.Position = UDim2.fromScale(0.205, 0.5)
        Command.Size = UDim2.fromScale(0.75, 0.82)
        Command.ZIndex = 3

        setBoldFont(Command)

        local v7 = Command:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke")
        v7.Thickness = math.max(v7.Thickness, 1)
        v7.Transparency = 0.7
        v7.Parent = Command
    end

    local u326 = 0.57
    local u327 = 1

    pcall(function() -- Line: 450; upvalues: u326 (val), u327 (val), u395 (val)
        local UIShadow = Instance.new("UIShadow")
        UIShadow.Name = "UIShadow"

        pcall(function() -- Line: 453; upvalues: UIShadow (val)
            UIShadow.Color = Color3.fromRGB(0, 0, 0)
        end)

        pcall(function() -- Line: 456; upvalues: UIShadow (val), u326 (upval)
            UIShadow.Transparency = u326
        end)

        pcall(function() -- Line: 459; upvalues: UIShadow (val)
            UIShadow.ZIndex = -1
        end)

        if not pcall(function() -- Line: 463; upvalues: UIShadow (val), u327 (upval)
            UIShadow.BlurRadius = UDim.new(u327, 0)
        end) then
            pcall(function() -- Line: 466; upvalues: UIShadow (val), u327 (upval)
                UIShadow.BlurRadius = u327
            end)
        end

        UIShadow.Parent = u395
    end)

    return u395
end

local function buildRadialPanel(a1, a2, a3)
    -- Line: 604
    -- upvalues: u119 (ref), Workspace (val), TouchEnabled (val), u94 (val), u98 (val), u90 (val), u86 (val)
    -- upvalues: Parent (val), makeBarOption (val), u116 (ref), buildCategoryPanel (ref), closeMenu (ref)
    -- upvalues: TweenService (val), Value (val), u103 (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11

    if u119 then
        u119:Destroy()

        u119 = nil
    end

    local v12 = #a1
    local CurrentCamera = Workspace.CurrentCamera
    local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize or Vector2.new(1920, 1080)

    if not TouchEnabled then
        v8 = math.clamp(ViewportSize.X * 0.108, u90.Min, u90.Max)
        v9 = v8 * 0.12
        v10 = v8 * 0.5
        v11 = v8 * 0.23
    else
        v8 = u94.X.Scale * ViewportSize.X
        v9 = u94.Y.Scale * ViewportSize.Y
        v10 = u98.X.Scale * ViewportSize.X
        v11 = u98.Y.Scale * ViewportSize.Y
    end

    local v13 = v8 * 0.11
    local v14 = v8 + v13
    v14 = (if not (v12 <= 1) then
        math.max(v8 * 0.6, v14 / ((math.sin(3.141592653589793 / v12)) * 2))
    else
        not (v12 ~= 1) and v8 * 0.85 or 0)
        * 0.4
    local v15 = v9 / 2 + v13 + v11 / 2
    local v16 = 0.5

    if TouchEnabled then
        local v17, v18
        v3 = v9 + v13
        v14 = math.max(v14, v3)
        v4 = 0
        v5 = 1

        for i = 1, v12 do
            v17 = math.rad((i - 1) * 360 / v12 + -90)
            v18 = math.sin(v17)

            if v4 < v18 then
                v4 = v18
            end

            if v18 > 0.05
                and math.abs((math.cos(v17))) * v2 - v8 / 2 < v10 / 2
                and v18 < v5 then
                v5 = v18
            end
        end

        if v5 > 0.05 then
            v14 = math.max(v14, v3 / v5)
        end

        if v4 > 0 then
            v5 = math.max(v3, 0.17 * ViewportSize.Y / v4)

            if v5 < v14 then
                v14 = v5
            end
        end

        v16 = 0.5 - (v14 + v15) / ViewportSize.Y
    else
        if v12 <= 3 then
            v16 = 0.5 - (v14 + v15) / ViewportSize.Y
        end

        v6, v1 = a3, a1
    end

    v3 = v8 / ViewportSize.X
    v4 = v9 / ViewportSize.Y
    v5 = v10 / ViewportSize.X
    local v19 = v11 / ViewportSize.Y
    v15 = v2 / ViewportSize.X
    v2 = v14 / ViewportSize.Y
    v14 = Instance.new("Frame")
    v14.Name = "LarpRadial"
    v14.AnchorPoint = Vector2.new(0.5, 0.5)
    v14.Position = TouchEnabled and u86 - UDim2.fromScale(0, 0.12) or u86
    v14.Size = UDim2.fromScale(1, 1)
    v14.BackgroundTransparency = 1
    v14.ZIndex = 1
    v14.Parent = Parent
    u119 = v14
    local u295 = Instance.new("Frame")
    u295.Name = "RadialShadow"
    u295.BackgroundTransparency = 1
    u295.BorderSizePixel = 0
    u295.AnchorPoint = Vector2.new(0.5, 0.5)
    u295.Position = UDim2.fromScale(0.5, 0.5)
    u295.Size = UDim2.fromScale(2 * v15 + v3, 2 * v2 + v4)

    u295:SetAttribute("mobile", (UDim2.fromScale((2 * v15 + v3) * 1.4, (2 * v2 + v4) * 1.4)))

    u295.ZIndex = 0
    local v20 = Instance.new("UICorner", u295)
    v20.CornerRadius = UDim.new(1, 0)
    u295.Parent = v14
    local u346 = 0.45
    local u347 = 0.4

    pcall(function() -- Line: 450; upvalues: u346 (val), u347 (val), u295 (val)
        local UIShadow = Instance.new("UIShadow")
        UIShadow.Name = "UIShadow"

        pcall(function() -- Line: 453; upvalues: UIShadow (val)
            UIShadow.Color = Color3.fromRGB(0, 0, 0)
        end)

        pcall(function() -- Line: 456; upvalues: UIShadow (val), u346 (upval)
            UIShadow.Transparency = u346
        end)

        pcall(function() -- Line: 459; upvalues: UIShadow (val)
            UIShadow.ZIndex = -1
        end)

        if not pcall(function() -- Line: 463; upvalues: UIShadow (val), u347 (upval)
            UIShadow.BlurRadius = UDim.new(u347, 0)
        end) then
            pcall(function() -- Line: 466; upvalues: UIShadow (val), u347 (upval)
                UIShadow.BlurRadius = u347
            end)
        end

        UIShadow.Parent = u295
    end)

    v11 = makeBarOption(nil, v6 or "RADIO", true)
    v11.Size = UDim2.fromScale(v5, v19)

    v11:SetAttribute("mobile", u98)

    v11.Position = UDim2.fromScale(0.5, v16)
    v11.Parent = v14

    if TouchEnabled then
        v19 = makeBarOption(nil, if not u116 then "Close" else "Back", false)
        v19.Name = "MobileBack"
        v19.AnchorPoint = Vector2.new(0.5, 0.5)
        v19.Position = UDim2.fromScale(0.5, 0.5)
        v19.Size = UDim2.fromScale(v5, v4)

        v19:SetAttribute("mobile", (UDim2.fromScale(u98.X.Scale, u94.Y.Scale)))

        v19.Parent = v14
        v16 = v19:FindFirstChild("Player")
        v11 = v19:FindFirstChild("Command")

        if v16 then
            v16.Visible = false
        end

        if v11 then
            v11.Position = UDim2.fromScale(0.045, 0.5)
            v11.Size = UDim2.fromScale(0.91, 0.82)
            v11.TextXAlignment = Enum.TextXAlignment.Center
        end

        v16 = Instance.new("TextButton")
        v16.Name = "Hit"
        v16.BackgroundTransparency = 1
        v16.Text = ""
        v16.AutoButtonColor = false
        v16.AnchorPoint = Vector2.new(0.5, 0.5)
        v16.Position = UDim2.fromScale(0.5, 0.5)
        v16.Size = UDim2.fromScale(1, 1)
        v16.ZIndex = 4
        v16.Parent = v19

        v16.MouseButton1Down:Connect(function()
            -- Line: 732
            -- upvalues: u116 (upval), buildCategoryPanel (upval), closeMenu (upval)
            if u116 then
                buildCategoryPanel()
                return
            end

            closeMenu()
        end)
    end

    for i2, v in ipairs(v1) do
        v5 = math.rad(-90 + (i2 - 1) * (360 / v12))
        v10 = v15 * math.cos(v5)
        local u621 = makeBarOption(tostring(v.key or i2), v.label, false)
        u621.Size = UDim2.fromScale(v3, v4)

        u621:SetAttribute("mobile", u94)

        u621.Position = UDim2.fromScale(0.5, 0.5)
        u621.Parent = v14

        if v.disabled then
            u621.BackgroundTransparency = 0.55
            v8 = u621:FindFirstChildOfClass("UIStroke")

            if v8 then
                v8.Transparency = 0.8
            end

            for i3, j in ipairs(u621:GetChildren()) do
                if j:IsA("TextLabel") or j:IsA("TextButton") then
                    j.TextTransparency = 0.55
                end
            end
        end

        v7 = Instance.new("TextButton")
        v7.Name = "Hit"
        v7.BackgroundTransparency = 1
        v7.Text = ""
        v7.AutoButtonColor = false
        v7.Interactable = not v.disabled
        v7.AnchorPoint = Vector2.new(0.5, 0.5)
        v7.Position = UDim2.fromScale(0.5, 0.5)
        v7.Size = UDim2.fromScale(1, 1)
        v7.ZIndex = 50
        v7.Parent = u621

        TweenService:Create(
            u621,
            TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
            {
                Position = UDim2.fromScale(0.5 + v10, 0.5 + v2 * math.sin(v5)),
            }
        ):Play()

        v7.MouseEnter:Connect(function() -- Line: 783; upvalues: TweenService (upval), u621 (val), Value (upval)
            TweenService:Create(
                u621,
                TweenInfo.new(0.12),
                {BackgroundTransparency = 0.05, BackgroundColor3 = Value}
            ):Play()
        end)

        v7.MouseLeave:Connect(function() -- Line: 787; upvalues: TweenService (upval), u621 (val), u103 (upval)
            TweenService:Create(
                u621,
                TweenInfo.new(0.12),
                {BackgroundTransparency = 0.12, BackgroundColor3 = u103}
            ):Play()
        end)

        v7.MouseButton1Down:Connect(function() -- Line: 792; upvalues: a2 (val), v (val)
            a2(v._data)
        end)
    end
end

function buildCategoryPanel()
    -- Line: 798
    -- upvalues: u116 (ref), u117 (ref), Commands (val), buildRadialPanel (ref), selectCategory (ref)
    u116 = nil
    u117 = nil
    local v1 = {}

    for i, v in ipairs(Commands) do
        table.insert(
            v1,
            {key = v.key, label = v.name, _data = v}
        )
    end

    buildRadialPanel(
        v1,
        function(a1) -- Line: 805; upvalues: selectCategory (upval)
            selectCategory(a1)
        end,
        "RADIO"
    )
end

function selectCategory(a1)
    -- Line: 810
    -- upvalues: u116 (ref), u118 (ref), getTargetName (val), u117 (ref), buildRadialPanel (ref), selectCommand (ref)
    local DisplayName, menuLabel, v1, v2
    u116 = a1
    u118 = a1.directive and getTargetName() or nil

    if not u118 then
        DisplayName = "[target]"
    else
        DisplayName = u118.DisplayName

        if not DisplayName then
            DisplayName = "[target]"
        end
    end

    local v3 = {}
    local v4 = {}

    for i, v in ipairs(a1.commands) do
        if not v.hidden then
            table.insert(v4, v)

            v2 = false

            if v.display ~= nil then
                v2 = v.display:find("{target}", 1, true) ~= nil
            end

            menuLabel = v.menuLabel or v.display or v.label or ""
            v1 = menuLabel:gsub(
                "{target}",
                function() -- Line: 821; upvalues: DisplayName (val)
                    return DisplayName
                end
            ):gsub("%s*{sec}%s*", " "):gsub("%s+$", "")

            table.insert(
                v3,
                {key = v.key, label = v1, _data = v, disabled = v2 and u118 == nil}
            )
        end
    end

    u117 = v4
    buildRadialPanel(
        v3,
        function(a1) -- Line: 833; upvalues: selectCommand (upval)
            selectCommand(a1)
        end,
        a1.name
    )
end

local u362 = 0

function selectCommand(a1)
    -- Line: 841
    -- upvalues: u362 (ref), closeMenu (ref), showSubtitle (val), LocalPlayer (val), LarpRemote (val), u118 (ref)
    local Name, v1, v2
    local v3 = os.clock()

    if v3 - u362 < 3 then
        closeMenu()
        return
    end

    if a1.dynamic then
        local dynamic = a1.dynamic
        local reloadRemaining = nil

        if dynamic == "reload" then
            reloadRemaining = shared.reloadRemaining
        elseif dynamic == "repair" then
            reloadRemaining = shared.repairRemaining
        end

        v1 = if type(reloadRemaining) ~= "number" or not (reloadRemaining > 0.5) then
            0
        else
            math.max(0, (math.ceil(reloadRemaining)))

        if not (v1 <= 0) or not a1.doneDisplay then
            showSubtitle(LocalPlayer, a1.display:gsub("{sec}", (tostring(v1))), a1.urgent, a1.danger, true, nil, false)
            LarpRemote:FireServer(a1.display, a1.urgent, a1.danger, nil, v1)
        else
            showSubtitle(LocalPlayer, a1.doneDisplay, a1.urgent, a1.danger, true, nil, false)
            LarpRemote:FireServer(a1.doneDisplay, a1.urgent, a1.danger, nil)
        end

        u362 = v3
        closeMenu()

        return
    end

    v1 = false

    if a1.display ~= nil then
        v1 = a1.display:find("{target}", 1, true) ~= nil
    end

    if not v1 then
        v2 = v1 and u118 or nil
        Name = v2 and v2.Name or nil

        showSubtitle(LocalPlayer, a1.display, a1.urgent, a1.danger, true, v2, false)
        LarpRemote:FireServer(a1.display, a1.urgent, a1.danger, Name)

        u362 = v3
        closeMenu()

        return
    end

    if u118 ~= nil and u118.Parent ~= nil then
        local v4 = u118

        if not v4 then
            v2 = false
        elseif v4 ~= LocalPlayer then
            local Team = LocalPlayer.Team
            local Team_2 = v4.Team
            v2 = false

            if Team ~= nil then
                v2 = false

                if Team_2 ~= nil then
                    v2 = Team ~= Team_2
                end
            end
        else
            v2 = false
        end

        if not v2 then
            v2 = v1 and u118 or nil
            Name = v2 and v2.Name or nil

            showSubtitle(LocalPlayer, a1.display, a1.urgent, a1.danger, true, v2, false)
            LarpRemote:FireServer(a1.display, a1.urgent, a1.danger, Name)

            u362 = v3
            closeMenu()
        end
    end
end

local function hasVehicle() -- Line: 882; upvalues: Workspace (val), LocalPlayer (val)
    local Vehicles = Workspace:FindFirstChild("Vehicles")
    local v1 = false

    if Vehicles ~= nil then
        v1 = Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name) ~= nil
    end

    return v1
end

local function openMenu()
    -- Line: 887
    -- upvalues: Workspace (val), LocalPlayer (val), u115 (ref), u120 (ref), Parent (val), TouchEnabled (val)
    -- upvalues: setCombatButtonsHidden (val), buildCategoryPanel (ref)
    local Vehicles = Workspace:FindFirstChild("Vehicles")
    local v1 = false

    if Vehicles ~= nil then
        v1 = Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name) ~= nil
    end

    if not v1 then
        return
    end

    u115 = true
    shared.quickChatOpen = true

    pcall(function() -- Line: 894; upvalues: u120 (upval), Parent (upval)
        u120 = Parent.DisplayOrder
        Parent.DisplayOrder = 100
    end)

    if TouchEnabled then
        setCombatButtonsHidden(true)
    end

    buildCategoryPanel()
end

function closeMenu()
    -- Line: 905
    -- upvalues: u115 (ref), u120 (ref), Parent (val), u116 (ref), u117 (ref), u119 (ref), TouchEnabled (val)
    -- upvalues: u139 (ref), StarterGui (val)
    u115 = false
    shared.quickChatOpen = false

    if u120 ~= nil then
        pcall(function() -- Line: 909; upvalues: Parent (upval), u120 (upval)
            Parent.DisplayOrder = u120
        end)

        u120 = nil
    end

    u116 = nil
    u117 = nil

    if u119 then
        u119:Destroy()

        u119 = nil
    end

    if TouchEnabled then
        for k, v in pairs(u139) do
            if k.Parent then
                k.Visible = v
            end
        end

        u139 = {}
    end

    if TouchEnabled then
        pcall(function() -- Line: 922; upvalues: StarterGui (upval)
            StarterGui:SetCore("ChatActive", false)
        end)
    end
end

Workspace.Vehicles.ChildRemoved:Connect(function(a1)
    -- Line: 928
    -- upvalues: u115 (ref), LocalPlayer (val), closeMenu (ref)
    if u115 and a1.Name == "Chassis" .. LocalPlayer.Name then
        closeMenu()
    end
end)

local function toggleQuickChat() -- Line: 934; upvalues: u115 (ref), closeMenu (ref), openMenu (ref)
    if u115 then
        closeMenu()
        return
    end

    openMenu()
end

_G.togglequickchat = toggleQuickChat

onSpawn.OnClientEvent:Connect(function() -- Line: 944; upvalues: toggleQuickChat (val)
    _G.togglequickchat = toggleQuickChat
    shared.quickChatOpen = false
end)

local u398 = {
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
    -- Line: 951
    -- upvalues: u115 (ref), u116 (ref), buildCategoryPanel (ref), closeMenu (ref), u398 (val), Commands (val)
    -- upvalues: selectCategory (ref), u117 (ref), selectCommand (ref)
    if a2 or not u115 then
        return
    end

    if a1.KeyCode ~= Enum.KeyCode.Escape and a1.KeyCode ~= Enum.KeyCode.Zero then
        local v1 = u398[a1.KeyCode.Name]

        if not v1 then
            return
        end

        if not u116 then
            if not Commands[v1] then
                return
            end

            selectCategory(Commands[v1])

            return
        end

        local v2 = u117 and u117[v1]

        if v2 then
            selectCommand(v2)
        end

        return
    end

    if u116 then
        buildCategoryPanel()
        return
    end

    closeMenu()
end)