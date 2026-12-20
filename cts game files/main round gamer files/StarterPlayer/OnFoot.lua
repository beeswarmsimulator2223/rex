-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.OnFoot
-- Decompile time: 242.20 ms

local Attribute, PlayerGui, ask, battleStart, build, garageStart, makeRow, u231, u237, u238, v1
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local u11 = nil
local u12 = nil
local u13 = false
local u260 = {}

local function holdScreens(a1) -- Line: 21; upvalues: LocalPlayer (val), u260 (val); types: a1: boolean
    if not a1 then
        for i in u260 do
            if i.Parent then
                i.ResetOnSpawn = true
            end
        end

        table.clear(u260)

        return
    end

    for j, k in LocalPlayer:WaitForChild("PlayerGui"):GetChildren() do
        if k:IsA("LayerCollector") and k.ResetOnSpawn and not k.Name:match("^IK") then
            k.ResetOnSpawn = false
            u260[k] = true
        end
    end
end

local function smallMap() -- Line: 42; upvalues: u13 (ref), LocalPlayer (val)
    local restoremap = shared.restoremap

    if type(restoremap) == "function" and not u13 then
        u13 = true
        local _shared = shared

        function _shared.restoremap(...) -- Line: 46; upvalues: LocalPlayer (upval), restoremap (val)
            local Character = LocalPlayer.Character

            if Character and Character:GetAttribute("OnFoot") and _G.spectateMap then
                return _G.spectateMap(true)
            end

            return restoremap(...)
        end
    end

    if _G.spectateMap and not shared.mapdocked then
        _G.spectateMap(true)
    end
end

local BindableEvent = Instance.new("BindableEvent")

BindableEvent.Event:Connect(function() -- Line: 63; upvalues: ReplicatedStorage (val), LocalPlayer (val)
    local OnFoot = ReplicatedStorage:FindFirstChild("OnFoot")
    local Character = LocalPlayer.Character

    if OnFoot and Character and Character:GetAttribute("OnFoot") then
        pcall(OnFoot.InvokeServer, OnFoot, "reset")
    end
end)

local function setReset(a1) -- Line: 71
    task.spawn(function() -- Line: 72; upvalues: a1 (val)
        local StarterGui

        for i = 1, 8 do
            StarterGui = game:GetService("StarterGui")

            if pcall(StarterGui.SetCore, StarterGui, "ResetButtonCallback", a1) then
                return
            end

            game:GetService("RunService").Stepped:Wait()
        end
    end)
end

local function inVehicle() -- Line: 83; upvalues: LocalPlayer (val)
    local Vehicles = workspace:FindFirstChild("Vehicles")
    local v1 = false

    if Vehicles ~= nil then
        local Attribute = LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name
        v1 = Vehicles:FindFirstChild(Attribute) ~= nil
    end

    return v1
end

local function onCharacter(a1)
    -- Line: 88
    -- upvalues: u11 (ref), BindableEvent (val), smallMap (val), LocalPlayer (val), u12 (ref)
    if not a1:GetAttribute("OnFoot") then
        return
    end

    u11 = u11 or workspace.Gravity
    workspace.Gravity = 196.2
    local u11_2 = BindableEvent

    task.spawn(function() -- Line: 72; upvalues: u11_2 (val)
        local StarterGui

        for i = 1, 8 do
            StarterGui = game:GetService("StarterGui")

            if pcall(StarterGui.SetCore, StarterGui, "ResetButtonCallback", u11_2) then
                return
            end

            game:GetService("RunService").Stepped:Wait()
        end
    end)

    smallMap()

    local Humanoid = a1:WaitForChild("Humanoid", 10)
    local CurrentCamera = workspace.CurrentCamera

    if Humanoid and LocalPlayer.Character == a1 then
        u12 = u12 or CurrentCamera.CameraType
        CurrentCamera.CameraType = Enum.CameraType.Custom
        CurrentCamera.CameraSubject = Humanoid
    end
end

LocalPlayer.CharacterAdded:Connect(onCharacter)

if LocalPlayer.Character then
    task.spawn(onCharacter, LocalPlayer.Character)
end

;(LocalPlayer:GetAttributeChangedSignal("onfoot")):Connect(function()
    -- Line: 110
    -- upvalues: holdScreens (val), LocalPlayer (val)
    holdScreens(LocalPlayer:GetAttribute("onfoot") ~= nil)
end)

if LocalPlayer:GetAttribute("onfoot") then
    holdScreens(true)
end

LocalPlayer.CharacterRemoving:Connect(function(a1)
    -- Line: 117
    -- upvalues: LocalPlayer (val), u260 (val), u12 (ref), u11 (ref)
    if a1:GetAttribute("OnFoot") then
        if not LocalPlayer:GetAttribute("onfoot") then
            for i in u260 do
                if i.Parent then
                    i.ResetOnSpawn = true
                end
            end

            table.clear(u260)
        end

        local Vehicles = workspace:FindFirstChild("Vehicles")
        local v1 = false

        if Vehicles ~= nil then
            local Attribute = LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name
            v1 = Vehicles:FindFirstChild(Attribute) ~= nil
        end

        if not v1 then
            local spawn = task.spawn
            local u48 = true

            spawn(function() -- Line: 72; upvalues: u48 (val)
                local StarterGui

                for i = 1, 8 do
                    StarterGui = game:GetService("StarterGui")

                    if pcall(StarterGui.SetCore, StarterGui, "ResetButtonCallback", u48) then
                        return
                    end

                    game:GetService("RunService").Stepped:Wait()
                end
            end)
        end

        if u12 then
            workspace.CurrentCamera.CameraType = u12
            u12 = nil
        end

        if u11 then
            workspace.Gravity = u11
            u11 = nil
        end
    end
end)

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local u77 = {
    Enum.KeyCode.One,
    Enum.KeyCode.Two,
    Enum.KeyCode.Three,
    Enum.KeyCode.Four,
    Enum.KeyCode.Five,
}
local u86 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold)
local u87 = nil
local u88 = false
local u89 = nil

local function theme() -- Line: 154; upvalues: ReplicatedStorage (val)
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    return THEME and THEME:IsA("Color3Value") and THEME.Value
        or Color3.fromRGB(189, 203, 255)
end

local function icon(a1, a2) -- Line: 160; types: a1: userdata, a2: userdata
    local success, err = pcall(function() -- Line: 161; upvalues: a2 (val)
        local Archivable = a2.Archivable
        a2.Archivable = true
        local v1 = a2:Clone()
        a2.Archivable = Archivable

        return v1
    end)

    if success and err then
        local v1
        local v2 = a1

        for i, j in err:GetDescendants() do
            if j:IsA("BaseScript") or j:IsA("Sound") or j:IsA("ParticleEmitter") then
                j:Destroy()
            end
        end

        if not err:IsA("Model") then
            err.Parent = (Instance.new("Model"))
        end

        err:PivotTo((CFrame.new()))

        local BoundingBox, BoundingBox_2 = v1:GetBoundingBox()
        local v3 = Instance.new("Camera")
        v3.FieldOfView = 20
        v3.CFrame = CFrame.lookAt(BoundingBox.Position + Vector3.new(math.max(BoundingBox_2.Z, BoundingBox_2.Y) / 2 / 0.17632698070846498 * 1.08 + BoundingBox_2.X / 2, 0, 0), BoundingBox.Position)
        v3.Parent = v2
        v2.CurrentCamera = v3
        v1.Parent = v2
    end
end

local u97 = Font.fromId(11702779517, Enum.FontWeight.ExtraBold)

local function unit(a1) -- Line: 200; types: a1: string
    return "<font color=\"rgb(120,120,120)\">" .. a1 .. "</font>"
end

local function round(a1, a2) -- Line: 204; types: a1: number, a2: number?
    local v1 = 10 ^ (a2 or 0)
    return (tostring((math.floor(a1 * v1 + 0.5)) / v1))
end

local function statsOf(a1) -- Line: 210; upvalues: ReplicatedStorage (val); types: a1: userdata
    local GunBrick = a1:FindFirstChild("GunBrick", true)
    local Parent = GunBrick and GunBrick.Parent and GunBrick.Parent:FindFirstChild("Config")
    local Shells = Parent and Parent:FindFirstChild("Shells")
    local Folder = Shells and Shells:FindFirstChildWhichIsA("Folder")
    local v1 = {}

    if not Folder then
        local CharacterIK = ReplicatedStorage:FindFirstChild("CharacterIK")
        local success, err = pcall(require, CharacterIK and CharacterIK:FindFirstChild("Gun"))

        local function set(a1_2) -- Line: 271; upvalues: success (val), err (val), a1 (val)
            return success and err.setting(a1, a1_2) or nil
        end

        local function v2(a1_2, a2) -- Line: 274; upvalues: a1 (val)
            local Attribute = a1:GetAttribute(a1_2)
            return not (typeof(Attribute) ~= "number") and Attribute or a2
        end

        local v3 = {}
        local v4 = a1:GetAttribute("Caliber")
        local v5 = (math.floor((not (typeof(v4) ~= "number") and v4 or 7.62) * 100 + 0.5))
            / 100
        v3[1] = "Caliber: "
        v3[2] = tostring(v5) .. "<font color=\"rgb(120,120,120)\">mm</font>"

        table.insert(v1, v3)

        v3 = {}
        local Attribute_5 = a1:GetAttribute("Penetration")
        local v6 = not (typeof(Attribute_5) ~= "number") and Attribute_5 or 8
        v3[1] = "Penetration: "
        v3[2] = v6 .. "<font color=\"rgb(120,120,120)\">mm</font>"

        table.insert(v1, v3)

        if success then
            table.insert(
                v1,
                {
                    "Damage: ",
                    (tostring(success and err.setting(a1, "Damage") or nil)),
                }
            )

            table.insert(
                v1,
                {
                    "Fire Rate: ",
                    (success and err.setting(a1, "FireRate") or nil)
                        .. "<font color=\"rgb(120,120,120)\">rpm</font>",
                }
            )

            table.insert(
                v1,
                {
                    "Magazine: ",
                    (tostring(success and err.setting(a1, "Magazine") or nil)),
                }
            )

            table.insert(
                v1,
                {
                    "Range: ",
                    tostring((math.floor((success and err.setting(a1, "Range") or nil) / 3.57 * 1 + 0.5)) / 1)
                        .. "<font color=\"rgb(120,120,120)\">m</font>",
                }
            )

            table.insert(
                v1,
                {
                    "Reload: ",
                    (success and err.setting(a1, "ReloadTime") or nil)
                        .. "<font color=\"rgb(120,120,120)\">s</font>",
                }
            )

            table.insert(
                v1,
                {
                    "Mode: ",
                    (string.upper((tostring(success and err.setting(a1, "FireMode") or nil)))),
                }
            )
        end

        local Attribute_6 = a1:GetAttribute("SlotName") or a1.Name

        return Attribute_6, v1
    end

    local Attribute = Folder:GetAttribute("ShellName") or Folder.Name

    if Folder:GetAttribute("Tandem") == true then
        Attribute = Attribute .. " (Tandem)"
    end

    if Folder:GetAttribute("FuseRadius") then
        Attribute = Attribute .. (if Folder:GetAttribute("TopAttack") ~= true then " (PF)" else " (OTA)")
    end

    local Penetration = Folder:FindFirstChild("Penetration")
    local GunCaliber = Parent:FindFirstChild("GunCaliber")

    if GunCaliber then
        table.insert(
            v1,
            {
                "Caliber: ",
                tostring((math.floor(GunCaliber.Value * 100 + 0.5)) / 100)
                    .. "<font color=\"rgb(120,120,120)\">mm</font>",
            }
        )
    end

    if Penetration then
        table.insert(
            v1,
            {
                "Penetration: ",
                Penetration.Value .. "<font color=\"rgb(120,120,120)\">mm</font>",
            }
        )

        table.insert(
            v1,
            {
                "Pen@30°: ",
                tostring((math.floor(Penetration.Value * 0.8660254037844387 * 1 + 0.5)) / 1)
                    .. "<font color=\"rgb(120,120,120)\">mm</font>",
            }
        )

        table.insert(
            v1,
            {
                "Pen@60°: ",
                tostring((math.floor(Penetration.Value * 0.5000000000000001 * 1 + 0.5)) / 1)
                    .. "<font color=\"rgb(120,120,120)\">mm</font>",
            }
        )
    end

    local MaxRange = Folder:FindFirstChild("MaxRange")

    if MaxRange then
        table.insert(
            v1,
            {"Range: ", MaxRange.Value .. "<font color=\"rgb(120,120,120)\">km</font>"}
        )
    end

    local ShellSpeed = Folder:FindFirstChild("ShellSpeed")

    if ShellSpeed then
        table.insert(
            v1,
            {
                "Velocity: ",
                ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1)
                    .. "<font color=\"rgb(120,120,120)\">m/s</font>",
            }
        )
    end

    local ATGMType = Folder:FindFirstChild("ATGMType")
    local v7 = ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
    v7 = v7 and v7:FindFirstChild("ATGMTypes")
    local v8 = ATGMType and v7 and v7:FindFirstChild(ATGMType.Value)

    if v8 then
        table.insert(
            v1,
            {"Seeker: ", (tostring((v8:GetAttribute("SeekerType")) or "IR"))}
        )

        if GunBrick:GetAttribute("irlock") then
            local v9 = GunBrick:GetAttribute("WarmupTime")

            if typeof(v9) ~= "number" then
                v9 = v8:GetAttribute("WarmupTime") or 3
            end

            table.insert(
                v1,
                {
                    "Warm Up: ",
                    if not (v9 <= 0) then v9 .. "<font color=\"rgb(120,120,120)\">s</font>" else "Instant",
                }
            )
        end
    end

    if Folder:GetAttribute("FuseRadius") then
        table.insert(
            v1,
            {
                "Fuse Radius: ",
                (Folder:GetAttribute("FuseRadius")) .. "<font color=\"rgb(120,120,120)\">m</font>",
            }
        )
    end

    if Folder:GetAttribute("ArmDistance") then
        table.insert(
            v1,
            {
                "Arming Distance: ",
                (Folder:GetAttribute("ArmDistance")) .. "<font color=\"rgb(120,120,120)\">m</font>",
            }
        )
    end

    local ReloadTime = Parent:FindFirstChild("ReloadTime")

    if ReloadTime then
        table.insert(
            v1,
            {"Reload: ", ReloadTime.Value .. "<font color=\"rgb(120,120,120)\">s</font>"}
        )
    end

    return Attribute, v1
end

local function infoPanel(a1, a2)
    -- Line: 292
    -- upvalues: statsOf (val), u97 (val), ReplicatedStorage (val)
    -- types: a1: userdata, a2: userdata
    local TextLabel_2, v1, v2, v3
    local v4 = workspace.CurrentCamera.ViewportSize.Y / 6 + 50
    local v5 = v4 * 0.2
    local v6 = v4 * 0.08
    local v7 = v4 * 0.02
    local v8, v9 = statsOf(a2)
    local Frame = Instance.new("Frame")
    Frame.Name = "ShellInfo"
    Frame.Visible = false
    Frame.AutomaticSize = Enum.AutomaticSize.Y
    Frame.Size = UDim2.new(0, v4, 0, 0)
    Frame.AnchorPoint = Vector2.new(0.5, 1)
    Frame.Position = UDim2.new(0.5, 0, -0.5, 0)
    Frame.BackgroundColor3 = Color3.new(0, 0, 0)
    Frame.BackgroundTransparency = 0.3
    Frame.ZIndex = 5
    local u272 = Instance.new("UIScale")
    u272.Scale = 0
    u272.Parent = Frame
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, workspace.CurrentCamera.ViewportSize.Y / 120)
    UICorner.Parent = Frame
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.FillDirection = Enum.FillDirection.Vertical
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    UIListLayout.Padding = UDim.new(0, v7)
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = Frame
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextScaled = true
    TextLabel.FontFace = u97
    TextLabel.Size = UDim2.new(1, 0, 0, v5)
    v5 = ReplicatedStorage:FindFirstChild("THEME")
    local Value = v5 and v5:IsA("Color3Value") and v5.Value or Color3.fromRGB(189, 203, 255)
    TextLabel.TextColor3 = Value
    TextLabel.Text = v8
    TextLabel.LayoutOrder = 1
    TextLabel.ZIndex = 5
    TextLabel.Parent = Frame
    local Frame_2 = Instance.new("Frame")
    Frame_2.Size = UDim2.new(0.9, 0, 0, 1)
    v8 = ReplicatedStorage:FindFirstChild("THEME")
    local Value_2 = v8 and v8:IsA("Color3Value") and v8.Value
        or Color3.fromRGB(189, 203, 255)
    Frame_2.BackgroundColor3 = Value_2
    Frame_2.BorderSizePixel = 0
    Frame_2.LayoutOrder = 2
    Frame_2.ZIndex = 5
    Frame_2.Parent = Frame
    local v10 = nil
    local v11 = nil

    for i, j in v9, v10, v11 do
        v3 = Instance.new("Frame")
        v3.BackgroundTransparency = 1
        v3.Size = UDim2.new(0.9, 0, 0, v6)
        v3.LayoutOrder = 2 + i
        v3.Parent = Frame
        v1 = nil
        v2 = nil

        for k, n in j, v1, v2 do
            TextLabel_2 = Instance.new("TextLabel")
            TextLabel_2.Name = if k ~= 1 then "val" else "name"
            TextLabel_2.BackgroundTransparency = 1
            TextLabel_2.TextScaled = true
            TextLabel_2.Font = Enum.Font.Gotham
            TextLabel_2.Size = UDim2.fromScale(1, 1)
            TextLabel_2.TextColor3 = Color3.fromRGB(200, 200, 200)
            TextLabel_2.RichText = true
            TextLabel_2.Text = n
            TextLabel_2.TextXAlignment = not (k ~= 1) and Enum.TextXAlignment.Left
                or Enum.TextXAlignment.Right
            TextLabel_2.ZIndex = 5
            TextLabel_2.Parent = v3
        end
    end

    v9 = Instance.new("Frame")
    v9.BackgroundTransparency = 1
    v9.Size = UDim2.new(1, 0, 0, v7)
    v9.LayoutOrder = 99
    v9.Parent = Frame
    Frame.Parent = a1
    local u174 = game:GetService("TweenService")
    local u175 = nil

    a1.MouseEnter:Connect(function() -- Line: 365; upvalues: Frame (val), u175 (ref), u174 (val), u272 (val)
        Frame.Visible = true
        u175 = u174:Create(
            u272,
            TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            {Scale = 1}
        )

        u175:Play()
    end)

    a1.MouseLeave:Connect(function() -- Line: 370; upvalues: u174 (val), u272 (val), u175 (ref), Frame (val)
        local v1 = u174:Create(
            u272,
            TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
            {Scale = 0}
        )
        u175 = nil

        v1:Play()

        v1.Completed:Connect(function() -- Line: 374; upvalues: u175 (upval), Frame (upval)
            if not u175 then
                Frame.Visible = false
            end
        end)
    end)
end

local function tile(a1, a2, a3)
    -- Line: 382
    -- upvalues: ReplicatedStorage (val), icon (val), u86 (val), infoPanel (val)
    -- types: a1: number, a2: userdata, a3: userdata
    local ImageButton = Instance.new("ImageButton")
    ImageButton.Name = tostring(a1)
    ImageButton.LayoutOrder = a1
    ImageButton.SizeConstraint = Enum.SizeConstraint.RelativeYY
    ImageButton.Size = UDim2.fromScale(0.9, 0.9)
    ImageButton.BackgroundColor3 = Color3.new(0, 0, 0)
    ImageButton.BackgroundTransparency = 0.7
    ImageButton.BorderSizePixel = 0
    ImageButton.ImageTransparency = 1
    ImageButton.AutoButtonColor = false

    ImageButton:AddTag("bar-tile")
    ImageButton:AddTag("bar-keyed")

    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
    UIAspectRatioConstraint.AspectRatio = 1
    UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height
    UIAspectRatioConstraint.Parent = ImageButton
    local Frame = Instance.new("Frame")
    Frame.Name = "tabshade"
    Frame.BorderSizePixel = 0

    Frame:AddTag("bar-tabshade")

    Frame.Parent = ImageButton
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Thickness = 0
    local THEME = ReplicatedStorage:FindFirstChild("THEME")
    UIStroke.Color = THEME and THEME:IsA("Color3Value") and THEME.Value
        or Color3.fromRGB(189, 203, 255)
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Parent = ImageButton
    local ViewportFrame = Instance.new("ViewportFrame")
    ViewportFrame.Name = "img"
    ViewportFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    ViewportFrame.Position = UDim2.fromScale(0.5, 0.45)
    ViewportFrame.Size = UDim2.fromScale(0.86, 0.86)
    ViewportFrame.BackgroundTransparency = 1
    ViewportFrame.Ambient = Color3.fromRGB(235, 235, 235)
    ViewportFrame.LightColor = Color3.new(1, 1, 1)
    ViewportFrame.LightDirection = Vector3.new(-1, -1, -0.5)
    ViewportFrame.Parent = ImageButton

    if a2.Value then
        icon(ViewportFrame, a2.Value)
    end

    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "key"
    TextLabel.Text = tostring(a1)
    TextLabel.AnchorPoint = Vector2.new(0, 1)
    TextLabel.Size = UDim2.fromScale(1, 0.28)
    TextLabel.BackgroundColor3 = Color3.new(0, 0, 0)
    TextLabel.BackgroundTransparency = 0.4
    TextLabel.BorderSizePixel = 0
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.FontFace = u86
    TextLabel.TextScaled = true
    TextLabel.ZIndex = 3
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingLeft = UDim.new(0.07, 0)
    UIPadding.Parent = TextLabel
    TextLabel.Parent = ImageButton
    local TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.Name = "textshell"
    TextLabel_2.AnchorPoint = Vector2.new(1, 1)
    TextLabel_2.Position = UDim2.fromScale(1, 1)
    TextLabel_2.Size = UDim2.fromScale(1, 0.2)
    TextLabel_2.BackgroundTransparency = 1
    TextLabel_2.TextColor3 = Color3.new(1, 1, 1)
    TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel_2.FontFace = u86
    TextLabel_2.TextScaled = true
    local Value_2 = a2.Value
    TextLabel_2.Text = string.upper(if not Value_2 then "" else Value_2:GetAttribute("SlotName") or Value_2.Name or "")
    local UIPadding_2 = Instance.new("UIPadding")
    UIPadding_2.PaddingLeft = UDim.new(0.07, 0)
    UIPadding_2.Parent = TextLabel_2
    local UIStroke_2 = Instance.new("UIStroke")
    UIStroke_2.Thickness = 2
    UIStroke_2.Transparency = 0.7
    UIStroke_2.Color = Color3.new(0, 0, 0)
    UIStroke_2.Parent = TextLabel_2
    TextLabel_2.Parent = ImageButton

    if Value_2 then
        infoPanel(ImageButton, Value_2)
    end

    ImageButton.Parent = a3

    return {
        frame = ImageButton,
        stroke = UIStroke,
        img = ViewportFrame,
        name = TextLabel_2,
        slot = a2,
    }
end

local function openBar(a1, a2)
    -- Line: 477
    -- upvalues: u87 (ref), ReplicatedStorage (val), tile (val), u89 (ref), LocalPlayer (val)
    -- types: a1: userdata, a2: userdata
    local v1

    if u87 then
        u87.gui:Destroy()

        u87 = nil
    end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "OnFootBar"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    local gui = ReplicatedStorage:FindFirstChild("gui")
    local bar = gui and gui:FindFirstChild("bar") and gui.bar:FindFirstChild("link")

    if bar then
        bar:Clone().Parent = ScreenGui
    end

    local Frame = Instance.new("Frame")
    Frame.Name = "FrameBox"
    Frame.AnchorPoint = Vector2.new(0.5, 1)
    Frame.Position = UDim2.new(0.5, 0, 1, -6)
    Frame.Size = UDim2.new(0.5, 0, 0.025, 40)
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui
    local v2 = Instance.new("UIListLayout")
    v2.Padding = UDim.new(0.005, 0)
    v2.FillDirection = Enum.FillDirection.Horizontal
    v2.HorizontalAlignment = Enum.HorizontalAlignment.Center
    v2.VerticalAlignment = Enum.VerticalAlignment.Bottom
    v2.SortOrder = Enum.SortOrder.LayoutOrder
    v2.Parent = Frame
    v2 = {}
    local Children = a2:GetChildren()

    table.sort(
        Children,
        function(a1, a2) -- Line: 505
            return (tonumber(a1.Name) or 0) < (tonumber(a2.Name) or 0)
        end
    )

    for i, j in Children do
        local u102 = tonumber(j.Name)

        if u102 and j:IsA("ObjectValue") then
            v1 = tile(u102, j, Frame)
            v2[u102] = v1

            v1.frame.MouseButton1Click:Connect(function() -- Line: 513; upvalues: u89 (upval), u102 (val)
                u89(u102)
            end)
        end
    end

    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    u87 = {gui = ScreenGui, tiles = v2, char = a1}
end

function u89(a1) -- Line: 522; upvalues: ReplicatedStorage (val), u88 (ref), u87 (ref); types: a1: number
    local OnFoot = ReplicatedStorage:FindFirstChild("OnFoot")

    if not u88 and u87 and u87.tiles[a1] and OnFoot then
        u88 = true
        task.spawn(function() -- Line: 528; upvalues: OnFoot (val), a1 (val), u88 (upval)
            pcall(OnFoot.InvokeServer, OnFoot, "slot", a1)

            u88 = false
        end)
    end
end

LocalPlayer.CharacterAdded:Connect(function(a1) -- Line: 534; upvalues: LocalPlayer (val), openBar (val)
    if not a1:GetAttribute("OnFoot") then
        return
    end

    local OnFootSlots = a1:WaitForChild("OnFootSlots", 10)

    if OnFootSlots and LocalPlayer.Character == a1 then
        openBar(a1, OnFootSlots)
    end
end)

LocalPlayer.CharacterRemoving:Connect(function() -- Line: 470; upvalues: u87 (ref)
    if u87 then
        u87.gui:Destroy()

        u87 = nil
    end
end)

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 545; upvalues: u87 (ref), u77 (val), u89 (ref)
    if not a2 and u87 then
        local v1 = table.find(u77, a1.KeyCode)

        if not v1 then
            local IKHold, v2

            if a1.KeyCode == Enum.KeyCode.DPadLeft then
                IKHold = u87.char:FindFirstChild("IKHold")
                v2 = 0

                for i, j in u87.tiles do
                    if IKHold and j.slot.Value == IKHold.Value then
                        v2 = i
                    end
                end

                v1 = v2 + (if a1.KeyCode ~= Enum.KeyCode.DPadLeft then 1 else -1)
            elseif a1.KeyCode == Enum.KeyCode.DPadRight then
                IKHold = u87.char:FindFirstChild("IKHold")
                v2 = 0

                for k, n in u87.tiles do
                    if IKHold and n.slot.Value == IKHold.Value then
                        v2 = k
                    end
                end

                v1 = v2 + (if a1.KeyCode ~= Enum.KeyCode.DPadLeft then 1 else -1)
            end
        end

        if v1 then
            u89(v1)
        end
    end
end)

RunService.Heartbeat:Connect(function() -- Line: 566; upvalues: u87 (ref), ReplicatedStorage (val)
    local THEME, Value_2, Value_3, Value_4, frame, stroke_2, v1, v2, v3, v4

    if not u87 then
        return
    end

    local IKHold = u87.char:FindFirstChild("IKHold")
    local Value = IKHold and IKHold:IsA("ObjectValue") and IKHold.Value
    local v5 = u87.char:FindFirstChildOfClass("Humanoid")
    local gui = u87.gui
    local v6 = false

    if v5 ~= nil then
        v6 = 0 < v5.Health
    end

    gui.Enabled = v6
    v5 = ReplicatedStorage:FindFirstChild("OnFootStowed")
    v6 = nil
    local v7 = nil

    for i, j in u87.tiles, v6, v7 do
        Value_2 = j.slot.Value
        v3 = false

        if Value_2 ~= nil then
            v3 = Value_2 == Value
        end

        v4 = not v3 and not (Value_2 and v5 and Value_2.Parent == v5)
        v1 = if not v3 then 0 else 1
        j.stroke.Thickness = v1
        stroke_2 = j.stroke
        v2 = ReplicatedStorage:FindFirstChild("THEME")
        Value_3 = v2 and v2:IsA("Color3Value") and v2.Value or Color3.fromRGB(189, 203, 255)
        stroke_2.Color = Value_3
        frame = j.frame

        if not v3 then
            Value_4 = Color3.new(0, 0, 0)
        else
            THEME = ReplicatedStorage:FindFirstChild("THEME")
            Value_4 = THEME and THEME:IsA("Color3Value") and THEME.Value
                or Color3.fromRGB(189, 203, 255)
                or Color3.new(0, 0, 0)
        end

        frame.BackgroundColor3 = Value_4
        v1 = if not v3 then 0.7 else 0.5
        j.frame.BackgroundTransparency = v1
        v1 = if not v4 then 0 else 0.65
        j.img.ImageTransparency = v1
        v1 = if not v4 then 0 else 0.5
        j.name.TextTransparency = v1
    end
end)

local u131 = ReplicatedStorage:WaitForChild("OnFoot", 30)
local v2 = ReplicatedStorage:WaitForChild("SpawnClick")

if not u131 then
    return
end

local function v3() -- Line: 596; upvalues: LocalPlayer (val)
    local v1 = false

    if LocalPlayer.Character ~= nil then
        v1 = LocalPlayer.Character:GetAttribute("OnFoot") == true
    end

    return v1
end

v2.OnClientEvent:Connect(function(a1) -- Line: 601; upvalues: LocalPlayer (val), u131 (val)
    if a1 == "disable" then
        local v1 = false

        if LocalPlayer.Character ~= nil then
            v1 = LocalPlayer.Character:GetAttribute("OnFoot") == true
        end

        if v1 then
            u131:InvokeServer("leave")
        end
    end
end)

local function eventOnFoot() -- Line: 607
    local Attribute = workspace:GetAttribute("event_flags")
    local v1 = false

    if type(Attribute) == "string" then
        v1 = string.find("," .. Attribute .. ",", ",onfoot,", 1, true) ~= nil
    end

    return v1
end

local success, err = pcall(u131.InvokeServer, u131, "list")

if success then
    v1 = err

    if type(v1) == "table" and #err > 0 then
        u231 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
        u237 = Color3.fromRGB(15, 15, 15)
        u238 = false

        function makeRow(a1)
            -- Line: 635
            -- upvalues: u237 (val), u231 (val), err (ref), u238 (ref), LocalPlayer (val)
            -- types: a1: function
            local TextButton
            local Frame = Instance.new("Frame")
            Frame.Name = "OnFootList"
            Frame.Size = UDim2.new(0.5, 0, 0, 40)
            Frame.BackgroundColor3 = u237
            Frame.BackgroundTransparency = 0.73
            Frame.BorderSizePixel = 0
            local TextLabel = Instance.new("TextLabel")
            TextLabel.Name = "label"
            TextLabel.Size = UDim2.new(0, 62, 1, 0)
            TextLabel.BackgroundTransparency = 1
            TextLabel.FontFace = u231
            TextLabel.TextSize = 13
            TextLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
            TextLabel.Text = "On foot"
            TextLabel.Parent = Frame
            local Frame_2 = Instance.new("Frame")
            Frame_2.Name = "buttons"
            Frame_2.Position = UDim2.new(0, 62, 0, 0)
            Frame_2.Size = UDim2.new(1, -62, 1, 0)
            Frame_2.BackgroundTransparency = 1
            Frame_2.Parent = Frame
            local UIListLayout = Instance.new("UIListLayout")
            UIListLayout.FillDirection = Enum.FillDirection.Horizontal
            UIListLayout.Padding = UDim.new(0, 4)
            UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
            UIListLayout.Parent = Frame_2

            local function say(a1) -- Line: 665; upvalues: TextLabel (val)
                TextLabel.Text = a1
                task.delay(
                    2,
                    function() -- Line: 667; upvalues: TextLabel (upval), a1 (val)
                        if TextLabel.Text == a1 then
                            TextLabel.Text = "On foot"
                        end
                    end
                )
            end

            for i, j in err do
                TextButton = Instance.new("TextButton")
                TextButton.Name = j
                TextButton.LayoutOrder = i
                TextButton.Size = UDim2.new(1 / #err, -4, 1, 0)
                TextButton.BackgroundColor3 = u237
                TextButton.BackgroundTransparency = 0.3
                TextButton.BorderSizePixel = 0
                TextButton.AutoButtonColor = true
                TextButton.FontFace = u231
                TextButton.TextSize = 14
                TextButton.TextColor3 = Color3.new(1, 1, 1)
                TextButton.Text = j
                TextButton.Parent = Frame_2

                TextButton.MouseButton1Click:Connect(function()
                    -- Line: 688
                    -- upvalues: u238 (upval), LocalPlayer (upval), a1 (val), j (val), TextLabel (val)
                    if not u238 then
                        local v1 = false

                        if LocalPlayer.Character ~= nil then
                            v1 = LocalPlayer.Character:GetAttribute("OnFoot") == true
                        end

                        if not v1 then
                            u238 = true
                            local u16 = a1(j)

                            if u16 then
                                TextLabel.Text = u16
                                task.delay(
                                    2,
                                    function() -- Line: 667; upvalues: TextLabel (upval), u16 (val)
                                        if TextLabel.Text == u16 then
                                            TextLabel.Text = "On foot"
                                        end
                                    end
                                )
                            end

                            u238 = false
                        end
                    end
                end)
            end

            return Frame
        end

        function ask(a1) -- Line: 703; upvalues: holdScreens (val), u131 (val), u260 (val); types: a1: string
            holdScreens(true)

            local success, err = pcall(u131.InvokeServer, u131, "spawn", a1, shared.selspawn)

            if success and err == true then
                return true
            end

            for i in u260 do
                if i.Parent then
                    i.ResetOnSpawn = true
                end
            end

            table.clear(u260)

            return false
        end

        function battleStart(a1)
            -- Line: 714
            -- upvalues: ReplicatedStorage (val), holdScreens (val), u131 (val), u260 (val)
            -- types: a1: table
            return function(a1_2)
                -- Line: 715
                -- upvalues: ReplicatedStorage (upval), a1 (val), holdScreens (upval), u131 (upval), u260 (upval)
                local PreMatchTimer = ReplicatedStorage:FindFirstChild("PreMatchTimer")
                local Intermission = ReplicatedStorage:FindFirstChild("Intermission")
                local Map = workspace:FindFirstChild("Map")

                if PreMatchTimer and PreMatchTimer.Value then
                    return "Wait"
                end

                if Intermission and Intermission.Value then
                    return "Wait"
                end

                if Map and Map:FindFirstChildWhichIsA("Folder") then
                    if shared.closetransition then
                        shared.closetransition()
                    end

                    local v1 = {}
                    local v2 = a1

                    for i, j in v2 do
                        v1[j] = j.Enabled
                        j.Enabled = false
                    end

                    holdScreens(true)

                    local success, err = pcall(u131.InvokeServer, u131, "spawn", a1_2, shared.selspawn)

                    if not success then
                        for k in u260 do
                            if k.Parent then
                                k.ResetOnSpawn = true
                            end
                        end

                        table.clear(u260)

                        v2 = false
                    elseif err ~= true then
                        for n in u260 do
                            if n.Parent then
                                n.ResetOnSpawn = true
                            end
                        end

                        table.clear(u260)

                        v2 = false
                    else
                        v2 = true
                    end

                    if v2 then
                        return nil
                    end

                    for m, i5 in a1 do
                        i5.Enabled = v1[i5]
                    end

                    if shared.opentransition then
                        shared.opentransition()
                    end

                    return "Failed"
                end

                return "Wait"
            end
        end

        function garageStart(a1)
            -- Line: 745
            -- upvalues: ReplicatedStorage (val), holdScreens (val), u131 (val), u260 (val)
            -- types: a1: string
            local onteststart = ReplicatedStorage:FindFirstChild("onteststart")

            if not _G.testing and onteststart then
                local v1
                onteststart:Fire()
                task.wait(0.6)
                holdScreens(true)

                local success, err = pcall(u131.InvokeServer, u131, "spawn", a1, shared.selspawn)

                if not success then
                    for i in u260 do
                        if i.Parent then
                            i.ResetOnSpawn = true
                        end
                    end

                    table.clear(u260)

                    v1 = false
                elseif err ~= true then
                    for j in u260 do
                        if j.Parent then
                            j.ResetOnSpawn = true
                        end
                    end

                    table.clear(u260)

                    v1 = false
                else
                    v1 = true
                end

                if v1 then
                    return nil
                end

                pcall(u131.InvokeServer, u131, "back")

                return "Failed"
            end

            return "Busy"
        end

        PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

        function build()
            -- Line: 763
            -- upvalues: ReplicatedStorage (val), PlayerGui (val), makeRow (val), garageStart (val), holdScreens (val)
            -- upvalues: u131 (val), u260 (val)
            local onteststart = ReplicatedStorage:FindFirstChild("onteststart")

            if onteststart then
                onteststart = PlayerGui:FindFirstChild("Garage")
            end

            local Frame = onteststart

            if Frame then
                Frame = onteststart:WaitForChild("Frame", 10)
            end

            local Center = Frame and Frame:WaitForChild("Center", 10)
            local u26 = Center

            if u26 then
                u26 = {}
                u26[1] = (Center:WaitForChild("Slot1", 10))
                u26[2] = Center:WaitForChild("Slot5", 10)
            end

            if u26 and u26[1] and u26[2] then
                if onteststart:FindFirstChild("OnFootList") then
                    return
                end

                local u50 = makeRow(garageStart)
                u50.AnchorPoint = Vector2.new(0, 1)

                local function place() -- Line: 775; upvalues: u26 (val), onteststart (val), u50 (val), Frame (val)
                    local AbsolutePosition = u26[1].AbsolutePosition
                    local v1 = u26[2].AbsolutePosition + u26[2].AbsoluteSize
                    local AbsolutePosition_2 = onteststart.AbsolutePosition
                    u50.Position = UDim2.fromOffset(AbsolutePosition.X - AbsolutePosition_2.X, AbsolutePosition.Y - AbsolutePosition_2.Y - 8)
                    u50.Size = UDim2.fromOffset(math.min(v1.X - AbsolutePosition.X, 640), 40)
                    u50.Visible = Frame.Visible
                end

                ;(u26[1]:GetPropertyChangedSignal("AbsolutePosition")):Connect(place)

                ;(Frame:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 783; upvalues: place (val)
                    task.defer(place)
                end)

                place()

                u50.Parent = onteststart

                return
            end

            local spawn = PlayerGui:FindFirstChild("spawn")
            local dock = spawn and spawn:FindFirstChild("dock")
            local SpawnGui = PlayerGui:FindFirstChild("SpawnGui")

            if dock then
                if dock:FindFirstChild("OnFootList") then
                    return
                end

                local OnFootList = SpawnGui and SpawnGui:FindFirstChild("OnFootList")

                if OnFootList then
                    OnFootList:Destroy()
                end

                local u107 = {spawn, SpawnGui}
                local v1 = makeRow(function(a1)
                    -- Line: 715
                    -- upvalues: ReplicatedStorage (upval), u107 (val), holdScreens (upval), u131 (upval), u260 (upval)
                    local PreMatchTimer = ReplicatedStorage:FindFirstChild("PreMatchTimer")
                    local Intermission = ReplicatedStorage:FindFirstChild("Intermission")
                    local Map = workspace:FindFirstChild("Map")

                    if PreMatchTimer and PreMatchTimer.Value then
                        return "Wait"
                    end

                    if Intermission and Intermission.Value then
                        return "Wait"
                    end

                    if Map and Map:FindFirstChildWhichIsA("Folder") then
                        if shared.closetransition then
                            shared.closetransition()
                        end

                        local v1 = {}
                        local v2 = u107

                        for i, j in v2 do
                            v1[j] = j.Enabled
                            j.Enabled = false
                        end

                        holdScreens(true)

                        local success, err = pcall(u131.InvokeServer, u131, "spawn", a1, shared.selspawn)

                        if not success then
                            for k in u260 do
                                if k.Parent then
                                    k.ResetOnSpawn = true
                                end
                            end

                            table.clear(u260)

                            v2 = false
                        elseif err ~= true then
                            for n in u260 do
                                if n.Parent then
                                    n.ResetOnSpawn = true
                                end
                            end

                            table.clear(u260)

                            v2 = false
                        else
                            v2 = true
                        end

                        if v2 then
                            return nil
                        end

                        for m, i5 in u107 do
                            i5.Enabled = v1[i5]
                        end

                        if shared.opentransition then
                            shared.opentransition()
                        end

                        return "Failed"
                    end

                    return "Wait"
                end)
                v1.LayoutOrder = 10
                v1.Parent = dock

                return
            end

            local u125 = SpawnGui

            if u125 then
                u125 = SpawnGui:FindFirstChild("slot1")
            end

            if u125 and not SpawnGui:FindFirstChild("OnFootList") then
                local u133 = {SpawnGui}
                local u137 = makeRow(function(a1)
                    -- Line: 715
                    -- upvalues: ReplicatedStorage (upval), u133 (val), holdScreens (upval), u131 (upval), u260 (upval)
                    local PreMatchTimer = ReplicatedStorage:FindFirstChild("PreMatchTimer")
                    local Intermission = ReplicatedStorage:FindFirstChild("Intermission")
                    local Map = workspace:FindFirstChild("Map")

                    if PreMatchTimer and PreMatchTimer.Value then
                        return "Wait"
                    end

                    if Intermission and Intermission.Value then
                        return "Wait"
                    end

                    if Map and Map:FindFirstChildWhichIsA("Folder") then
                        if shared.closetransition then
                            shared.closetransition()
                        end

                        local v1 = {}
                        local v2 = u133

                        for i, j in v2 do
                            v1[j] = j.Enabled
                            j.Enabled = false
                        end

                        holdScreens(true)

                        local success, err = pcall(u131.InvokeServer, u131, "spawn", a1, shared.selspawn)

                        if not success then
                            for k in u260 do
                                if k.Parent then
                                    k.ResetOnSpawn = true
                                end
                            end

                            table.clear(u260)

                            v2 = false
                        elseif err ~= true then
                            for n in u260 do
                                if n.Parent then
                                    n.ResetOnSpawn = true
                                end
                            end

                            table.clear(u260)

                            v2 = false
                        else
                            v2 = true
                        end

                        if v2 then
                            return nil
                        end

                        for m, i5 in u133 do
                            i5.Enabled = v1[i5]
                        end

                        if shared.opentransition then
                            shared.opentransition()
                        end

                        return "Failed"
                    end

                    return "Wait"
                end)
                u137.AnchorPoint = Vector2.new(0, 1)
                u137.Position = UDim2.new(0.015, 0, 0.8, -6)
                u137.Size = UDim2.new(0.34, 0, 0, 40)
                u137.ZIndex = 3

                ;(u125:GetPropertyChangedSignal("Visible")):Connect(function()
                    -- Line: 815
                    -- upvalues: u137 (val), u125 (val)
                    u137.Visible = u125.Visible
                end)

                u137.Visible = u125.Visible
                u137.Parent = SpawnGui
            end
        end

        PlayerGui.ChildAdded:Connect(function(a1) -- Line: 823; upvalues: build (val)
            if a1.Name == "spawn" or a1.Name == "SpawnGui" or a1.Name == "Garage" then
                task.defer(build)
            end
        end)

        task.spawn(function() -- Line: 828; upvalues: PlayerGui (val), build (val)
            local v1 = os.clock() + 30

            while not PlayerGui:FindFirstChild("SpawnGui") do
                if PlayerGui:FindFirstChild("Garage") or not (os.clock() < v1) then
                    break
                end

                task.wait(0.25)
            end

            task.wait(1)
            build()
        end)

        return
    end
end

local v4 = os.clock()

while true do
    Attribute = workspace:GetAttribute("event_flags")
    v1 = false

    if type(Attribute) == "string" then
        v1 = string.find("," .. Attribute .. ",", ",onfoot,", 1, true) ~= nil
    end

    if v1 or not (os.clock() - v4 < 15) then
        break
    end

    task.wait(0.5)
end

v4 = workspace:GetAttribute("event_flags")
v1 = false

if type(v4) == "string" then
    v1 = string.find("," .. v4 .. ",", ",onfoot,", 1, true) ~= nil
end

if not v1 then
    return
end

local success_2, err_2 = pcall(u131.InvokeServer, u131, "list")
err = err_2

if success_2 then
    local v5 = err

    if type(v5) == "table" and #err > 0 then
        u231 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
        u237 = Color3.fromRGB(15, 15, 15)
        u238 = false

        function makeRow(a1)
            -- Line: 635
            -- upvalues: u237 (val), u231 (val), err (ref), u238 (ref), LocalPlayer (val)
            -- types: a1: function
            local TextButton
            local Frame = Instance.new("Frame")
            Frame.Name = "OnFootList"
            Frame.Size = UDim2.new(0.5, 0, 0, 40)
            Frame.BackgroundColor3 = u237
            Frame.BackgroundTransparency = 0.73
            Frame.BorderSizePixel = 0
            local TextLabel = Instance.new("TextLabel")
            TextLabel.Name = "label"
            TextLabel.Size = UDim2.new(0, 62, 1, 0)
            TextLabel.BackgroundTransparency = 1
            TextLabel.FontFace = u231
            TextLabel.TextSize = 13
            TextLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
            TextLabel.Text = "On foot"
            TextLabel.Parent = Frame
            local Frame_2 = Instance.new("Frame")
            Frame_2.Name = "buttons"
            Frame_2.Position = UDim2.new(0, 62, 0, 0)
            Frame_2.Size = UDim2.new(1, -62, 1, 0)
            Frame_2.BackgroundTransparency = 1
            Frame_2.Parent = Frame
            local UIListLayout = Instance.new("UIListLayout")
            UIListLayout.FillDirection = Enum.FillDirection.Horizontal
            UIListLayout.Padding = UDim.new(0, 4)
            UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
            UIListLayout.Parent = Frame_2

            local function say(a1) -- Line: 665; upvalues: TextLabel (val)
                TextLabel.Text = a1
                task.delay(
                    2,
                    function() -- Line: 667; upvalues: TextLabel (upval), a1 (val)
                        if TextLabel.Text == a1 then
                            TextLabel.Text = "On foot"
                        end
                    end
                )
            end

            for i, j in err do
                TextButton = Instance.new("TextButton")
                TextButton.Name = j
                TextButton.LayoutOrder = i
                TextButton.Size = UDim2.new(1 / #err, -4, 1, 0)
                TextButton.BackgroundColor3 = u237
                TextButton.BackgroundTransparency = 0.3
                TextButton.BorderSizePixel = 0
                TextButton.AutoButtonColor = true
                TextButton.FontFace = u231
                TextButton.TextSize = 14
                TextButton.TextColor3 = Color3.new(1, 1, 1)
                TextButton.Text = j
                TextButton.Parent = Frame_2

                TextButton.MouseButton1Click:Connect(function()
                    -- Line: 688
                    -- upvalues: u238 (upval), LocalPlayer (upval), a1 (val), j (val), TextLabel (val)
                    if not u238 then
                        local v1 = false

                        if LocalPlayer.Character ~= nil then
                            v1 = LocalPlayer.Character:GetAttribute("OnFoot") == true
                        end

                        if not v1 then
                            u238 = true
                            local u16 = a1(j)

                            if u16 then
                                TextLabel.Text = u16
                                task.delay(
                                    2,
                                    function() -- Line: 667; upvalues: TextLabel (upval), u16 (val)
                                        if TextLabel.Text == u16 then
                                            TextLabel.Text = "On foot"
                                        end
                                    end
                                )
                            end

                            u238 = false
                        end
                    end
                end)
            end

            return Frame
        end

        function ask(a1) -- Line: 703; upvalues: holdScreens (val), u131 (val), u260 (val); types: a1: string
            holdScreens(true)

            local success, err = pcall(u131.InvokeServer, u131, "spawn", a1, shared.selspawn)

            if success and err == true then
                return true
            end

            for i in u260 do
                if i.Parent then
                    i.ResetOnSpawn = true
                end
            end

            table.clear(u260)

            return false
        end

        function battleStart(a1)
            -- Line: 714
            -- upvalues: ReplicatedStorage (val), holdScreens (val), u131 (val), u260 (val)
            -- types: a1: table
            return function(a1_2)
                -- Line: 715
                -- upvalues: ReplicatedStorage (upval), a1 (val), holdScreens (upval), u131 (upval), u260 (upval)
                local PreMatchTimer = ReplicatedStorage:FindFirstChild("PreMatchTimer")
                local Intermission = ReplicatedStorage:FindFirstChild("Intermission")
                local Map = workspace:FindFirstChild("Map")

                if PreMatchTimer and PreMatchTimer.Value then
                    return "Wait"
                end

                if Intermission and Intermission.Value then
                    return "Wait"
                end

                if Map and Map:FindFirstChildWhichIsA("Folder") then
                    if shared.closetransition then
                        shared.closetransition()
                    end

                    local v1 = {}
                    local v2 = a1

                    for i, j in v2 do
                        v1[j] = j.Enabled
                        j.Enabled = false
                    end

                    holdScreens(true)

                    local success, err = pcall(u131.InvokeServer, u131, "spawn", a1_2, shared.selspawn)

                    if not success then
                        for k in u260 do
                            if k.Parent then
                                k.ResetOnSpawn = true
                            end
                        end

                        table.clear(u260)

                        v2 = false
                    elseif err ~= true then
                        for n in u260 do
                            if n.Parent then
                                n.ResetOnSpawn = true
                            end
                        end

                        table.clear(u260)

                        v2 = false
                    else
                        v2 = true
                    end

                    if v2 then
                        return nil
                    end

                    for m, i5 in a1 do
                        i5.Enabled = v1[i5]
                    end

                    if shared.opentransition then
                        shared.opentransition()
                    end

                    return "Failed"
                end

                return "Wait"
            end
        end

        function garageStart(a1)
            -- Line: 745
            -- upvalues: ReplicatedStorage (val), holdScreens (val), u131 (val), u260 (val)
            -- types: a1: string
            local onteststart = ReplicatedStorage:FindFirstChild("onteststart")

            if not _G.testing and onteststart then
                local v1
                onteststart:Fire()
                task.wait(0.6)
                holdScreens(true)

                local success, err = pcall(u131.InvokeServer, u131, "spawn", a1, shared.selspawn)

                if not success then
                    for i in u260 do
                        if i.Parent then
                            i.ResetOnSpawn = true
                        end
                    end

                    table.clear(u260)

                    v1 = false
                elseif err ~= true then
                    for j in u260 do
                        if j.Parent then
                            j.ResetOnSpawn = true
                        end
                    end

                    table.clear(u260)

                    v1 = false
                else
                    v1 = true
                end

                if v1 then
                    return nil
                end

                pcall(u131.InvokeServer, u131, "back")

                return "Failed"
            end

            return "Busy"
        end

        PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

        function build()
            -- Line: 763
            -- upvalues: ReplicatedStorage (val), PlayerGui (val), makeRow (val), garageStart (val), holdScreens (val)
            -- upvalues: u131 (val), u260 (val)
            local onteststart = ReplicatedStorage:FindFirstChild("onteststart")

            if onteststart then
                onteststart = PlayerGui:FindFirstChild("Garage")
            end

            local Frame = onteststart

            if Frame then
                Frame = onteststart:WaitForChild("Frame", 10)
            end

            local Center = Frame and Frame:WaitForChild("Center", 10)
            local u26 = Center

            if u26 then
                u26 = {}
                u26[1] = (Center:WaitForChild("Slot1", 10))
                u26[2] = Center:WaitForChild("Slot5", 10)
            end

            if u26 and u26[1] and u26[2] then
                if onteststart:FindFirstChild("OnFootList") then
                    return
                end

                local u50 = makeRow(garageStart)
                u50.AnchorPoint = Vector2.new(0, 1)

                local function place() -- Line: 775; upvalues: u26 (val), onteststart (val), u50 (val), Frame (val)
                    local AbsolutePosition = u26[1].AbsolutePosition
                    local v1 = u26[2].AbsolutePosition + u26[2].AbsoluteSize
                    local AbsolutePosition_2 = onteststart.AbsolutePosition
                    u50.Position = UDim2.fromOffset(AbsolutePosition.X - AbsolutePosition_2.X, AbsolutePosition.Y - AbsolutePosition_2.Y - 8)
                    u50.Size = UDim2.fromOffset(math.min(v1.X - AbsolutePosition.X, 640), 40)
                    u50.Visible = Frame.Visible
                end

                ;(u26[1]:GetPropertyChangedSignal("AbsolutePosition")):Connect(place)

                ;(Frame:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 783; upvalues: place (val)
                    task.defer(place)
                end)

                place()

                u50.Parent = onteststart

                return
            end

            local spawn = PlayerGui:FindFirstChild("spawn")
            local dock = spawn and spawn:FindFirstChild("dock")
            local SpawnGui = PlayerGui:FindFirstChild("SpawnGui")

            if dock then
                if dock:FindFirstChild("OnFootList") then
                    return
                end

                local OnFootList = SpawnGui and SpawnGui:FindFirstChild("OnFootList")

                if OnFootList then
                    OnFootList:Destroy()
                end

                local u107 = {spawn, SpawnGui}
                local v1 = makeRow(function(a1)
                    -- Line: 715
                    -- upvalues: ReplicatedStorage (upval), u107 (val), holdScreens (upval), u131 (upval), u260 (upval)
                    local PreMatchTimer = ReplicatedStorage:FindFirstChild("PreMatchTimer")
                    local Intermission = ReplicatedStorage:FindFirstChild("Intermission")
                    local Map = workspace:FindFirstChild("Map")

                    if PreMatchTimer and PreMatchTimer.Value then
                        return "Wait"
                    end

                    if Intermission and Intermission.Value then
                        return "Wait"
                    end

                    if Map and Map:FindFirstChildWhichIsA("Folder") then
                        if shared.closetransition then
                            shared.closetransition()
                        end

                        local v1 = {}
                        local v2 = u107

                        for i, j in v2 do
                            v1[j] = j.Enabled
                            j.Enabled = false
                        end

                        holdScreens(true)

                        local success, err = pcall(u131.InvokeServer, u131, "spawn", a1, shared.selspawn)

                        if not success then
                            for k in u260 do
                                if k.Parent then
                                    k.ResetOnSpawn = true
                                end
                            end

                            table.clear(u260)

                            v2 = false
                        elseif err ~= true then
                            for n in u260 do
                                if n.Parent then
                                    n.ResetOnSpawn = true
                                end
                            end

                            table.clear(u260)

                            v2 = false
                        else
                            v2 = true
                        end

                        if v2 then
                            return nil
                        end

                        for m, i5 in u107 do
                            i5.Enabled = v1[i5]
                        end

                        if shared.opentransition then
                            shared.opentransition()
                        end

                        return "Failed"
                    end

                    return "Wait"
                end)
                v1.LayoutOrder = 10
                v1.Parent = dock

                return
            end

            local u125 = SpawnGui

            if u125 then
                u125 = SpawnGui:FindFirstChild("slot1")
            end

            if u125 and not SpawnGui:FindFirstChild("OnFootList") then
                local u133 = {SpawnGui}
                local u137 = makeRow(function(a1)
                    -- Line: 715
                    -- upvalues: ReplicatedStorage (upval), u133 (val), holdScreens (upval), u131 (upval), u260 (upval)
                    local PreMatchTimer = ReplicatedStorage:FindFirstChild("PreMatchTimer")
                    local Intermission = ReplicatedStorage:FindFirstChild("Intermission")
                    local Map = workspace:FindFirstChild("Map")

                    if PreMatchTimer and PreMatchTimer.Value then
                        return "Wait"
                    end

                    if Intermission and Intermission.Value then
                        return "Wait"
                    end

                    if Map and Map:FindFirstChildWhichIsA("Folder") then
                        if shared.closetransition then
                            shared.closetransition()
                        end

                        local v1 = {}
                        local v2 = u133

                        for i, j in v2 do
                            v1[j] = j.Enabled
                            j.Enabled = false
                        end

                        holdScreens(true)

                        local success, err = pcall(u131.InvokeServer, u131, "spawn", a1, shared.selspawn)

                        if not success then
                            for k in u260 do
                                if k.Parent then
                                    k.ResetOnSpawn = true
                                end
                            end

                            table.clear(u260)

                            v2 = false
                        elseif err ~= true then
                            for n in u260 do
                                if n.Parent then
                                    n.ResetOnSpawn = true
                                end
                            end

                            table.clear(u260)

                            v2 = false
                        else
                            v2 = true
                        end

                        if v2 then
                            return nil
                        end

                        for m, i5 in u133 do
                            i5.Enabled = v1[i5]
                        end

                        if shared.opentransition then
                            shared.opentransition()
                        end

                        return "Failed"
                    end

                    return "Wait"
                end)
                u137.AnchorPoint = Vector2.new(0, 1)
                u137.Position = UDim2.new(0.015, 0, 0.8, -6)
                u137.Size = UDim2.new(0.34, 0, 0, 40)
                u137.ZIndex = 3

                ;(u125:GetPropertyChangedSignal("Visible")):Connect(function()
                    -- Line: 815
                    -- upvalues: u137 (val), u125 (val)
                    u137.Visible = u125.Visible
                end)

                u137.Visible = u125.Visible
                u137.Parent = SpawnGui
            end
        end

        PlayerGui.ChildAdded:Connect(function(a1) -- Line: 823; upvalues: build (val)
            if a1.Name == "spawn" or a1.Name == "SpawnGui" or a1.Name == "Garage" then
                task.defer(build)
            end
        end)

        task.spawn(function() -- Line: 828; upvalues: PlayerGui (val), build (val)
            local v1 = os.clock() + 30

            while not PlayerGui:FindFirstChild("SpawnGui") do
                if PlayerGui:FindFirstChild("Garage") or not (os.clock() < v1) then
                    break
                end

                task.wait(0.25)
            end

            task.wait(1)
            build()
        end)
    end
end