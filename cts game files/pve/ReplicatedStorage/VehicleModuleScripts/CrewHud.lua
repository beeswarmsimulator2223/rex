-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.CrewHud
-- Decompile time: 14.15 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CrewRole = require(ReplicatedStorage.VehicleModuleScripts:WaitForChild("CrewRole"))
local u27 = {}
u27.__index = u27
local LocalPlayer = Players.LocalPlayer
local u34 = Color3.fromRGB(0, 0, 0)
local u39 = Color3.fromRGB(38, 92, 60)
local u44 = Color3.fromRGB(60, 60, 30)
local u49 = Color3.fromRGB(255, 255, 255)
local u50 = {tst = 0.8, uist = 0.25, uisTrans = 0.75}
u50.uisc = Color3.fromRGB(255, 255, 255)

local function theme() -- Line: 20; upvalues: ReplicatedStorage (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME.Value or Color3.fromRGB(189, 203, 255)
end

local function styleLabel(a1, a2, a3, a4, a5) -- Line: 25; upvalues: u50 (val), u49 (val)
    a1.BackgroundTransparency = 1
    a1.TextStrokeTransparency = u50.tst
    a1.TextColor3 = u49
    a1.BorderSizePixel = 0
    a1.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
    a1.TextScaled = true
    a1.Size = a2
    a1.AnchorPoint = a3
    a1.Position = a4
    a1.TextXAlignment = a5
    a1.TextYAlignment = Enum.TextYAlignment.Center
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Thickness = u50.uist
    UIStroke.Color = u50.uisc
    UIStroke.Transparency = u50.uisTrans
    UIStroke.Parent = a1

    return a1
end

local function keyText() -- Line: 45
    local v1 = rawget(_G, "getKeybind")

    if type(v1) == "function" then
        local success, err = pcall(v1, "crewswap")

        if success and err then
            return (tostring(err))
        end
    end

    return ""
end

function u27.attach(a1, a2, a3, a4)
    -- Line: 56
    -- upvalues: u27 (val), ReplicatedStorage (val), u34 (val), styleLabel (val), UserInputService (val)
    local v1
    local u7 = setmetatable(
        {},
        u27
    )
    u7.chassis = a2
    u7.remote = ReplicatedStorage:FindFirstChild("CrewEvent")
    u7.conns = {}
    u7.state = "idle"
    local ImageButton = Instance.new("ImageButton")

    if a3 then
        ImageButton = a3(ImageButton)
    end

    if a4 then
        ImageButton = a4(ImageButton)
    end

    ImageButton.SizeConstraint = Enum.SizeConstraint.RelativeYY
    ImageButton.Size = UDim2.new(0.9, 0, 0.9, 0)
    ImageButton.Name = "CrewSwap"
    ImageButton.BackgroundTransparency = 0.7
    ImageButton.BorderSizePixel = 0
    ImageButton.BackgroundColor3 = u34
    ImageButton.Image = "rbxassetid://4370346095"
    ImageButton.ImageTransparency = 1
    ImageButton.ClipsDescendants = false
    ImageButton.LayoutOrder = -1
    local v2 = Instance.new("UIStroke", ImageButton)
    v2.Thickness = 0
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    v2.Color = THEME and THEME.Value or Color3.fromRGB(189, 203, 255)
    v2 = Instance.new("ImageLabel", ImageButton)
    v2.BackgroundTransparency = 1
    v2.Position = UDim2.new(0.5, 0, 0.45, 0)
    v2.AnchorPoint = Vector2.new(0.5, 0.5)
    v2.Image = "rbxassetid://4370346095"
    v2.Size = UDim2.new(0.8, 0, 0.8, 0)
    v2.Rotation = 90
    v2.Name = "img"
    v2 = styleLabel(Instance.new("TextLabel", ImageButton), UDim2.new(1, 0, 0.28, 0), Vector2.new(0, 1), UDim2.new(0, 0, 1, 0), Enum.TextXAlignment.Left)
    v2.BackgroundTransparency = 0.4
    v2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    v2.RichText = true
    v2.Name = "key"
    v2.ZIndex = 3

    v2:SetAttribute("kbAction", "crewswap")

    local v3 = rawget(_G, "getKeybind")

    if type(v3) ~= "function" then
        v1 = ""
    else
        local success, err = pcall(v3, "crewswap")
        v1 = if not success then "" else if not err then "" else tostring(err)
    end

    v2.Text = v1

    if (UserInputService:GetLastInputType()) == Enum.UserInputType.Gamepad1 then
        ImageButton.Selectable = false
    end

    v1 = styleLabel(Instance.new("TextLabel", ImageButton), UDim2.new(1, 0, 0.2, 0), Vector2.new(1, 1), UDim2.new(1, 0, 1, 0), Enum.TextXAlignment.Center)
    v1.Name = "textshell"
    v1.Text = "Swap"
    ImageButton.Parent = a1
    u7.button = ImageButton
    u7.key = v2
    u7.txt = v1

    table.insert(
        u7.conns,
        (ImageButton.MouseButton1Click:Connect(function() -- Line: 114; upvalues: u7 (val)
            u7:press()
        end))
    )

    local __G_2 = _G

    function __G_2.crewswap() -- Line: 117; upvalues: u7 (val)
        u7:press()
    end

    shared.crewHud = u7

    return u7
end

function u27:alive() -- Line: 125
    local v1 = false

    if self.button ~= nil then
        v1 = false

        if self.button.Parent ~= nil then
            v1 = false

            if self.chassis.Parent ~= nil then
                v1 = not self.chassis:GetAttribute("Dead")
            end
        end
    end

    return v1
end

function u27:press() -- Line: 129
    if self:alive() and self.remote then
        if self.state == "offer" then
            self.remote:FireServer("swapaccept")
            return
        end

        if self.state == "sent" then
            self.remote:FireServer("swapcancel")
            return
        end

        self.remote:FireServer("swapreq")
    end
end

function u27:countdown(a2, a3) -- Line: 142
    self.gen = (self.gen or 0) + 1
    local gen = self.gen
    local u9 = os.clock() + a2

    task.spawn(function() -- Line: 146; upvalues: gen (val), self (val), u9 (val), a3 (val)
        local v1

        while gen == self.gen do
            if not self:alive() then
                break
            end

            v1 = math.ceil(u9 - (os.clock()))

            if v1 <= 0 then
                break
            end

            self.txt.Text = string.format("%s %d", a3, v1)
            task.wait(0.1)
        end

        if gen == self.gen then
            self:reset()
        end
    end)
end

function u27:reset() -- Line: 161; upvalues: TweenService (val), u34 (val)
    self.gen = (self.gen or 0) + 1
    self.state = "idle"

    if self.button and self.button.Parent then
        self.txt.Text = "Swap"
        TweenService:Create(
            self.button,
            TweenInfo.new(0.15),
            {BackgroundColor3 = u34}
        ):Play()
    end
end

function u27.onEvent(a1, a2, a3, a4) -- Line: 170; upvalues: TweenService (val), u39 (val), CrewRole (val), u44 (val)
    if not a1:alive() then
        return
    end

    if a2 == "swapoffer" then
        a1.state = "offer"
        TweenService:Create(
            a1.button,
            TweenInfo.new(0.15),
            {BackgroundColor3 = u39}
        ):Play()

        a1:countdown(tonumber(a3) or CrewRole.SWAP_TIMEOUT, "Accept")

        return
    end

    if a2 == "swapsent" then
        a1.state = "sent"
        TweenService:Create(
            a1.button,
            TweenInfo.new(0.15),
            {BackgroundColor3 = u44}
        ):Play()

        a1:countdown(tonumber(a3) or CrewRole.SWAP_TIMEOUT, "Sent")

        return
    end

    if a2 ~= "swapend" then
        if a2 == "repairreq" then
            a1:repairRequest(a3 == true, a4)
        end

        return
    end

    a1:reset()

    if a3 == "damaged" then
        a1:flash("Swap cancelled: crew was hit")
        return
    end

    if a3 ~= "expired" then
        return
    end

    a1:flash("Swap request expired")
end

function u27.flash(a1, a2) -- Line: 194; upvalues: ReplicatedStorage (val), LocalPlayer (val)
    return (pcall(function() -- Line: 195; upvalues: ReplicatedStorage (upval), LocalPlayer (upval), a2 (val)
        local Notification = require(ReplicatedStorage:WaitForChild("Notification"))
        local Notifications = LocalPlayer.PlayerGui:FindFirstChild("Notifications")
        local v1 = Notifications and Notifications:FindFirstChild("Notifications")

        if v1 then
            Notification.New(
                v1,
                a2,
                false,
                {TextColor3 = Color3.fromRGB(255, 190, 70)}
            )
        end
    end))
end

function u27.repairRequest(a1, a2, a3) -- Line: 206; upvalues: LocalPlayer (val)
    local ownNotif = LocalPlayer.PlayerGui:FindFirstChild("ownNotif")

    if not ownNotif then
        return
    end

    local CrewRepairLabel = ownNotif:FindFirstChild("CrewRepairLabel")

    if CrewRepairLabel then
        CrewRepairLabel:Destroy()
    end

    if not a2 then
        return
    end

    local Frame = Instance.new("Frame")
    Frame.Name = "CrewRepairLabel"
    Frame.BackgroundTransparency = 1
    Frame.Position = UDim2.new(0.5, 0, 0.7, 0)
    Frame.Size = UDim2.new(0.1, 0, 0.1, 0)
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.SizeConstraint = Enum.SizeConstraint.RelativeYY
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Position = UDim2.new(0.5, 0, 0, 0)
    ImageLabel.AnchorPoint = Vector2.new(0.5, 1)
    ImageLabel.Size = UDim2.new(0, 0, 0.3, 0)
    ImageLabel.Image = "rbxassetid://15419953087"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.AutomaticSize = Enum.AutomaticSize.X
    ImageLabel.ScaleType = Enum.ScaleType.Slice
    ImageLabel.SliceCenter = Rect.new(100, 100, 100, 100)
    ImageLabel.Parent = Frame
    local TextLabel = Instance.new("TextLabel")
    TextLabel.RichText = true
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextScaled = true
    TextLabel.Font = Enum.Font.Gotham
    TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextLabel.Text = " Gunner requested repairs, stop the vehicle and hold repair to assist "
    TextLabel.TextWrapped = false
    TextLabel.TextSize = workspace.CurrentCamera.ViewportSize.Y / 30
    TextLabel.Size = UDim2.new(0, 0, 1, 0)
    TextLabel.AutomaticSize = Enum.AutomaticSize.X
    TextLabel.Parent = ImageLabel
    Frame.Parent = ownNotif
end

function u27.notifyRepair(a1) -- Line: 250; upvalues: ReplicatedStorage (val), CrewRole (val)
    local CrewEvent = ReplicatedStorage:FindFirstChild("CrewEvent")

    if CrewEvent and CrewRole.isGunner() then
        CrewEvent:FireServer("repairreq", a1 == true)
    end
end

shared.crewRepairNotify = u27.notifyRepair

return u27