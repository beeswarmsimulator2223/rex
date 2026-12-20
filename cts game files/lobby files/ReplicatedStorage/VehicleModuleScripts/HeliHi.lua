-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi
-- Decompile time: 136.37 ms

local u0 = {}
u0.__index = u0
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u26 = Players.LocalPlayer:WaitForChild("PlayerGui")
local CC = require((game:GetService("ReplicatedStorage")):WaitForChild("CC"))
local Fuselage = require(script.Fuselage)
local Rotors = require(script.Rotors)
local Tail = require(script.Tail)
local Transmission = require(script.Transmission)
local CoolingSystem = require(script.CoolingSystem)
local Engine = require(script.Engine)
local FuelTanks = require(script.FuelTanks)
local Avionics = require(script.Avionics)
local Sound = require(script.Sound)
local HoverMode = require(script.HoverMode)
local HeliInput = require(script.HeliInput)
local Lighting = require(script.Lighting)
local LandingGear = require(((ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("HeliControls")):WaitForChild("LandingGear"))
local EffectHandler = require(script.EffectHandler)
u0.helimodulesstr = require(ReplicatedStorage:WaitForChild("helimodules"))

local function clamp(a1, a2, a3) -- Line: 33
    return (math.max(a2, (math.min(a3, a1))))
end

function u0.Start(a1, a2)
    -- Line: 37
    -- upvalues: CC (val), u0 (val), HeliInput (val), ReplicatedStorage (val), Fuselage (val), Rotors (val), Tail (val)
    -- upvalues: Transmission (val), CoolingSystem (val), Engine (val), FuelTanks (val), Avionics (val), Sound (val)
    -- upvalues: Lighting (val), LandingGear (val), EffectHandler (val), HoverMode (val), u26 (val), RunService (val)
    -- upvalues: UserInputService (val)
    CC:TerminateDirConnections("controllers")

    if u0.mouseController then
        pcall(function() -- Line: 41; upvalues: u0 (upval)
            u0.mouseController:Stop()
        end)

        u0.mouseController = nil
    end

    shared.gunnerSightActive = false
    u0.heliInput = HeliInput.new()
    u0.helimodulesactual = {}
    u0.rotorhinges = {}
    u0.transparencyParts = {}
    u0._hotStarted = nil
    u0.fadeParts = {}
    u0.tailFadeParts = {}
    u0.rotorMeshParts = {}
    u0.tailRotorParts = {}
    local u1759 = {}
    local v1 = {}
    local rotor_rep = ReplicatedStorage:FindFirstChild("rotor_rep")
    local Config = a2:FindFirstChild("Config")

    if not Config then
        warn("Config folder not found in helicopter model")
        return
    end

    local Config_2 = Config:FindFirstChild("Config")

    if not Config_2 then
        warn("Config module not found in Config folder")
        return
    end

    local u1783 = require(Config_2)
    local v2 = Config:FindFirstChild("Profiles")

    if v2 then
        local v3 = require(v2)

        if v3.DRAG_CURVE then
            u1783.DRAG_CURVE = v3.DRAG_CURVE
        end
    end

    if a2:WaitForChild("forces") then
        for k, v in pairs(a2.forces:GetChildren()) do
            u1759[v.Name] = v
        end
    end

    if a2:WaitForChild("vis") then
        for k2, i in pairs(a2.vis:GetChildren()) do
            v1[i.Name] = i
        end
    end

    for k3, j in pairs(a2.Parent:GetDescendants()) do
        if j:IsA("BasePart") then
            if table.find(u0.helimodulesstr, j.Name) then
                if not u0.helimodulesactual[j.Name] then
                    u0.helimodulesactual[j.Name] = {}
                end

                table.insert(u0.helimodulesactual[j.Name], j)
            end

            if j:GetAttribute("changetransparency") then
                table.insert(u0.transparencyParts, j)
            end

            if j.Name == "RotorFade" then
                table.insert(u0.fadeParts, j)
            end

            if j.Name == "TailRotorFade" then
                table.insert(u0.tailFadeParts, j)
            end

            if j.Name == "RotorMesh" then
                table.insert(u0.rotorMeshParts, j)
            end

            if j.Name == "TailRotor" then
                table.insert(u0.tailRotorParts, j)
            end
        end

        if j.Name == "RotorHinge" and j:IsA("HingeConstraint") then
            table.insert(u0.rotorhinges, j)
        end
    end

    task.wait()

    local u147 = require(ReplicatedStorage:WaitForChild("atmos"))
    local u150 = u1783.STUDS_PER_METER or 3.57
    local SERVICE_CEILING_M = u1783.SERVICE_CEILING_M
    local u153 = u1783.AMBIENT_TEMP_C_DEFAULT or 15

    local function getAirDensity(a1) -- Line: 141; upvalues: u147 (val), u150 (val), u153 (val)
        return u147.sigma((a1 or 0) / u150, u153)
    end

    local function getCeilingFade(a1)
        -- Line: 145
        -- upvalues: u147 (val), u150 (val), SERVICE_CEILING_M (val), u153 (val)
        return u147.ceilingfade((a1 or 0) / u150, SERVICE_CEILING_M, u153)
    end

    local u163 = Fuselage.new(a2, u1783, u0.helimodulesactual)
    local u170 = Rotors.new(a2, u1783, u0.helimodulesactual)
    local u179 = Tail.new(a2, u1783, u1759, u0.helimodulesactual)
    local u185 = Transmission.new(u1783, u0.helimodulesactual)
    local u191 = CoolingSystem.new(u1783, u0.helimodulesactual)
    local u197 = Engine.new(u1783, u0.helimodulesactual)
    local u204 = FuelTanks.new(a2, u1783, u0.helimodulesactual)
    local u211 = Avionics.new(a2, u1783, u0.helimodulesactual)
    local u218 = Sound.new(a2, u1783, u0.helimodulesactual)
    local u225 = Lighting.new(a2, u1783, u0.helimodulesactual)
    local u232 = LandingGear.new(a2, u1783, u0.helimodulesactual)
    local u239 = EffectHandler.new(a2, u1783, u0.helimodulesactual)
    local u244 = HoverMode.new(u1783, u211)
    shared.heliHoverMode = 0
    local PlaneHi = game.ReplicatedStorage:WaitForChild("PlaneHi")
    local u261 = require(PlaneHi:WaitForChild("Turbulence")).new(u1783)
    local u270 = require(PlaneHi:WaitForChild("WindRegions")).new(u1783)
    local u279 = math.sqrt((u1783.DISK_AREA or 130) / 3.141592653589793) * 0.7
        * (u1783.STUDS_PER_METER or 3.57)
    local u283 = 12 * (u1783.STUDS_PER_METER or 3.57)
    local HeliCameraShake = require(game.ReplicatedStorage:WaitForChild("VehicleModuleScripts").HeliHi.HeliCameraShake)
    u0.cameraShake = HeliCameraShake.new()
    local InteriorMuffle = require(game.ReplicatedStorage:WaitForChild("VehicleModuleScripts").HeliHi.InteriorMuffle)
    u0.interiorMuffle = InteriorMuffle.new()
    local u310 = {
        inGroundEffect = false,
        inTranslationalLift = false,
        autorotating = false,
        verticalSpeed = 0,
        cyclicPitch = 0,
        inVRS = false,
        hoverKeyPressed = false,
    }
    local Crashed = (game:GetService("ReplicatedStorage")):WaitForChild("Crashed")
    local u320 = false
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "HeliFlightDisplay"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Enabled = false
    ScreenGui.Parent = u26
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(0, 320, 0, 250)
    Frame.Position = UDim2.new(0, 10, 1, -260)
    Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    Frame.BackgroundTransparency = 0.3
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Size = UDim2.new(1, 0, 0.125, 0)
    TextLabel.Position = UDim2.new(0, 0, 0, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Text = "RTR RPM: 0"
    TextLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
    TextLabel.TextSize = 16
    TextLabel.Font = Enum.Font.GothamBold
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Parent = Frame
    local TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.Size = UDim2.new(1, 0, 0.125, 0)
    TextLabel_2.Position = UDim2.new(0, 0, 0.125, 0)
    TextLabel_2.BackgroundTransparency = 1
    TextLabel_2.Text = "ENG RPM: 0"
    TextLabel_2.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextLabel_2.TextSize = 16
    TextLabel_2.Font = Enum.Font.GothamBold
    TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel_2.Parent = Frame
    local TextLabel_3 = Instance.new("TextLabel")
    TextLabel_3.Size = UDim2.new(1, 0, 0.125, 0)
    TextLabel_3.Position = UDim2.new(0, 0, 0.25, 0)
    TextLabel_3.BackgroundTransparency = 1
    TextLabel_3.Text = "Collective: 0%"
    TextLabel_3.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextLabel_3.TextSize = 16
    TextLabel_3.Font = Enum.Font.GothamBold
    TextLabel_3.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel_3.Parent = Frame
    local TextLabel_4 = Instance.new("TextLabel")
    TextLabel_4.Size = UDim2.new(1, 0, 0.125, 0)
    TextLabel_4.Position = UDim2.new(0, 0, 0.375, 0)
    TextLabel_4.BackgroundTransparency = 1
    TextLabel_4.Text = "Fuel: 0 KG"
    TextLabel_4.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextLabel_4.TextSize = 16
    TextLabel_4.Font = Enum.Font.GothamBold
    TextLabel_4.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel_4.Parent = Frame
    local TextLabel_5 = Instance.new("TextLabel")
    TextLabel_5.Size = UDim2.new(1, 0, 0.125, 0)
    TextLabel_5.Position = UDim2.new(0, 0, 0.5, 0)
    TextLabel_5.BackgroundTransparency = 1
    TextLabel_5.Text = "ENG TEMP: 0°C"
    TextLabel_5.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextLabel_5.TextSize = 16
    TextLabel_5.Font = Enum.Font.GothamBold
    TextLabel_5.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel_5.Parent = Frame
    local TextLabel_6 = Instance.new("TextLabel")
    TextLabel_6.Size = UDim2.new(1, 0, 0.125, 0)
    TextLabel_6.Position = UDim2.new(0, 0, 0.625, 0)
    TextLabel_6.BackgroundTransparency = 1
    TextLabel_6.Text = "Speed: 0 kts | VS: 0 m/s"
    TextLabel_6.TextColor3 = Color3.fromRGB(200, 200, 200)
    TextLabel_6.TextSize = 14
    TextLabel_6.Font = Enum.Font.Gotham
    TextLabel_6.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel_6.Parent = Frame
    local TextLabel_7 = Instance.new("TextLabel")
    TextLabel_7.Size = UDim2.new(1, 0, 0.125, 0)
    TextLabel_7.Position = UDim2.new(0, 0, 0.75, 0)
    TextLabel_7.BackgroundTransparency = 1
    TextLabel_7.Text = "Status: Ready"
    TextLabel_7.TextColor3 = Color3.fromRGB(200, 200, 200)
    TextLabel_7.TextSize = 14
    TextLabel_7.Font = Enum.Font.Gotham
    TextLabel_7.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel_7.Parent = Frame
    local TextLabel_8 = Instance.new("TextLabel")
    TextLabel_8.Size = UDim2.new(1, 0, 0.125, 0)
    TextLabel_8.Position = UDim2.new(0, 0, 0.875, 0)
    TextLabel_8.BackgroundTransparency = 1
    TextLabel_8.Text = "Lights: OFF"
    TextLabel_8.TextColor3 = Color3.fromRGB(100, 100, 100)
    TextLabel_8.TextSize = 14
    TextLabel_8.Font = Enum.Font.Gotham
    TextLabel_8.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel_8.Parent = Frame
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingLeft = UDim.new(0, 10)
    UIPadding.Parent = Frame
    local cam = a2.Parent:FindFirstChild("cam", true)
    local v4 = {
        Default = game.ReplicatedStorage:WaitForChild("VehicleModuleScripts").HeliHi.MouseYayHeli,
    }
    local v5 = require(v4.Default or v4.Default)
    local v6 = u0
    local new = v5.new
    local v7 = {
        aircraft = a2,
        cameraSmoothSpeed = u1783.CAMERA_SMOOTH_SPEED,
        mouseSensitivity = u1783.MOUSE_SENSITIVITY,
        cameraOffset = u1783.CAMERA_OFFSET,
        input = u0.heliInput,
        avionics = u211,
        camPart = cam,
        firstPersonKey = u1783.FIRST_PERSON_KEY,
        firstPersonFOV = u1783.FIRST_PERSON_FOV,
        normalFOV = u1783.NORMAL_FOV,
        zoomFOV = u1783.ZOOM_FOV,
        zoomSpeed = u1783.ZOOM_SPEED,
        cockpitViewFOV = u1783.COCKPIT_VIEW_FOV,
        autoLevelStrength = u1783.AUTO_LEVEL_STRENGTH,
        CONFIG = u1783,
        hoverMode = u244,
    }
    v6.mouseController = new(v7)

    u0.mouseController:Start()

    if u0.mouseController.SetCameraShake then
        u0.mouseController:SetCameraShake(u0.cameraShake)
    end

    local _crosshairGui = u0.mouseController._crosshairGui

    if _crosshairGui then
        local u620 = Instance.new("Frame")
        u620.Name = "Readouts"
        u620.AnchorPoint = Vector2.new(1, 0.5)
        u620.Position = UDim2.new(1, -20, 0.5, 0)
        u620.Size = UDim2.new(0, 150, 0, 0)
        u620.AutomaticSize = Enum.AutomaticSize.Y
        u620.BackgroundTransparency = 1
        u620.Parent = _crosshairGui
        v4 = Instance.new("UIListLayout")
        v4.FillDirection = Enum.FillDirection.Vertical
        v4.SortOrder = Enum.SortOrder.LayoutOrder
        v4.Padding = UDim.new(0, 4)
        v4.Parent = u620
        local u650 = {}
        local u651 = {}

        local function mkReadout(a1, a2) -- Line: 350; upvalues: u620 (val), u650 (val), u651 (val)
            local Frame = Instance.new("Frame")
            Frame.BackgroundTransparency = 1
            Frame.Size = UDim2.new(1, 0, 0, 22)
            Frame.LayoutOrder = a1
            Frame.Parent = u620

            table.insert(u650, Frame)

            local function mkText(a1, a2) -- Line: 358; upvalues: u651 (upval), Frame (val)
                local TextLabel = Instance.new("TextLabel")
                TextLabel.BackgroundTransparency = 1
                TextLabel.Size = UDim2.new(1, 0, 1, 0)
                TextLabel.Font = a1 and Enum.Font.GothamBold or Enum.Font.Gotham
                TextLabel.TextScaled = true
                local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
                UITextSizeConstraint.MaxTextSize = 16

                UITextSizeConstraint:SetAttribute("base", 16)

                UITextSizeConstraint.Parent = TextLabel
                table.insert(u651, UITextSizeConstraint)

                TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                TextLabel.TextStrokeTransparency = 0.8
                TextLabel.TextXAlignment = a2
                TextLabel.Text = ""
                TextLabel.Parent = Frame

                return TextLabel
            end

            mkText(false, Enum.TextXAlignment.Left).Text = a2

            return (mkText(true, Enum.TextXAlignment.Right))
        end

        u0.heliReadouts = {
            frame = u620,
            layout = v4,
            rows = u650,
            textConstraints = u651,
            sideLeft = _crosshairGui:FindFirstChild("RollSideLeft"),
            rtr = mkReadout(1, "RTR RPM:"),
            eng = mkReadout(2, "ENG RPM:"),
            col = mkReadout(3, "Collective:"),
            fuel = mkReadout(4, "Fuel:"),
            temp = mkReadout(5, "ENG TEMP:"),
        }
        local Frame_2 = Instance.new("Frame")
        Frame_2.Name = "SpeedTape"
        Frame_2.AnchorPoint = Vector2.new(1, 0.5)
        Frame_2.BackgroundTransparency = 1
        Frame_2.Size = UDim2.new(0, 36, 0, 260)
        Frame_2.Position = UDim2.new(0, 0, 0.5, 0)
        Frame_2.ClipsDescendants = false
        Frame_2.Parent = _crosshairGui
        v4 = Instance.new("Frame")
        v4.Name = "Scroll"
        v4.BackgroundTransparency = 1
        v4.BorderSizePixel = 0
        v4.Size = UDim2.fromScale(1, 1)
        v4.ClipsDescendants = true
        v4.Parent = Frame_2
        local Frame_3 = Instance.new("Frame")
        Frame_3.Name = "Spine"
        Frame_3.AnchorPoint = Vector2.new(1, 0.5)
        Frame_3.Position = UDim2.new(1, 0, 0.5, 0)
        Frame_3.Size = UDim2.new(0, 1, 1, 0)
        Frame_3.BorderSizePixel = 0
        Frame_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Frame_3.BackgroundTransparency = 0.5
        Frame_3.Parent = v4
        local Frame_4 = Instance.new("Frame")
        Frame_4.Name = "Ticks"
        Frame_4.BackgroundTransparency = 1
        Frame_4.Size = UDim2.fromScale(1, 1)
        Frame_4.Parent = v4
        local Frame_5 = Instance.new("Frame")
        Frame_5.Name = "Overlay"
        Frame_5.BackgroundTransparency = 1
        Frame_5.Size = UDim2.fromScale(1, 1)
        Frame_5.Parent = Frame_2
        local TextLabel_9 = Instance.new("TextLabel")
        TextLabel_9.Name = "Current"
        TextLabel_9.AnchorPoint = Vector2.new(1, 0.5)
        TextLabel_9.Position = UDim2.new(1, -4, 0.5, 0)
        TextLabel_9.Size = UDim2.new(0, 54, 0, 26)
        TextLabel_9.BackgroundTransparency = 1
        TextLabel_9.Font = Enum.Font.GothamBold
        TextLabel_9.TextScaled = true
        TextLabel_9.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel_9.TextStrokeTransparency = 0.6
        TextLabel_9.TextXAlignment = Enum.TextXAlignment.Right
        TextLabel_9.Text = "0"
        local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
        UITextSizeConstraint.MaxTextSize = 20

        UITextSizeConstraint:SetAttribute("base", 20)

        UITextSizeConstraint.Parent = TextLabel_9
        table.insert(u651, UITextSizeConstraint)

        TextLabel_9.Parent = Frame_5
        local TextLabel_10 = Instance.new("TextLabel")
        TextLabel_10.Name = "BottomUnit"
        TextLabel_10.AnchorPoint = Vector2.new(0.5, 0)
        TextLabel_10.Position = UDim2.new(0.5, 0, 1, 4)
        TextLabel_10.Size = UDim2.new(1, 0, 0, 18)
        TextLabel_10.BackgroundTransparency = 1
        TextLabel_10.Font = Enum.Font.GothamBold
        TextLabel_10.TextScaled = true
        TextLabel_10.TextColor3 = Color3.fromRGB(180, 180, 180)
        TextLabel_10.TextStrokeTransparency = 0.5
        TextLabel_10.TextXAlignment = Enum.TextXAlignment.Center
        TextLabel_10.Text = "km/h"
        local v8 = Instance.new("UITextSizeConstraint")
        v8.MaxTextSize = 16

        v8:SetAttribute("base", 16)

        v8.Parent = TextLabel_10
        table.insert(u651, v8)

        TextLabel_10.Parent = Frame_2
        v8 = Instance.new("Frame")
        v8.Name = "OverspeedFill"
        v8.AnchorPoint = Vector2.new(0, 1)
        v8.BorderSizePixel = 0
        v8.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
        v8.BackgroundTransparency = 0.1
        v8.Size = UDim2.new(1, 0, 0, 2000)
        v8.Visible = false
        v8.ClipsDescendants = true
        v8.Parent = v4
        local TextLabel_11 = Instance.new("TextLabel")
        TextLabel_11.Name = "OverspeedLabel"
        TextLabel_11.AnchorPoint = Vector2.new(0.5, 0.5)
        TextLabel_11.Position = UDim2.new(0.5, 0, 0.5, 0)
        TextLabel_11.Size = UDim2.fromScale(1, 1)
        TextLabel_11.BackgroundTransparency = 1
        TextLabel_11.Font = Enum.Font.GothamBold
        TextLabel_11.TextScaled = true
        TextLabel_11.TextColor3 = Color3.fromRGB(255, 50, 50)
        TextLabel_11.TextStrokeTransparency = 0.5
        TextLabel_11.TextXAlignment = Enum.TextXAlignment.Center
        TextLabel_11.Text = "OVERSPEED"
        TextLabel_11.Rotation = 90
        TextLabel_11.Parent = v8
        u0.heliReadouts.tape = Frame_2
        u0.heliReadouts.tapeScroll = v4
        u0.heliReadouts.tapeTicks = Frame_4
        u0.heliReadouts.tapeCurrent = TextLabel_9
        u0.heliReadouts.tapeBottomUnit = TextLabel_10
        u0.heliReadouts.tapeOverspeed = v8
        u0.heliReadouts.tapeTickPool = {}
        local Frame_6 = Instance.new("Frame")
        Frame_6.Name = "AltitudeTape"
        Frame_6.AnchorPoint = Vector2.new(0, 0.5)
        Frame_6.BackgroundTransparency = 1
        Frame_6.Size = UDim2.new(0, 36, 0, 260)
        Frame_6.Position = UDim2.new(0, 0, 0.5, 0)
        Frame_6.ClipsDescendants = false
        Frame_6.Parent = _crosshairGui
        local v9 = Instance.new("Frame")
        v9.Name = "Scroll"
        v9.BackgroundTransparency = 1
        v9.BorderSizePixel = 0
        v9.Size = UDim2.fromScale(1, 1)
        v9.ClipsDescendants = true
        v9.Parent = Frame_6
        local v10 = Instance.new("Frame")
        v10.Name = "Spine"
        v10.AnchorPoint = Vector2.new(0, 0.5)
        v10.Position = UDim2.new(0, 0, 0.5, 0)
        v10.Size = UDim2.new(0, 1, 1, 0)
        v10.BorderSizePixel = 0
        v10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        v10.BackgroundTransparency = 0.5
        v10.Parent = v9
        v10 = Instance.new("Frame")
        v10.Name = "Trend"
        v10.AnchorPoint = Vector2.new(0, 0)
        v10.BorderSizePixel = 0
        v10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        v10.BackgroundTransparency = 0.7
        v10.Position = UDim2.new(0, 0, 0.5, 0)
        v10.Size = UDim2.new(1, 0, 0, 0)
        v10.Parent = v9
        v8 = Instance.new("Frame")
        v8.Name = "Ticks"
        v8.BackgroundTransparency = 1
        v8.Size = UDim2.fromScale(1, 1)
        v8.Parent = v9
        local v11 = Instance.new("Frame")
        v11.Name = "FloorLine"
        v11.AnchorPoint = Vector2.new(0, 0)
        v11.BorderSizePixel = 0
        v11.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
        v11.BackgroundTransparency = 0.1
        v11.Size = UDim2.new(1, 0, 0, 2000)
        v11.Visible = false
        v11.ClipsDescendants = true
        v11.Parent = v9
        v7 = Instance.new("TextLabel")
        v7.Name = "FloorLabel"
        v7.AnchorPoint = Vector2.new(0.5, 0.5)
        v7.Position = UDim2.new(0.5, 0, 0.5, 0)
        v7.Size = UDim2.fromScale(1, 1)
        v7.BackgroundTransparency = 1
        v7.Font = Enum.Font.GothamBold
        v7.TextScaled = true
        v7.TextColor3 = Color3.fromRGB(255, 200, 0)
        v7.TextStrokeTransparency = 0.5
        v7.TextXAlignment = Enum.TextXAlignment.Center
        v7.Text = "FLOOR"
        v7.Rotation = 90
        v7.Parent = v11
        v7 = Instance.new("Frame")
        v7.Name = "Overlay"
        v7.BackgroundTransparency = 1
        v7.Size = UDim2.fromScale(1, 1)
        v7.Parent = Frame_6
        v4 = Instance.new("TextLabel")
        v4.Name = "Current"
        v4.AnchorPoint = Vector2.new(0, 0.5)
        v4.Position = UDim2.new(0, 4, 0.5, 0)
        v4.Size = UDim2.new(0, 54, 0, 26)
        v4.BackgroundTransparency = 1
        v4.Font = Enum.Font.GothamBold
        v4.TextScaled = true
        v4.TextColor3 = Color3.fromRGB(255, 255, 255)
        v4.TextStrokeTransparency = 0.6
        v4.TextXAlignment = Enum.TextXAlignment.Left
        v4.Text = "0"
        local UITextSizeConstraint_2 = Instance.new("UITextSizeConstraint")
        UITextSizeConstraint_2.MaxTextSize = 20

        UITextSizeConstraint_2:SetAttribute("base", 20)

        UITextSizeConstraint_2.Parent = v4
        table.insert(u651, UITextSizeConstraint_2)

        v4.Parent = v7
        local TextLabel_12 = Instance.new("TextLabel")
        TextLabel_12.Name = "Radar"
        TextLabel_12.AnchorPoint = Vector2.new(0.5, 0)
        TextLabel_12.Position = UDim2.new(0.5, 0, 1, 4)
        TextLabel_12.Size = UDim2.new(1, 0, 0, 18)
        TextLabel_12.BackgroundTransparency = 1
        TextLabel_12.Font = Enum.Font.GothamBold
        TextLabel_12.TextScaled = true
        TextLabel_12.TextColor3 = Color3.fromRGB(180, 180, 180)
        TextLabel_12.TextStrokeTransparency = 0.5
        TextLabel_12.TextXAlignment = Enum.TextXAlignment.Center
        TextLabel_12.Visible = false
        v7 = Instance.new("UITextSizeConstraint")
        v7.MaxTextSize = 16

        v7:SetAttribute("base", 16)

        v7.Parent = TextLabel_12
        table.insert(u651, v7)

        TextLabel_12.Parent = Frame_6
        u0.heliReadouts.altTape = Frame_6
        u0.heliReadouts.altScroll = v9
        u0.heliReadouts.altTicks = v8
        u0.heliReadouts.altCurrent = v4
        u0.heliReadouts.altTrend = v10
        u0.heliReadouts.altRadar = TextLabel_12
        u0.heliReadouts.altFloorLine = v11
        u0.heliReadouts.altTickPool = {}
        u0.heliReadouts.sideRight = _crosshairGui:FindFirstChild("RollSideRight")
        local TextLabel_13 = Instance.new("TextLabel")
        TextLabel_13.Name = "HoverState"
        TextLabel_13.AnchorPoint = Vector2.new(0.5, 0)
        TextLabel_13.Position = UDim2.new(0.5, 0, 0.3, 55)
        TextLabel_13.Size = UDim2.new(0, 200, 0, 32)
        TextLabel_13.BackgroundTransparency = 1
        TextLabel_13.Font = Enum.Font.GothamBold
        TextLabel_13.TextSize = 24
        TextLabel_13.TextColor3 = Color3.fromRGB(0, 255, 0)
        TextLabel_13.TextStrokeTransparency = 0.5
        TextLabel_13.Text = ""
        TextLabel_13.Visible = false
        TextLabel_13.Parent = _crosshairGui
        u0.heliReadouts.hoverLabel = TextLabel_13
    end

    local u1228 = RaycastParams.new()
    u1228.FilterType = Enum.RaycastFilterType.Include
    v6 = {}
    local Map = workspace:FindFirstChild("Map")

    if Map then
        table.insert(v6, Map)
    end

    local DestructibleObjects = workspace:FindFirstChild("DestructibleObjects")

    if DestructibleObjects then
        table.insert(v6, DestructibleObjects)
    end

    u1228.FilterDescendantsInstances = v6
    local EngineOn = a2.Parent:WaitForChild("EngineOn")

    ;(EngineOn:GetPropertyChangedSignal("Value")):Connect(function()
        -- Line: 657
        -- upvalues: EngineOn (val), u204 (val), u197 (val)
        if EngineOn.Value and u204:HasFuel() then
            u197:SetOn(true)
            return
        end

        u197:SetOn(false)
    end)

    if not EngineOn.Value or not u204:HasFuel() then
        u197:SetOn(false)
    else
        u197:SetOn(true)
    end

    local HotStart = a2.Parent:FindFirstChild("HotStart")

    local function applyHotStart(a1)
        -- Line: 673
        -- upvalues: u0 (upval), HotStart (val), u204 (val), EngineOn (val), u197 (val), u170 (val), u1783 (val)
        -- upvalues: a2 (val), a2 (val)
        if u0._hotStarted then
            return
        end

        if HotStart and HotStart:IsA("BoolValue") and HotStart.Value and u204:HasFuel() then
            u0._hotStarted = true
            EngineOn.Value = true

            u197:SetOn(true)

            u197.engineRPM = u197.maxEngineRPM
            u197.rotorEngaged = true
            u197.temperature = u197.idleTemp
            u170.rpm = u1783.ROTOR_MAX_RPM

            if u0.mouseController and u0.mouseController.SetCollective then
                u0.mouseController:SetCollective(0.5)
            end

            task.spawn(function() -- Line: 687; upvalues: a1 (val), a2 (upval), u1783 (upval), a2 (upval)
                local v1

                if not a1 then
                    return
                end

                repeat
                    task.wait()
                until a2 and not a2.Anchored

                local v2 = 30 * u1783.STUDS_PER_METER

                for i = 1, 120 do
                    if not a2 or not a2.Parent or a2.Anchored then
                        break
                    end

                    a2.AssemblyLinearVelocity = a2.CFrame.LookVector * v2
                    task.wait()

                    v1 = math.abs((a2.CFrame:VectorToObjectSpace(a2.AssemblyLinearVelocity)).Z)

                    if v2 * 0.5 <= v1 then
                        break
                    end
                end
            end)
        end
    end

    if HotStart then
        local u1320 = RaycastParams.new()
        u1320.CollisionGroup = "2MAP"
        u1320.IgnoreWater = false
        u1320.FilterDescendantsInstances = {a2.Parent}
        u1320.FilterType = Enum.RaycastFilterType.Exclude

        local function airborneNow() -- Line: 710; upvalues: a2 (val), u1320 (val)
            local v1
            local v2 = workspace:Raycast(a2.Position, Vector3.new(-0, -5000, -0), u1320)

            if not v2 or not v2.Position then
                v1 = false
            else
                v1 = true

                if not (15 <= (v2.Position - a2.Position).Magnitude) then
                    v1 = false
                end
            end

            return v1
        end

        if HotStart.Value then
            applyHotStart(true)
        end

        if not u0._hotStarted then
            task.spawn(function()
                -- Line: 720
                -- upvalues: u0 (upval), a2 (val), u1320 (val), HotStart (val), applyHotStart (val)
                local v1, v2
                local v3 = os.clock() + 2

                while os.clock() < v3 do
                    if u0._hotStarted then
                        break
                    end

                    v2 = workspace:Raycast(a2.Position, Vector3.new(-0, -5000, -0), u1320)

                    if not v2 or not v2.Position then
                        v1 = false
                    else
                        v1 = true

                        if not (15 <= (v2.Position - a2.Position).Magnitude) then
                            v1 = false
                        end
                    end

                    if v1 then
                        HotStart.Value = true
                        applyHotStart(false)

                        return
                    end

                    task.wait(0.1)
                end
            end)
        end
    end

    CC:NewConnection(
        "controllers",
        "heli",
        RunService.PreSimulation:Connect(function(a1)
            -- Line: 734
            -- upvalues: a2 (val), u0 (upval), u1759 (val), a2 (val), u163 (val), u320 (ref), u197 (val), EngineOn (val)
            -- upvalues: u232 (val), u239 (val), Crashed (val), u283 (val), u261 (val), u279 (val), u270 (val)
            -- upvalues: u147 (val), u150 (val), u153 (val), SERVICE_CEILING_M (val), u310 (val), u1783 (val)
            -- upvalues: u244 (val), u211 (val), u204 (val), u191 (val), u170 (val), u185 (val), u179 (val)
            -- upvalues: TextLabel (val), TextLabel_2 (val), TextLabel_3 (val), TextLabel_4 (val), TextLabel_5 (val)
            -- upvalues: TextLabel_6 (val), TextLabel_7 (val), u218 (val), rotor_rep (val), u225 (val)
            -- upvalues: TextLabel_8 (val), u1228 (val)
            local v1

            if a2 and a2.Parent and not a2.Parent:GetAttribute("Dead") then
                local v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15
                u0._forcesKilled = nil

                if u163:IsCriticallyDamaged() and not u320 then
                    u320 = true
                    u197:SetOn(false)

                    EngineOn.Value = false
                    u232:Destroy()
                    u239:TriggerImpactExplosion()
                    Crashed:Fire()

                    for k, v in pairs(u1759) do
                        if v:IsA("VectorForce") then
                            v.Force = Vector3.new(0, 0, 0)
                        elseif v:IsA("Torque") then
                            v.Torque = Vector3.new(0, 0, 0)
                        end
                    end
                end

                if u320 then
                    local Mass = u163:GetMass()
                    v10 = u163:CalculateDrag((a2.CFrame:VectorToObjectSpace(a2.AssemblyLinearVelocity)))
                    v4 = a2:FindFirstChild("DragForce")

                    if v4 then
                        v4.Force = v10 * Mass
                    end

                    return
                end

                local Mass_2 = u163:GetMass()
                local CFrame_2 = a2.CFrame
                local AssemblyLinearVelocity_2 = a2.AssemblyLinearVelocity
                local v16 = CFrame_2:VectorToObjectSpace(AssemblyLinearVelocity_2)
                local GlobalWind = workspace.GlobalWind
                local Y = a2.Position.Y
                local RALT = a2.Parent:FindFirstChild("RALT", true)
                local WorldPosition = RALT and RALT.WorldPosition or a2.Position
                local v17 = RaycastParams.new()
                v17.ExcludeInstances = {a2.Parent}
                v17.RespectCanCollide = true
                local v18 = workspace:Raycast(WorldPosition, Vector3.new(0, -1000, 0), v17)
                v17 = v18 and WorldPosition.Y - v18.Position.Y or 1000
                v18 = math.max((AssemblyLinearVelocity_2 - GlobalWind).Magnitude, u283)
                local v19, v20 = u261:Sample(a2.Position, CFrame_2.RightVector, GlobalWind, v17, v18, u279)
                _, v2 = u261:Sample(a2.Position, CFrame_2.LookVector, GlobalWind, v17, v18, u279)
                local v21, v22 = u270:Sample(a2.Position, CFrame_2.RightVector, CFrame_2.UpVector, u279, v18)
                _, v3 = u270:Sample(a2.Position, CFrame_2.LookVector, CFrame_2.UpVector, u279, v18)
                local v23 = math.clamp(v20 + v22, -0.12, 0.12)
                v22 = math.clamp(v2 + v3, -0.12, 0.12)
                v21 = CFrame_2:VectorToObjectSpace(AssemblyLinearVelocity_2 - (GlobalWind + v19 + v21))
                v3 = math.abs(v21.Z)
                v2 = u147.sigma((Y or 0) / u150, u153)
                local ceilingfade = u147.ceilingfade
                u310.verticalSpeed = a2.AssemblyLinearVelocity.Y / u1783.STUDS_PER_METER

                if not u244:IsEnabled() then
                    u211:SetCollective((u0.mouseController:GetCollective()))
                else
                    local collective = u0.heliInput:GetAxes().collective
                    v5 = collective < 0

                    u244:UpdateVerticalCommand(collective > 0, v5, a1)

                    v20 = u244:CalculateCollective(Y, u310.verticalSpeed, a1)

                    if not v20 then
                        u211:SetCollective((u0.mouseController:GetCollective()))
                    else
                        u211:SetCollective(v20)
                    end
                end

                u204:Update(a1)
                u191:Update(a1)

                v18 = u204:HasFuel()

                if not v18 and u197:IsRunning() then
                    warn("OUT OF FUEL (LEAK) - ENGINE SHUTDOWN")
                    u197:SetOn(false)

                    EngineOn.Value = false
                end

                if u197:IsRunning()
                    and v18
                    and not (u204:ConsumeFuel(u1783.FUEL_BURN_RATE * math.max(0.3, (u197:GetEngineRPM()) / u197.maxEngineRPM) * a1)) then
                    warn("OUT OF FUEL (CONSUMPTION) - ENGINE SHUTDOWN")
                    u197:SetOn(false)

                    EngineOn.Value = false
                end

                v10 = u191:GetCoolingEfficiency()
                local v24 = u197:Update(u170:GetRPM(), v18, a1, v10)
                local Y_2 = a2.CFrame:VectorToObjectSpace(a2.AssemblyLinearVelocity).Y
                u310.autorotating = Y_2 < u1783.AUTOROT_ENTRY_SPEED
                v10 = u170:GetETLFactor(v3)
                local v25 = u185:UpdateRPM(u170:GetRPM(), v24, u211:GetCollective(), Y_2, u310.autorotating, a1, v10)

                u170:SetRPM(v25)

                for k2, i in pairs(u0.rotorhinges) do
                    v6 = math.rad(v25 * 6)
                    v7 = if not i:GetAttribute("invert") then 1 else -1
                    i.AngularVelocity = v6 * v7
                end

                u204:Refuel(a1, not (u197:IsRunning()))

                local ControlInput = u0.mouseController:GetControlInput(a1)
                local X = ControlInput.X
                local Y_3 = ControlInput.Y
                local Z_2 = ControlInput.Z
                local v26 = a2.AssemblyLinearVelocity.Magnitude / u1783.STUDS_PER_METER
                    * u1783.METERS_PER_SECOND_TO_KNOTS

                if v26 > 10 then
                    v25 = math.clamp(v26 / 100, 0, 1) * 0.6
                    Y_3 = Y_3 * (1 - v25)
                    X = X * (1 - v25 * 0.7)
                    Z_2 = Z_2 * (1 - v25 * 0.5)
                end

                local IdleRPM = u185:GetIdleRPM()
                v5 = IdleRPM > 0 and math.max(0, (math.min(1, (u170:GetRPM()) / IdleRPM)))
                    or 0
                v26 = a2.CFrame:VectorToObjectSpace(a2.AssemblyAngularVelocity)
                local v27 = X
                v24 = Z_2
                local IsGrounded = u232 and u232.IsGrounded and u232:IsGrounded()

                if IsGrounded and u244:IsEnabled() then
                    u244:_disable()
                    u211:SetCollective(0)

                    if u0.mouseController and u0.mouseController.SetCollective then
                        u0.mouseController:SetCollective(0)
                    end
                end

                local v28 = IsGrounded and (u211:GetCollective()) < 0.2

                if v28 then
                    v24 = 0
                end

                local v29 = u170:IsDestroyed()
                u163:SetRotorsDestroyed(v29)

                if v29 then
                    v27 = 0
                    v24 = 0
                end

                u310.cyclicPitch = u211:ApplyCyclicControl(v27, v24, Mass_2, v26, v5, u1759)
                v27 = Y_3

                if v28 then
                    v27 = 0
                end

                shared.heliYawInput = Y_3
                shared.heliHoverMode = u244:GetMode()
                v24 = 0
                local v30 = u1783.TORQUE_REACTION_STRENGTH or 0.15

                if v30 ~= 0 and u197:IsRunning() and not u310.autorotating and not IsGrounded then
                    v7 = math.clamp(1 - (v3 / u1783.STUDS_PER_METER / 25) ^ 2, 0, 1)
                    v24 = -v30 * u211:GetCollective() * v5 * v5 * v7
                end

                u179:ApplyYawControl(v27, Mass_2, v26, v5, v24)

                local Collective_5 = u211:GetCollective()
                local GRAVITY = u1783.GRAVITY
                local cyclicPitch = u310.cyclicPitch
                v6, v7, v8, v9 = u170:CalculateThrust(Collective_5, Mass_2, GRAVITY, v2 * ceilingfade((Y or 0) / u150, SERVICE_CEILING_M, u153), v3, v17, v21, cyclicPitch, a1)
                v30 = v21.Magnitude / u1783.STUDS_PER_METER
                v27 = math.atan2(v21.X, (math.abs(v21.Z)))
                v24 = math.clamp(v30 / 20, 0, 1)
                local v31 = -v27 * v30 * 0.01 * v24

                if u1759.yaw then
                    u1759.yaw.Torque = u1759.yaw.Torque
                        + Vector3.new(0, 1, 0) * v31 * Mass_2
                end

                v30 = workspace:GetAttribute("wind_steady_studs")

                if typeof(v30) == "Vector3" and not v28 then
                    v27 = (CFrame_2:VectorToObjectSpace(GlobalWind + v19 - v30))
                        / u1783.STUDS_PER_METER
                    v24 = math.clamp(v5, 0, 1) * 0.05
                    v31 = math.clamp(v27.Z / 8, -1, 1) * v24
                    v10 = math.clamp(-v27.X / 8, -1, 1) * v24

                    if u1759.pitch then
                        u1759.pitch.Torque = u1759.pitch.Torque
                            + Vector3.new(1, 0, 0) * v31 * Mass_2
                    end

                    if u1759.roll then
                        u1759.roll.Torque = u1759.roll.Torque
                            + Vector3.new(0, 0, 1) * v10 * Mass_2
                    end
                end

                if not v28 and not v29 then
                    v30 = math.clamp(v5, 0, 1) * 0.8 * Mass_2

                    if u1759.roll then
                        u1759.roll.Torque = u1759.roll.Torque
                            + Vector3.new(0, 0, 1) * (-v23 * v30)
                    end

                    if u1759.pitch then
                        u1759.pitch.Torque = u1759.pitch.Torque
                            + Vector3.new(1, 0, 0) * (-v22 * v30)
                    end
                end

                v28 = u1783.DISSYM_ROLL_STRENGTH or 1

                if v28 ~= 0 and not v29 and u1759.roll then
                    local speed = u1783.DRAG_CURVE
                        and #u1783.DRAG_CURVE > 0
                            and u1783.DRAG_CURVE[#u1783.DRAG_CURVE].speed
                        or u1783.VNE_KTS or 108
                    v22 = v3 / u1783.STUDS_PER_METER * u1783.METERS_PER_SECOND_TO_KNOTS

                    if speed < v22 then
                        local v32 = v28 * math.min((v22 - speed) / 10, 2) * v5
                        v19 = u211:GetMoI()
                        v4 = u1783.CYCLIC_INERTIA_ROLL or 1
                        u1759.roll.Torque = u1759.roll.Torque
                            + Vector3.new(0, 0, 1) * v32 * (u1783.CYCLIC_AUTHORITY or 1.6)
                                * v19.roll
                                * 10
                                / v4
                    end
                end

                u170:UpdateVRSWarning(v9, a1)

                u310.inTranslationalLift = v7
                u310.inGroundEffect = v8
                u310.inVRS = v9
                v7 = (u163:CalculateDrag(v21))
                    + u170:CalculateDrag(v21, v6, v2, u310.autorotating)

                if u1759.lift then
                    local TiltedLiftDirection = u170:GetTiltedLiftDirection(u310.cyclicPitch)
                    u1759.lift.Force = TiltedLiftDirection * v6
                end

                v8 = a2:FindFirstChild("DragForce")

                if not v8 then
                    v8 = Instance.new("VectorForce")
                    v8.Name = "DragForce"
                    v8.RelativeTo = Enum.ActuatorRelativeTo.Attachment0
                    v8.ApplyAtCenterOfMass = true
                    v6 = a2:FindFirstChild("DragAttachment") or Instance.new("Attachment")
                    v6.Name = "DragAttachment"
                    v6.Parent = a2
                    v8.Attachment0 = v6
                    v8.Parent = a2
                end

                v8.Force = v7 * Mass_2
                v8 = u211:GetGUICapabilities()
                v7 = u170:GetRPM()

                if not v8.showRPM then
                    TextLabel.Text = "RPM: ---"
                    TextLabel.TextColor3 = Color3.fromRGB(100, 100, 100)
                    TextLabel_2.Text = "ENG RPM: ---"
                else
                    v29 = v7 > 274 and Color3.fromRGB(0, 255, 0)
                        or v7 > 205 and Color3.fromRGB(255, 255, 0)
                            or Color3.fromRGB(255, 0, 0)
                    TextLabel.Text = string.format("RTR RPM: %d", (math.floor(v7)))
                    TextLabel.TextColor3 = v29
                    TextLabel_2.Text = string.format("ENG RPM: %d", (math.floor((u197:GetEngineRPM()))))
                end

                if not v8.showCollective then
                    TextLabel_3.Text = "Collective: ---"
                else
                    TextLabel_3.Text = string.format("Collective: %d%%", (math.floor((u211:GetCollective()) * 100)))
                end

                if not v8.showFuel then
                    TextLabel_4.Text = "Fuel: ---"
                    TextLabel_4.TextColor3 = Color3.fromRGB(100, 100, 100)
                else
                    v28 = u204:GetFuelPercentage()
                    v5 = v28 > 30 and Color3.fromRGB(255, 255, 255)
                        or v28 > 15 and Color3.fromRGB(255, 255, 0)
                            or Color3.fromRGB(255, 0, 0)
                    v21 = u204:GetCurrentFuel()
                    v2 = (u197:GetEngineRPM()) / u197.maxEngineRPM
                    v1 = u197:IsRunning() and u1783.FUEL_BURN_RATE * math.max(0.3, v2) or 0
                    v2 = v1 > 0 and v21 / v1 or 0
                    TextLabel_4.Text = string.format("Fuel: %.1f KG (%.0f%%) | %d:%02d", v21, v28, math.floor(v2 / 60), (math.floor(v2 % 60)))
                    TextLabel_4.TextColor3 = v5
                end

                if not v8.showTemp then
                    TextLabel_5.Text = "ENG TEMP: ---"
                    TextLabel_5.TextColor3 = Color3.fromRGB(100, 100, 100)
                else
                    local Temperature = u197:GetTemperature()
                    v12 = Temperature <= 650 and Color3.fromRGB(0, 255, 0)
                        or Temperature <= 750 and Color3.fromRGB(255, 255, 0)
                            or Color3.fromRGB(255, 0, 0)
                    TextLabel_5.Text = string.format("ENG TEMP: %.0f°C", Temperature)
                    TextLabel_5.TextColor3 = v12
                end

                if not v8.showSpeed then
                    TextLabel_6.Text = "Speed: --- | VS: ---"
                else
                    TextLabel_6.Text = string.format("Speed: %.0f kts | VS: %+.1f m/s", v3 / u1783.STUDS_PER_METER * u1783.METERS_PER_SECOND_TO_KNOTS, u310.verticalSpeed)
                end

                v8 = {}

                if u244:IsEnabled() then
                    table.insert(v8, if not u244:IsAutoHover() then "ALT HOLD" else "AUTO HOVER")
                end

                if u310.autorotating then
                    table.insert(v8, "AUTOROTATION")
                end

                if u310.inVRS then
                    table.insert(v8, "VRS")
                end

                if u310.inGroundEffect then
                    table.insert(v8, "GND EFFECT")
                end

                if u310.inTranslationalLift then
                    table.insert(v8, "ETL")
                end

                if u197:IsOverheating() then
                    table.insert(v8, "OVERHEAT")
                end

                if #v8 == 0 then
                    table.insert(v8, "Normal Flight")
                end

                TextLabel_7.Text = table.concat(v8, " | ")
                u218:Update(u170:GetRPM(), u197:GetEngineRPM(), u197.maxEngineRPM, u211:GetCollective(), u310.verticalSpeed, v3, v26, Y_3, v16, a1)

                v8 = math.max(0, (math.min(1, v7 / u1783.ROTOR_MAX_RPM)))
                v7 = v8 * 0.55

                for k3, j in pairs(u0.transparencyParts) do
                    j.Transparency = v7
                end

                v7 = u170:IsDestroyed()
                v26 = if not v7 then 1 - v8 * 0.98 else 1

                for k4, k5 in pairs(u0.fadeParts) do
                    k5.Transparency = v26
                end

                for k6, n in pairs(u0.tailFadeParts) do
                    n.Transparency = v26
                end

                if not u0.lastupd or 3 <= tick() - u0.lastupd then
                    u0.lastupd = tick()

                    if rotor_rep then
                        rotor_rep:FireServer(u0.rotorMeshParts, u0.tailRotorParts, u0.fadeParts, u0.tailFadeParts, v26, v8, v7, u170.last_set)
                    end
                end

                if not v7 then
                    for k7, m in pairs(u0.rotorMeshParts) do
                        m.Transparency = v8
                    end

                    for k8, i5 in pairs(u0.tailRotorParts) do
                        i5.Transparency = v8
                    end
                end

                v8 = u197:IsRunning()
                u225:Update(a1, v8, u211:GetCollective(), (u197:GetEngineRPM()))
                u239:Update(a1, v8, u197:GetTemperature(), u170:GetRPM(), v17)

                v8 = {}

                if u225:IsNavLightsEnabled() then
                    table.insert(v8, "NAV")
                end

                if u225:IsStrobesEnabled() then
                    table.insert(v8, "STROBE")
                end

                if u225:IsLandingLightsEnabled() then
                    table.insert(v8, "LAND")
                end

                if not (#v8 > 0) then
                    TextLabel_8.Text = "Lights: OFF"
                    TextLabel_8.TextColor3 = Color3.fromRGB(100, 100, 100)
                else
                    TextLabel_8.Text = "Lights: " .. table.concat(v8, " | ")
                    TextLabel_8.TextColor3 = Color3.fromRGB(100, 200, 255)
                end

                local heliReadouts = u0.heliReadouts

                if heliReadouts and heliReadouts.frame then
                    local v33, v34, v35, v36, v37
                    heliReadouts.frame.Visible = _G.freecam ~= false
                    local CurrentCamera = workspace.CurrentCamera
                    local Y_4 = CurrentCamera and CurrentCamera.ViewportSize.Y or 1080
                    v7 = (Y_4 * 0.5 + 540) / 1080

                    if heliReadouts.lastVpY ~= Y_4 then
                        local new_3
                        heliReadouts.lastVpY = Y_4
                        heliReadouts.frame.Size = UDim2.new(0, math.round(150 * v7), 0, 0)
                        heliReadouts.layout.Padding = UDim.new(0, (math.round(4 * v7)))

                        for i6, i7 in heliReadouts.rows do
                            new_3 = UDim2.new
                            v34 = 22 * v7
                            i7.Size = new_3(1, 0, 0, (math.round(v34)))
                        end

                        v12 = nil
                        v13 = nil

                        for i8, i9 in heliReadouts.textConstraints, v12, v13 do
                            v33 = (i9:GetAttribute("base") or 16) * v7
                            i9.MaxTextSize = math.round(v33)
                        end

                        v11 = math.round(36 * v7)
                        v12 = math.round(260 * v7)

                        if heliReadouts.tape then
                            heliReadouts.tape.Size = UDim2.new(0, v11, 0, v12)
                        end

                        if heliReadouts.altTape then
                            heliReadouts.altTape.Size = UDim2.new(0, v11, 0, v12)
                        end
                    end

                    v26 = -math.round(20 * v7)

                    if 0.5 < (math.abs(heliReadouts.frame.Position.X.Offset - v26)) then
                        heliReadouts.frame.Position = UDim2.new(1, v26, 0.5, 0)
                    end

                    v26 = u170:GetRPM()
                    v17 = u204:GetFuelPercentage()
                    v11 = u197:GetTemperature()
                    v12 = u197:GetEngineRPM()
                    v13 = v12 / u197.maxEngineRPM
                    v14 = u197:IsRunning() and u1783.FUEL_BURN_RATE * math.max(0.3, v13)
                        or 0
                    v13 = v14 > 0 and u204:GetCurrentFuel() / v14 or 0
                    v14 = v3 / u1783.STUDS_PER_METER
                    local v38 = a2.Parent and a2.Parent.Name or a2.Name
                    v38 = string.find(v38, "daliyangelo200152", 1, true) ~= nil and v14 * 2.23693629
                        or v14 * 3.6
                    v14 = if not v15 then "km/h" else "mph"
                    v33 = workspace:Raycast(a2.Position, Vector3.new(0, -8000, 0), u1228)
                    local v39 = v33
                        and (a2.Position.Y - v33.Position.Y) / u1783.STUDS_PER_METER
                        or nil
                    v33 = a2.Position.Y / u1783.STUDS_PER_METER
                    heliReadouts.rtr.Text = string.format("%d", (math.floor(v26)))
                    local v40 = heliReadouts.rtr
                    local v41 = v26 > 274 and Color3.fromRGB(0, 255, 0)
                        or v26 > 205 and Color3.fromRGB(255, 255, 0)
                            or Color3.fromRGB(255, 0, 0)
                    v40.TextColor3 = v41
                    heliReadouts.eng.Text = string.format("%d", (math.floor(v12)))
                    heliReadouts.col.Text = string.format("%d%%", (math.floor((u211:GetCollective()) * 100)))
                    heliReadouts.fuel.Text = string.format("%d%% | %d:%02d", math.floor(v17), math.floor(v13 / 60), (math.floor(v13 % 60)))
                    v40 = heliReadouts.fuel
                    v41 = v17 > 30 and Color3.fromRGB(255, 255, 255)
                        or v17 > 15 and Color3.fromRGB(255, 255, 0)
                            or Color3.fromRGB(255, 0, 0)
                    v40.TextColor3 = v41
                    heliReadouts.temp.Text = string.format("%.0f°C", v11)
                    v40 = heliReadouts.temp
                    v41 = v11 <= 650 and Color3.fromRGB(0, 255, 0)
                        or v11 <= 750 and Color3.fromRGB(255, 255, 0)
                            or Color3.fromRGB(255, 0, 0)
                    v40.TextColor3 = v41

                    if heliReadouts.hoverLabel then
                        if not u244:IsEnabled() then
                            heliReadouts.hoverLabel.Visible = false
                        else
                            heliReadouts.hoverLabel.Text = if not u244:IsAutoHover() then
                                "ALT HOLD"
                            else
                                "AUTO HOVER"
                            heliReadouts.hoverLabel.Visible = true
                        end
                    end

                    if heliReadouts.tape and heliReadouts.tapeTicks then
                        heliReadouts.tape.Visible = heliReadouts.frame.Visible
                        v12 = (heliReadouts.sideLeft
                            and heliReadouts.sideLeft.AbsolutePosition.X
                            or 260)
                            - math.round(16 * v7)

                        if 0.5 < (math.abs(heliReadouts.tape.Position.X.Offset - v12)) then
                            heliReadouts.tape.Position = UDim2.new(0, v12, 0.5, 0)
                        end

                        heliReadouts.tapeCurrent.Text = tostring((math.floor(v38 + 0.5)))

                        if heliReadouts.tapeBottomUnit then
                            heliReadouts.tapeBottomUnit.Text = v14
                        end

                        v13 = heliReadouts.tapeScroll
                            and heliReadouts.tapeScroll.AbsoluteSize.Y
                            or heliReadouts.tape.AbsoluteSize.Y

                        if v13 > 0 then
                            local v42
                            v12 = v13 / 90
                            v26 = (u1783.DRAG_CURVE
                                and #u1783.DRAG_CURVE > 0
                                    and u1783.DRAG_CURVE[#u1783.DRAG_CURVE].speed
                                or u1783.VNE_KTS or 108)
                                / u1783.METERS_PER_SECOND_TO_KNOTS
                            v11 = v15 and v26 * 2.23693629 or v26 * 3.6
                            v26 = math.floor((v38 - 45) / 10) * 10
                            v17 = math.ceil((v38 + 45) / 10) * 10
                            v40 = heliReadouts.tapeTickPool
                            v41 = 0

                            for i10 = v26, v17, 10 do
                                if i10 > 0 then
                                    v41 = v41 + 1
                                    v36 = v40[v41]

                                    if not v36 then
                                        v36 = Instance.new("Frame")
                                        v36.BorderSizePixel = 0
                                        v36.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        v36.AnchorPoint = Vector2.new(1, 0.5)
                                        v37 = Instance.new("TextLabel")
                                        v37.Name = "Label"
                                        v37.AnchorPoint = Vector2.new(1, 0.5)
                                        v37.Position = UDim2.new(0, -6, 0.5, 0)
                                        v37.Size = UDim2.new(0, 40, 0, 18)
                                        v37.BackgroundTransparency = 1
                                        v37.Font = Enum.Font.GothamBold
                                        v37.TextScaled = true
                                        v37.TextColor3 = Color3.fromRGB(255, 255, 255)
                                        v37.TextStrokeTransparency = 0.5
                                        v37.TextXAlignment = Enum.TextXAlignment.Right
                                        v42 = Instance.new("UITextSizeConstraint")
                                        v42.MaxTextSize = 16
                                        v42.Parent = v37
                                        v37.Parent = v36
                                        v36.Parent = heliReadouts.tapeTicks
                                        v40[v41] = v36
                                    end

                                    v36.Size = UDim2.new(0, if not (i10 % 20 == 0) then 7 else 14, 0, 2)
                                    v36.BackgroundTransparency = if not v37 then 0.65 else 0.3
                                    v36.Position = UDim2.new(1, -1, 0.5, (math.round((v38 - i10) * v12)))
                                    v42 = v36:FindFirstChild("Label")

                                    if v42 then
                                        v42.Text = v37 and tostring(i10) or ""
                                        v42.Visible = v37
                                    end

                                    v36.Visible = true
                                end
                            end

                            v35 = v41 + 1
                            v34 = #v40

                            for i11 = v35, v34 do
                                v40[i11].Visible = false
                            end

                            if heliReadouts.tapeOverspeed then
                                v41 = (v38 - v11) * v12
                                heliReadouts.tapeOverspeed.Position = UDim2.new(0, 0, 0.5, (math.round(v41)))
                                heliReadouts.tapeOverspeed.Visible = true
                            end
                        end
                    end

                    if heliReadouts.altTape and heliReadouts.altTicks then
                        heliReadouts.altTape.Visible = heliReadouts.frame.Visible

                        if heliReadouts.sideRight
                            and 1 < heliReadouts.sideRight.AbsolutePosition.X then
                            v15 = heliReadouts.sideRight
                            v38 = v15.AbsolutePosition.X + v15.AbsoluteSize.X
                                + math.round(12 * v7)

                            if 0.5
                                < (math.abs(heliReadouts.altTape.Position.X.Offset - v38)) then
                                heliReadouts.altTape.Position = UDim2.new(0, v38, 0.5, 0)
                            end
                        end

                        v14 = math.floor(v33 + 0.5)
                        v40 = heliReadouts.altCurrent
                        v41 = not (v14 == 0) and string.format("%d", v14) or ""
                        v40.Text = v41

                        if heliReadouts.altRadar then
                            if not v39 or not (v39 <= 50) then
                                heliReadouts.altRadar.Visible = false
                            else
                                heliReadouts.altRadar.Visible = true
                                heliReadouts.altRadar.Text = string.format("R %dm", (math.floor(v39)))
                            end
                        end

                        v14 = u310.verticalSpeed or 0
                        v40 = heliReadouts.altScroll and heliReadouts.altScroll.AbsoluteSize.Y
                            or heliReadouts.altTape.AbsoluteSize.Y

                        if v40 > 0 then
                            local v43, v44, v45, v46, v47
                            v41 = v40 / 90
                            v34 = math.floor((v33 - 45) / 10) * 10
                            local v48 = math.ceil((v33 + 45) / 10) * 10
                            v35 = heliReadouts.altTickPool
                            v36 = 0

                            for i12 = v34, v48, 10 do
                                v36 = v36 + 1
                                v43 = v35[v36]

                                if not v43 then
                                    v43 = Instance.new("Frame")
                                    v43.BorderSizePixel = 0
                                    v43.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                    v43.AnchorPoint = Vector2.new(0, 0.5)
                                    v44 = Instance.new("TextLabel")
                                    v44.Name = "Label"
                                    v44.AnchorPoint = Vector2.new(0, 0.5)
                                    v44.Position = UDim2.new(0, 6, 0.5, 0)
                                    v44.Size = UDim2.new(0, 40, 0, 18)
                                    v44.BackgroundTransparency = 1
                                    v44.Font = Enum.Font.GothamBold
                                    v44.TextScaled = true
                                    v44.TextColor3 = Color3.fromRGB(255, 255, 255)
                                    v44.TextStrokeTransparency = 0.5
                                    v44.TextXAlignment = Enum.TextXAlignment.Left
                                    v45 = Instance.new("UITextSizeConstraint")
                                    v45.MaxTextSize = 16
                                    v45.Parent = v44
                                    v44.Parent = v43
                                    v43.Parent = heliReadouts.altTicks
                                    v35[v36] = v43
                                end

                                v43.Size = UDim2.new(0, if not (i12 % 20 == 0) then 7 else 14, 0, 2)
                                v46 = v39

                                if v46 then
                                    v46 = false

                                    if v39 <= 50 then
                                        v46 = i12 < v33 - v39
                                    end
                                end

                                v43.BackgroundTransparency = if not v46 then if not v44 then 0.4 else 0 else 1
                                v43.Position = UDim2.new(0, 1, 0.5, (math.round((v33 - i12) * v41)))
                                v45 = v43:FindFirstChild("Label")

                                if v45 then
                                    v45.Text = v44 and not (i12 == 0) and tostring(i12) or ""
                                    v47 = v44

                                    if v47 then
                                        v47 = false

                                        if i12 ~= 0 then
                                            v47 = not v46
                                        end
                                    end

                                    v45.Visible = v47
                                end

                                v43.Visible = true
                            end

                            local v49 = v36 + 1
                            v37 = #v35

                            for i13 = v49, v37 do
                                v35[i13].Visible = false
                            end

                            if heliReadouts.altFloorLine then
                                if not v39 or not (v39 <= 50) then
                                    heliReadouts.altFloorLine.Visible = false
                                else
                                    v36 = v39 * v41
                                    heliReadouts.altFloorLine.Position = UDim2.new(0, 0, 0.5, (math.round(v36)))
                                    heliReadouts.altFloorLine.Visible = true
                                end
                            end

                            v48 = math.abs((math.clamp(v14 * 6, -45, 45))) * v41

                            if not ((math.abs(v14)) < 0.05) then
                                heliReadouts.altTrend.Visible = true

                                if not (v14 > 0) then
                                    heliReadouts.altTrend.AnchorPoint = Vector2.new(0, 0)
                                else
                                    heliReadouts.altTrend.AnchorPoint = Vector2.new(0, 1)
                                end

                                heliReadouts.altTrend.Position = UDim2.new(0, 0, 0.5, 0)
                                heliReadouts.altTrend.Size = UDim2.new(1, 0, 0, (math.round(v48)))
                            else
                                heliReadouts.altTrend.Visible = false
                            end
                        end
                    end
                end

                if u0.cameraShake then
                    v8 = u0.mouseController and u0.mouseController._isCockpitView == true
                    u0.cameraShake:SetFirstPerson(v8)

                    if u0.interiorMuffle then
                        u0.interiorMuffle:SetCockpit(v8)
                    end

                    u218:SetFirstPerson(v8)

                    v11 = v3 / u1783.STUDS_PER_METER * u1783.METERS_PER_SECOND_TO_KNOTS
                    v12 = if not u1783.DRAG_CURVE then
                        u1783.VNE_KTS or 108
                    else
                        if not (#u1783.DRAG_CURVE > 0) then
                            u1783.VNE_KTS or 108
                        else
                            u1783.DRAG_CURVE[#u1783.DRAG_CURVE].speed
                    v13 = u1783.VNE_RAMP_KTS or 20
                    v14 = 0

                    if v8 then
                        v14 = math.clamp((v11 - (v12 - v13)) / v13, 0, 1.6)
                    end

                    u0.cameraShake:UpdateVNE(v14)

                    v14 = math.clamp(v11 / math.max(v12, 1), 0, 1.4)
                    u0.cameraShake:UpdateHeadInertia(a2, a1)
                    u0.cameraShake:UpdateExternalSway(a2, a1, v14)

                    v14 = 0

                    if v8 and u197:IsRunning() and u197:IsRotorEngaged() then
                        v13 = (u197:GetEngineRPM()) / u197.maxEngineRPM

                        if v13 < 0.95 then
                            v14 = if not (v13 <= 0.7) then
                                math.max(0, 1 - (v13 - 0.7) / 0.25)
                            else
                                v13 / 0.7
                        end
                    end

                    v12 = 1 - u185:GetHealthPercent()

                    if v8 and u197:IsRunning() and u197:IsRotorEngaged() and v12 > 0 then
                        v14 = math.max(v14, v12 * 7.5)
                    end

                    v14 = v14 * (1 + v12 * 15)
                    u0.cameraShake:UpdateStartup(v14)

                    v15 = u310._lastLocalVelY or v16.Y
                    u310._lastLocalVelY = v15
                    v14 = (v16.Y - u310._lastLocalVelY) / math.max(a1, 0.0001)
                    u310._lastLocalVelY = v16.Y
                    u310._smoothedGLoad = (u310._smoothedGLoad or 0)
                        + (v14 / u1783.GRAVITY - (u310._smoothedGLoad or 0)) * 0.15

                    u0.cameraShake:UpdateInertia(u310._smoothedGLoad)
                    u0.cameraShake:UpdateVRS(if not u310.inVRS then 0 else 1)
                end

                return
            end

            if not u0._forcesKilled then
                u0._forcesKilled = true

                for k9, i14 in pairs(u1759) do
                    if i14:IsA("VectorForce") then
                        i14.Force = Vector3.new(0, 0, 0)
                    elseif i14:IsA("Torque") then
                        i14.Torque = Vector3.new(0, 0, 0)
                    end
                end

                v1 = a2 and a2:FindFirstChild("DragForce")

                if v1 then
                    v1.Force = Vector3.new(0, 0, 0)
                end

                for k10, i15 in pairs(u0.rotorhinges) do
                    i15.AngularVelocity = 0
                end
            end
        end),
        true
    )

    CC:NewConnection(
        "controllers",
        "helidebug",
        UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 1504; upvalues: ScreenGui (val)
            if a2 then
                return
            end

            if a1.KeyCode == Enum.KeyCode.F3 then
                ScreenGui.Enabled = not ScreenGui.Enabled
            end
        end),
        true
    )
end

return u0