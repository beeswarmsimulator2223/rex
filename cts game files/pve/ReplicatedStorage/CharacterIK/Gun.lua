-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Gun
-- Decompile time: 104.38 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Net = require(script.Parent.Net)
local Space = require(script.Parent.Space)
local u25 = {}
local u26 = {
    FireMode = "Auto",
    FireRate = 600,
    Magazine = 30,
    Damage = 25,
    HeadMultiplier = 2,
    Range = 1500,
    Spread = 0.35,
    ReloadTime = 2.4,
    Volume = 0,
    FireSound = "rbxassetid://6862108495",
    ReloadSound = "rbxassetid://140069224599018",
    EmptySound = "rbxassetid://117629133235583",
}
u25.DEFAULTS = u26

function u25.setting(a1, a2) -- Line: 58; upvalues: u26 (val); types: a1: userdata, a2: string
    local Attribute = a1:GetAttribute(a2)
    local v1 = u26[a2]

    if (typeof(Attribute)) == typeof(v1) then
        return Attribute
    end

    return v1
end

function u25.held(a1) -- Line: 68; types: a1: userdata?
    local IKHold = a1 and a1:FindFirstChild("IKHold")

    if IKHold
        and IKHold:IsA("ObjectValue")
        and IKHold.Value
        and IKHold:GetAttribute("HoldStyle") == "Rifle"
        and IKHold.Value:GetAttribute("Weapon") ~= "Launcher" then
        return IKHold.Value
    end

    return nil
end

local function pivotOf(a1) -- Line: 77; types: a1: userdata
    return a1:IsA("Model") and a1:GetPivot() or a1.CFrame
end

local function findAttachment(a1, a2) -- Line: 81; types: a1: userdata, a2: string
    for i, j in a1:GetDescendants() do
        if j.Name == a2 and j:IsA("Attachment") then
            return j
        end
    end

    return nil
end

function u25.muzzle(a1) -- Line: 91; upvalues: findAttachment (val); types: a1: userdata
    local Pivot = a1:IsA("Model") and a1:GetPivot() or a1.CFrame
    local v1 = findAttachment(a1, "Muzzle")
    local WorldPosition = v1 and v1.WorldPosition
        or Pivot * Vector3.new(0, 0, -1.600000023841858)

    return WorldPosition, Pivot.LookVector, v1
end

u25.kicks = setmetatable(
    {},
    {__mode = "k"}
)
u25.strike = nil
u25.view = nil
u25.offAim = setmetatable(
    {},
    {__mode = "k"}
)

function u25.kick(a1) -- Line: 107; upvalues: u25 (val); types: a1: userdata
    local v1 = u25.kicks[a1]

    if not v1 then
        u25.kicks[a1] = {n = 0}
    end

    v1.n = v1.n + 1
    v1.t = os.clock()
end

function u25.reloading(a1) -- Line: 118; upvalues: Workspace (val), u25 (val); types: a1: userdata
    local Attribute = a1:GetAttribute("ReloadEnd")

    if typeof(Attribute) ~= "number" then
        return nil
    end

    local v1 = Attribute - Workspace:GetServerTimeNow()

    if v1 <= 0 then
        return nil
    end

    return (math.clamp(1 - v1 / u25.setting(a1, "ReloadTime"), 0, 1))
end

local function victimOf(a1) -- Line: 132; types: a1: userdata?
    local Humanoid
    local v1 = a1 and a1:FindFirstAncestorOfClass("Model")

    while v1 do
        Humanoid = v1:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            return v1, Humanoid
        end

        v1 = v1:FindFirstAncestorOfClass("Model")
    end

    return nil, nil
end

u25.victimOf = victimOf

function u25.server(a1, a2)
    -- Line: 147
    -- upvalues: Players (val), u25 (val), Workspace (val), Space (val), victimOf (val)
    -- types: a2: function
    local IKGun = a1.IKGun
    local IKGunFx = a1.IKGunFx
    local u4 = {}

    local function others(a1, ...) -- Line: 152; upvalues: Players (upval), IKGunFx (val)
        for i, j in Players:GetPlayers() do
            if j ~= a1 then
                IKGunFx:FireClient(j, ...)
            end
        end
    end

    local function ammoOf(a1) -- Line: 160; upvalues: u25 (upval)
        local Attribute = a1:GetAttribute("Ammo")

        if typeof(Attribute) ~= "number" then
            a1:SetAttribute("Ammo", (u25.setting(a1, "Magazine")))
        end

        return Attribute
    end

    local function reload(a1, a2, a3) -- Line: 169; upvalues: u25 (upval), Workspace (upval), IKGunFx (val)
        if not u25.reloading(a3) then
            local Attribute = a3:GetAttribute("Ammo")

            if typeof(Attribute) ~= "number" then
                a3:SetAttribute("Ammo", (u25.setting(a3, "Magazine")))
            end

            if not (u25.setting(a3, "Magazine") <= Attribute) then
                local v1 = u25.setting(a3, "ReloadTime")
                local u41 = Workspace:GetServerTimeNow() + v1

                a3:SetAttribute("ReloadEnd", u41)
                IKGunFx:FireAllClients("reload", a2)

                task.delay(
                    v1,
                    function() -- Line: 177; upvalues: a3 (val), u41 (val), u25 (upval), a1 (val), Workspace (upval)
                        if (a3:GetAttribute("ReloadEnd")) ~= u41 then
                            return
                        end

                        a3:SetAttribute("ReloadEnd", nil)

                        if (u25.held(a1.Character)) == a3 or not a3:IsDescendantOf(Workspace) then
                            a3:SetAttribute("Ammo", (u25.setting(a3, "Magazine")))
                        end
                    end
                )
            end
        end
    end

    IKGun.OnServerEvent:Connect(function(a1, a2_2, a3, a4, a5)
        -- Line: 190
        -- upvalues: u25 (upval), reload (val), a2 (val), Workspace (upval), u4 (val), Space (upval), victimOf (upval)
        -- upvalues: IKGunFx (val), others (val)
        local Character = a1.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local v1 = u25.held(Character)

        if HumanoidRootPart and v1 then
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")

            if Humanoid and Humanoid.Health <= 0 then
                return
            end

            if a2_2 == "reload" then
                reload(a1, Character, v1)
                return
            end

            if a2_2 == "shot" and typeof(a3) == "Vector3" and typeof(a4) == "Vector3" then
                if 0.5 <= a4.Magnitude and a4.Magnitude <= 1.5 and a3 == a3 then
                    local Unit = a4.Unit
                    local v2 = a2(Character)
                    local Magnitude = (a3 - HumanoidRootPart.Position).Magnitude

                    if 8 * v2 < Magnitude then
                        return
                    end

                    if not u25.reloading(v1) then
                        local Attribute = v1:GetAttribute("Ammo")

                        if typeof(Attribute) ~= "number" then
                            v1:SetAttribute("Ammo", (u25.setting(v1, "Magazine")))
                        end

                        if not (Attribute <= 0) then
                            local err, success
                            local v3 = Workspace:GetServerTimeNow()
                            local v4 = 60 / math.max(u25.setting(v1, "FireRate"), 1)
                            local v5 = u4[a1]

                            if not v5 then
                                u4[a1] = {n = 4, at = v3}
                            end

                            v5.n = math.min(v5.n + (v3 - v5.at) * 1.15 / v4, 4)
                            v5.at = v3

                            if v5.n < 1 then
                                return
                            end

                            v5.n = v5.n - 1
                            local Attribute_2 = v1:GetAttribute("Ammo")

                            if typeof(Attribute_2) ~= "number" then
                                v1:SetAttribute("Ammo", (u25.setting(v1, "Magazine")))
                            end

                            v1:SetAttribute("Ammo", Attribute_2 - 1)

                            v5 = u25.setting(v1, "Range")
                            v4 = RaycastParams.new()
                            v4.FilterType = Enum.RaycastFilterType.Exclude
                            v4.FilterDescendantsInstances = {Character, v1}
                            v3 = Space.cast(a3, Unit * v5, v4)
                            local Position_2 = v3 and v3.Position or a3 + Unit * v5
                            local Normal = v3 and v3.Normal or -Unit
                            local Instance_2 = v3 and v3.Instance
                            local v6, v7 = victimOf(Instance_2)

                            if not v7 and typeof(a5) == "Instance" and a5:IsA("BasePart") then
                                local v8 = Workspace

                                if a5:IsDescendantOf(v8) then
                                    local v9, v10 = victimOf(a5)
                                    v8 = true

                                    if v9 ~= Character then
                                        v8 = a5:IsDescendantOf(v1)
                                    end

                                    if not v8 then
                                        if v10
                                            or u25.strike
                                                and typeof((a5:GetAttribute("Health"))) == "number" then
                                            local v11 = (a5.Position - a3):Dot(Unit)
                                            local Magnitude_2 = (a5.Position - (a3 + Unit * v11)).Magnitude
                                            local Magnitude_3 = v3 and (v3.Position - a3).Magnitude
                                                or (1 / 0)

                                            if v11 > 0
                                                and v11 < v5
                                                and Magnitude_2 <= 4 * v2 + a5.Size.Magnitude / 2
                                                and v11 - a5.Size.Magnitude <= Magnitude_3 then
                                                v6 = v9
                                                v7 = v10
                                                Instance_2 = a5
                                                Position_2 = a3 + Unit * v11
                                                Normal = -Unit
                                            end
                                        end
                                    end
                                end
                            end

                            v5 = false

                            if not v7 or v6 == Character then
                                if Instance_2 and not v7 and u25.strike then
                                    success, err = pcall(u25.strike, a1, Instance_2, Position_2, Unit, v1, (u25.setting(v1, "Damage")))

                                    if not success then
                                        warn("[CharacterIK] Gun.strike: " .. tostring(err))
                                    elseif err == true then
                                        IKGunFx:FireClient(a1, "hit", false)
                                    end
                                end
                            elseif 0 < v7.Health then
                                v2 = u25.setting(v1, "Damage")

                                if Instance_2 and Instance_2.Name == "Head" then
                                    v2 = v2 * u25.setting(v1, "HeadMultiplier")
                                end

                                v7:TakeDamage(v2)

                                v5 = true
                                IKGunFx:FireClient(a1, "hit", v7.Health <= 0)
                            elseif Instance_2 and not v7 and u25.strike then
                                success, err = pcall(u25.strike, a1, Instance_2, Position_2, Unit, v1, (u25.setting(v1, "Damage")))

                                if not success then
                                    warn("[CharacterIK] Gun.strike: " .. tostring(err))
                                elseif err == true then
                                    IKGunFx:FireClient(a1, "hit", false)
                                end
                            end

                            others(a1, "shot", Character, Position_2, Normal, v5)

                            if (v1:GetAttribute("Ammo")) <= 0 then
                                reload(a1, Character, v1)
                            end
                        end
                    end
                end
            end
        end
    end)

    Players.PlayerRemoving:Connect(function(a1) -- Line: 283; upvalues: u4 (val)
        u4[a1] = nil
    end)
end

local u46 = nil

local function folder() -- Line: 291; upvalues: u46 (ref), Workspace (val)
    if not u46 or not u46.Parent then
        u46 = Instance.new("Folder")
        u46.Name = "IKGunFx"
        u46.Parent = Workspace
    end

    return u46
end

local function fxPart(a1, a2) -- Line: 300; types: a1: vector, a2: userdata
    local Part = Instance.new("Part")
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanTouch = false
    Part.CanQuery = false
    Part.CastShadow = false
    Part.Material = Enum.Material.Neon
    Part.Color = a2
    Part.Size = a1

    return Part
end

local function playAt(a1, a2, a3, a4) -- Line: 310; types: a1: userdata, a2: string, a3: number, a4: number
    if a2 ~= "" and not (a3 <= 0) then
        local Sound = Instance.new("Sound")
        Sound.SoundId = a2
        Sound.Volume = a3
        Sound.PlaybackSpeed = 1 + (math.random() * 2 - 1) * a4
        Sound.RollOffMaxDistance = 800
        Sound.RollOffMinDistance = 12
        Sound.Parent = a1
        Sound.PlayOnRemove = true

        Sound:Destroy()
    end
end

local u50 = {}
local u51 = {}
local u52 = nil
local u53 = nil
local u54 = nil

local function impactEmitters() -- Line: 332; upvalues: u52 (ref), Workspace (val), u53 (ref), u54 (ref)
    if u52 and u52.Parent then
        return
    end

    u52 = Instance.new("Attachment")
    u52.Name = "IKGunImpact"
    u52.Parent = Workspace.Terrain
    u53 = Instance.new("ParticleEmitter")
    u53.Enabled = false
    u53.Color = ColorSequence.new(Color3.fromRGB(255, 214, 140), Color3.fromRGB(255, 120, 40))
    u53.LightEmission = 1
    u53.Size = NumberSequence.new(0.06, 0)
    u53.Lifetime = NumberRange.new(0.12, 0.3)
    u53.Speed = NumberRange.new(10, 22)
    u53.SpreadAngle = Vector2.new(55, 55)
    u53.Acceleration = Vector3.new(0, -60, 0)
    u53.Drag = 4
    u53.EmissionDirection = Enum.NormalId.Top
    u53.Parent = u52
    u54 = Instance.new("ParticleEmitter")
    u54.Enabled = false
    u54.Color = ColorSequence.new(Color3.fromRGB(160, 150, 140))
    u54.Transparency = NumberSequence.new(0.3, 1)
    u54.Size = NumberSequence.new(0.15, 0.7)
    u54.Lifetime = NumberRange.new(0.3, 0.55)
    u54.Speed = NumberRange.new(1.5, 4)
    u54.SpreadAngle = Vector2.new(35, 35)
    u54.Drag = 3
    u54.EmissionDirection = Enum.NormalId.Top
    u54.Parent = u52
end

function u25.draw(a1, a2, a3, a4, a5)
    -- Line: 365
    -- upvalues: u25 (val), u46 (ref), Workspace (val), playAt (val), u50 (val), impactEmitters (val), u52 (ref)
    -- upvalues: u54 (ref), u53 (ref), victimOf (val), u51 (val)
    -- types: a1: userdata, a2: vector, a3: vector, a4: userdata?, a5: boolean
    local v1, v2
    local v3, v4, v5 = u25.muzzle(a1)
    local view = u25.view

    if view and view.item == a1 then
        v2, v1 = view.muzzle()
        v3 = v2
        v4 = v1
    end

    u25.kick(a1)

    v2 = Color3.fromRGB(255, 205, 130)
    local u32 = Instance.new("Part")
    u32.Anchored = true
    u32.CanCollide = false
    u32.CanTouch = false
    u32.CanQuery = false
    u32.CastShadow = false
    u32.Material = Enum.Material.Neon
    u32.Color = v2
    u32.Size = Vector3.new(0.2199999988079071, 0.2199999988079071, 0.550000011920929)
    u32.Shape = Enum.PartType.Ball
    u32.Size = Vector3.new(0.30000001192092896, 0.30000001192092896, 0.30000001192092896)
        * (0.8 + math.random() * 0.5)
    u32.CFrame = CFrame.lookAt(v3 + v4 * 0.15, v3 + v4)
    v4 = Instance.new("PointLight")
    v4.Color = Color3.fromRGB(255, 190, 120)
    v4.Brightness = 4
    v4.Range = 12
    v4.Shadows = false
    v4.Parent = u32

    if not u46 or not u46.Parent then
        u46 = Instance.new("Folder")
        u46.Name = "IKGunFx"
        u46.Parent = Workspace
    end

    u32.Parent = u46
    task.delay(
        0.045,
        function() -- Line: 384; upvalues: u32 (val)
            u32:Destroy()
        end
    )

    playAt(v5 or u32, u25.setting(a1, "FireSound"), 0.9 * u25.setting(a1, "Volume"), 0.05)

    v5 = a2 - v3
    local Magnitude = v5.Magnitude

    if Magnitude > 1 then
        v1 = Color3.fromRGB(255, 225, 160)
        v2 = Instance.new("Part")
        v2.Anchored = true
        v2.CanCollide = false
        v2.CanTouch = false
        v2.CanQuery = false
        v2.CastShadow = false
        v2.Material = Enum.Material.Neon
        v2.Color = v1
        v2.Size = Vector3.new(0.03500000014901161, 0.03500000014901161, 1)
        v2.Transparency = 0.15

        if not u46 or not u46.Parent then
            u46 = Instance.new("Folder")
            u46.Name = "IKGunFx"
            u46.Parent = Workspace
        end

        v2.Parent = u46
        table.insert(
            u50,
            {
                s = 0,
                part = v2,
                from = v3,
                dir = v5 / Magnitude,
                dist = Magnitude,
            }
        )
    end

    if a4 and not a5 then
        impactEmitters()

        u52.WorldCFrame = (CFrame.lookAt(a2, a2 + a3))
            * CFrame.Angles(-1.5707963267948966, 0, 0)
        v2 = u54
        v2.Color = ColorSequence.new(a4 and a4:IsA("BasePart") and a4.Color:Lerp(Color3.fromRGB(170, 160, 150), 0.5) or Color3.fromRGB(160, 150, 140))

        u54:Emit(4)
        u53:Emit(7)

        if a4 and a4:IsA("BasePart") and a4.Anchored and not victimOf(a4) then
            v2 = Color3.fromRGB(25, 22, 20)
            local u243 = Instance.new("Part")
            u243.Anchored = true
            u243.CanCollide = false
            u243.CanTouch = false
            u243.CanQuery = false
            u243.CastShadow = false
            u243.Material = Enum.Material.Neon
            u243.Color = v2
            u243.Size = Vector3.new(0.12999999523162842, 0.12999999523162842, 0.019999999552965164)
            u243.Material = Enum.Material.SmoothPlastic
            u243.CFrame = (CFrame.lookAt(a2 + a3 * 0.005, a2 + a3 * 2))
                * CFrame.Angles(0, 0, math.random() * 3.141592653589793)

            if not u46 or not u46.Parent then
                u46 = Instance.new("Folder")
                u46.Name = "IKGunFx"
                u46.Parent = Workspace
            end

            u243.Parent = u46
            table.insert(u51, u243)

            if #u51 > 60 then
                table.remove(u51, 1):Destroy()
            end

            task.delay(
                10,
                function() -- Line: 414; upvalues: u51 (upval), u243 (val)
                    local v1 = table.find(u51, u243)

                    if v1 then
                        table.remove(u51, v1)
                        u243:Destroy()
                    end
                end
            )
        end
    end
end

local function stepTracers(a1) -- Line: 425; upvalues: u50 (val); types: a1: number
    local v1, v2, v3, v4, v5

    for i = #u50, 1, -1 do
        v1 = u50[i]
        v1.s = v1.s + a1 * 2200
        v2 = math.min(v1.s, v1.dist)
        v3 = math.max(v1.s - 9, 0)

        if not (v1.dist <= v3) then
            v4 = math.max(v2 - v3, 0.05)
            v1.part.Size = Vector3.new(0.035, 0.035, v4)
            v5 = v1.from + v1.dir * (v3 + v4 / 2)
            v1.part.CFrame = CFrame.lookAt(v5, v5 + v1.dir)
        else
            v1.part:Destroy()
            table.remove(u50, i)
        end
    end
end

local function hud(a1) -- Line: 445
    local Frame_2, Frame_3, UIStroke, v1, v2
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "IKGun"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.DisplayOrder = 5
    ScreenGui.Enabled = false
    local v3 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold)
    local v4 = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.SemiBold)
    local Frame = Instance.new("Frame")
    Frame.Name = "Ammo"
    Frame.AnchorPoint = Vector2.new(1, 1)
    Frame.Position = UDim2.new(1, -28, 1, -28)
    Frame.Size = UDim2.fromOffset(170, 64)
    Frame.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
    Frame.BackgroundTransparency = 0.35
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "Count"
    TextLabel.BackgroundTransparency = 1
    TextLabel.Position = UDim2.fromOffset(14, 6)
    TextLabel.Size = UDim2.fromOffset(80, 40)
    TextLabel.FontFace = v3
    TextLabel.TextSize = 34
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Text = "30"
    TextLabel.Parent = Frame
    v3 = Instance.new("TextLabel")
    v3.Name = "Mag"
    v3.BackgroundTransparency = 1
    v3.Position = UDim2.fromOffset(84, 18)
    v3.Size = UDim2.fromOffset(72, 24)
    v3.FontFace = v4
    v3.TextSize = 20
    v3.TextColor3 = Color3.fromRGB(170, 170, 175)
    v3.TextXAlignment = Enum.TextXAlignment.Left
    v3.Text = "/ 30"
    v3.Parent = Frame
    local TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.Name = "Note"
    TextLabel_2.BackgroundTransparency = 1
    TextLabel_2.Position = UDim2.fromOffset(14, 42)
    TextLabel_2.Size = UDim2.fromOffset(142, 16)
    TextLabel_2.FontFace = v4
    TextLabel_2.TextSize = 15
    TextLabel_2.TextColor3 = Color3.fromRGB(170, 170, 175)
    TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel_2.Text = "AUTO"
    TextLabel_2.Parent = Frame
    v4 = Instance.new("Frame")
    v4.Name = "Reload"
    v4.BorderSizePixel = 0
    v4.BackgroundColor3 = Color3.fromRGB(255, 196, 64)
    v4.Position = UDim2.new(0, 0, 1, -3)
    v4.Size = UDim2.new(0, 0, 0, 3)
    v4.Parent = Frame
    local v5 = Instance.new("Frame")
    v5.Name = "Cross"
    v5.AnchorPoint = Vector2.new(0.5, 0.5)
    v5.Position = UDim2.fromScale(0.5, 0.5)
    v5.Size = UDim2.fromOffset(0, 0)
    v5.BackgroundTransparency = 1
    v5.Parent = ScreenGui
    local v6 = {}
    local v7 = {
        Vector2.new(1, 0),
        Vector2.new(-1, 0),
        Vector2.new(0, 1),
        (Vector2.new(0, -1)),
    }
    local v8 = nil
    local v9 = nil

    for i, j in v7, v8, v9 do
        Frame_3 = Instance.new("Frame")
        Frame_3.BorderSizePixel = 0
        Frame_3.BackgroundColor3 = Color3.new(1, 1, 1)
        Frame_3.AnchorPoint = Vector2.new(0.5, 0.5)
        v2 = not (j.X == 0) and UDim2.fromOffset(8, 2) or UDim2.fromOffset(2, 8)
        Frame_3.Size = v2
        UIStroke = Instance.new("UIStroke")
        UIStroke.Color = Color3.new(0, 0, 0)
        UIStroke.Transparency = 0.5
        UIStroke.Thickness = 1
        UIStroke.Parent = Frame_3
        Frame_3.Parent = v5
        v6[i] = {frame = Frame_3, d = j}
    end

    v7 = {}

    for k = 1, 4 do
        v1 = math.rad((k - 1) * 90 + 45)
        Frame_2 = Instance.new("Frame")
        Frame_2.BorderSizePixel = 0
        Frame_2.BackgroundColor3 = Color3.new(1, 1, 1)
        Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame_2.Size = UDim2.fromOffset(9, 2)
        Frame_2.Rotation = (k - 1) * 90 + 45
        Frame_2.Position = UDim2.fromOffset(math.cos(v1) * 11, math.sin(v1) * 11)
        Frame_2.Visible = false
        Frame_2.Parent = v5
        v7[k] = Frame_2
    end

    ScreenGui.Parent = a1:WaitForChild("PlayerGui")

    return {
        gui = ScreenGui,
        count = TextLabel,
        mag = v3,
        note = TextLabel_2,
        bar = v4,
        cross = v5,
        ticks = v6,
        marks = v7,
    }
end

function u25.client()
    -- Line: 547
    -- upvalues: Players (val), hud (val), u25 (val), Net (val), Workspace (val), u46 (ref), Space (val), playAt (val)
    -- upvalues: RunService (val), stepTracers (val)
    local LocalPlayer = Players.LocalPlayer
    local UserInputService = game:GetService("UserInputService")
    local u9 = hud(LocalPlayer)
    local u10 = false
    local u11 = false
    local u12 = false

    local function isFire(a1) -- Line: 554
        local v1 = true

        if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
            v1 = a1.KeyCode == Enum.KeyCode.ButtonR2
        end

        return v1
    end

    UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 557; upvalues: u10 (ref), u11 (ref), u12 (ref)
        if a2 then
            return
        end

        local v1 = true

        if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
            v1 = a1.KeyCode == Enum.KeyCode.ButtonR2
        end

        if v1 then
            u10 = true
            u11 = false

            return
        end

        if a1.KeyCode == Enum.KeyCode.R or a1.KeyCode == Enum.KeyCode.ButtonY then
            u12 = true
        end
    end)

    UserInputService.InputEnded:Connect(function(a1) -- Line: 567; upvalues: u10 (ref)
        local v1 = true

        if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
            v1 = a1.KeyCode == Enum.KeyCode.ButtonR2
        end

        if v1 then
            u10 = false
        end
    end)

    local u28 = setmetatable(
        {},
        {__mode = "k"}
    )
    local u29 = (-1 / 0)
    local u30 = 0
    local u31 = nil
    local u32 = (-1 / 0)
    local u33 = 0
    local u34 = 0
    local u36 = RaycastParams.new()
    u36.FilterType = Enum.RaycastFilterType.Exclude

    local function rounds(a1) -- Line: 583; upvalues: u28 (val), u25 (upval)
        local v1 = u28[a1]

        if v1 == nil then
            local Attribute = a1:GetAttribute("Ammo")
            u28[a1] = not (typeof(Attribute) ~= "number") and Attribute
                or u25.setting(a1, "Magazine")
        end

        return v1
    end

    local function askReload(a1) -- Line: 593; upvalues: u32 (ref), u25 (upval), u28 (val), Net (upval)
        local v1 = os.clock()
        local v2 = v1 - u32

        if not (v2 < 0.5) and not u25.reloading(a1) then
            v2 = u28[a1]

            if v2 == nil then
                local Attribute = a1:GetAttribute("Ammo")
                u28[a1] = not (typeof(Attribute) ~= "number") and Attribute
                    or u25.setting(a1, "Magazine")
            end

            if not (u25.setting(a1, "Magazine") <= v2) then
                u32 = v1
                local IKGun = Net.get("IKGun")

                if IKGun then
                    IKGun:FireServer("reload")
                end
            end
        end
    end

    local function fire(a1, a2)
        -- Line: 605
        -- upvalues: u25 (upval), Workspace (upval), u36 (val), u46 (upval), Space (upval), u33 (ref), Net (upval)
        -- upvalues: u28 (val), u29 (ref)
        local v1 = u25.muzzle(a2)
        local CurrentCamera = Workspace.CurrentCamera

        if v1 == v1 and CurrentCamera then
            local v2 = {}

            if not u46 or not u46.Parent then
                u46 = Instance.new("Folder")
                u46.Name = "IKGunFx"
                u46.Parent = Workspace
            end

            v2[1] = a1
            v2[2] = a2
            v2[3] = u46
            u36.FilterDescendantsInstances = v2
            local v3 = u25.setting(a2, "Range")
            local LookVector = CurrentCamera.CFrame.LookVector
            local v4 = Space.cast(CurrentCamera.CFrame.Position, LookVector * v3, u36)
            local Position = v4 and v4.Position
                or CurrentCamera.CFrame.Position + LookVector * v3
            v4 = Position - v1

            if v4.Magnitude < 1 or (v4.Unit:Dot(LookVector)) < 0.2 then
                v4 = LookVector
            end

            local Unit = v4.Unit
            local v5 = false

            if a1:GetAttribute("IKCam") ~= nil then
                v5 = a1:GetAttribute("IKADS") ~= true
            end

            local v6 = (math.rad((u25.setting(a2, "Spread")))) * (u33 + 1)
            v6 = v6 * (if not v5 then 1 else 2.5) * math.sqrt((math.random()))
            local v7 = math.random() * 2 * 3.141592653589793
            local LookVector_2 = ((CFrame.lookAt(Vector3.new(0, 0, 0), Unit)) * CFrame.Angles(v6 * math.cos(v7), v6 * math.sin(v7), 0)).LookVector
            v7 = Space.cast(v1, LookVector_2 * v3, u36)
            local Position_2 = v7 and v7.Position or v1 + LookVector_2 * v3
            v5 = v7 and u25.victimOf(v7.Instance)

            u25.draw(a2, Position_2, v7 and v7.Normal or -LookVector_2, v7 and v7.Instance, v5 ~= nil)

            v6 = Net.get("IKGun")

            if v6 then
                v6:FireServer("shot", v1, LookVector_2, v5 and v7.Instance or nil)
            end

            local v8 = u28[a2]

            if v8 == nil then
                v7 = a2:GetAttribute("Ammo")
                u28[a2] = not (typeof(v7) ~= "number") and v7 or u25.setting(a2, "Magazine")
            end

            u28[a2] = v8 - 1
            u29 = os.clock()
            u33 = math.min(u33 + 0.35, 2.5)
        end
    end

    task.spawn(function()
        -- Line: 642
        -- upvalues: Net (upval), u25 (upval), u36 (val), u46 (upval), Workspace (upval), Space (upval), u34 (ref)
        -- upvalues: u9 (ref), playAt (upval)
        local v1

        repeat
            if not (Net.get("IKGunFx")) then
                task.wait(0.5)
            end
        until v1

        v1.OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
            -- Line: 650
            -- upvalues: u25 (upval), u36 (upval), u46 (upval), Workspace (upval), Space (upval), u34 (upval)
            -- upvalues: u9 (upval), playAt (upval)
            local v1, v2, v3

            if a1 ~= "shot" then
                if a1 == "hit" then
                    local v4
                    u34 = os.clock() + 0.15
                    v2 = nil
                    v3 = nil

                    for i, j in u9.marks, v2, v3 do
                        v4 = not (a2 ~= true) and Color3.fromRGB(255, 70, 60)
                            or Color3.new(1, 1, 1)
                        j.BackgroundColor3 = v4
                    end

                    return
                end

                if a1 == "reload" then
                    v1 = false

                    if typeof(a2) == "Instance" then
                        v1 = u25.held(a2)
                    end

                    if v1 then
                        local v5
                        _, _, v5 = u25.muzzle(v1)

                        playAt(v5 or v1:IsA("Model") and v1.PrimaryPart or v1, u25.setting(v1, "ReloadSound"), 0.7 * u25.setting(v1, "Volume"), 0)
                    end
                end

                return
            end

            v1 = false

            if typeof(a2) == "Instance" then
                v1 = u25.held(a2)
            end

            if v1 and typeof(a3) == "Vector3" and typeof(a4) == "Vector3" then
                v2 = u36
                v3 = {}

                if not u46 or not u46.Parent then
                    u46 = Instance.new("Folder")
                    u46.Name = "IKGunFx"
                    u46.Parent = Workspace
                end

                v3[1] = a2
                v3[2] = v1
                v3[3] = u46
                v2.FilterDescendantsInstances = v3
                v2 = Space.cast(a3 + a4 * 0.2, -a4 * 0.5, u36)

                u25.draw(v1, a3, a4, v2 and v2.Instance, a5 == true)
            end
        end)
    end)

    RunService:BindToRenderStep(
        "IKGun",
        Enum.RenderPriority.Camera.Value - 9,
        function(a1)
            -- Line: 675
            -- upvalues: stepTracers (upval), u9 (ref), hud (upval), LocalPlayer (val), u25 (upval), u31 (ref)
            -- upvalues: u10 (ref), u12 (ref), u29 (ref), u28 (val), askReload (val), u11 (ref), playAt (upval)
            -- upvalues: Workspace (upval), u30 (ref), fire (val), u33 (ref), u34 (ref)
            local v1, v2, v3, v4, v5
            stepTracers(a1)

            if not u9.gui.Parent then
                u9 = hud(LocalPlayer)
            end

            local Character = LocalPlayer.Character
            local v6 = u25.held(Character)
            u9.gui.Enabled = v6 ~= nil

            if not v6 then
                u31 = nil
                return
            end

            local v7 = os.clock()
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")
            local v8 = Humanoid and 0 < Humanoid.Health
            u31 = if not (Character:GetAttribute("IKAiming") == true) then nil else u31 or v7 or nil
            local Attribute = Character:GetAttribute("IKTestFire")
            local v9 = u10 or Attribute == true

            if Character:GetAttribute("IKTestReload") then
                Character:SetAttribute("IKTestReload", nil)

                u12 = true
            end

            local v10 = u25.reloading(v6)
            local Attribute_2 = v6:GetAttribute("Ammo")

            if typeof(Attribute_2) == "number" and 0.5 < v7 - u29 and not v10 then
                u28[v6] = Attribute_2
            end

            if u12 then
                u12 = false
                askReload(v6)
            end

            local v11 = 60 / math.max(u25.setting(v6, "FireRate"), 1)
            local v12 = u25.setting(v6, "FireMode") ~= "Semi"
            local Attribute_3 = Character:GetAttribute("IKCam")
            local v13 = Character:GetAttribute("IKADS") == true
            local v14 = if Attribute_3 ~= "FPS" then if not Attribute_3 then 0.18 else 0.1 else 0
            local v15 = v8

            if v15 then
                v15 = v5

                if v15 then
                    v15 = u31

                    if v15 then
                        v15 = false

                        if v14 <= v7 - u31 then
                            v15 = not v10

                            if v15 then
                                v15 = true

                                if Attribute_3 ~= "FPS" then
                                    v15 = not u25.offAim[v6]
                                end
                            end
                        end
                    end
                end
            end

            if v9 and v15 then
                if v12 or not u11 then
                    v2 = u28[v6]

                    if v2 == nil then
                        v14 = v6:GetAttribute("Ammo")
                        u28[v6] = not (typeof(v14) ~= "number") and v14
                            or u25.setting(v6, "Magazine")
                    end

                    if not (v2 <= 0) then
                        local Attribute_4

                        if u30 < v7 - v11 then
                            u30 = v7
                        end

                        v8 = 0
                        v1 = a1

                        while u30 <= v7 do
                            v2 = u28[v6]

                            if v2 == nil then
                                Attribute_4 = v6:GetAttribute("Ammo")
                                u28[v6] = not (typeof(Attribute_4) ~= "number") and Attribute_4
                                    or u25.setting(v6, "Magazine")
                            end

                            if not (v2 > 0) or not (v8 < 3) then
                                break
                            end

                            fire(Character, v6)

                            u30 = u30 + v11
                            v8 = v8 + 1
                            u11 = true

                            if not v12 then
                                break
                            end
                        end
                    else
                        if not u11 then
                            _, _, v3 = u25.muzzle(v6)
                            v4 = playAt
                            local v16 = u25.setting(v6, "EmptySound")
                            local v17 = 0.6 * u25.setting(v6, "Volume")

                            v4(v3 or Workspace, v16, v17, 0)
                            askReload(v6)
                        end

                        u11 = true
                    end
                end
            end

            if not v9 then
                u11 = false
            end

            u33 = math.max(u33 - v1 * 3, 0)
            v15 = u25.setting(v6, "Magazine")
            local count = u9.count
            v4 = u28[v6]

            if v4 == nil then
                v11 = v6:GetAttribute("Ammo")
                u28[v6] = not (typeof(v11) ~= "number") and v11 or u25.setting(v6, "Magazine")
            end

            count.Text = tostring((math.max(v4, 0)))
            local count_2 = u9.count
            v3 = u28[v6]

            if v3 == nil then
                v9 = v6:GetAttribute("Ammo")
                u28[v6] = not (typeof(v9) ~= "number") and v9 or u25.setting(v6, "Magazine")
            end

            local v18 = v3 <= math.ceil(v15 * 0.2) and Color3.fromRGB(255, 196, 64)
                or Color3.new(1, 1, 1)
            count_2.TextColor3 = v18
            u9.mag.Text = "/ " .. v15
            local note = u9.note

            if not v10 then
                v3 = u28[v6]

                if v3 == nil then
                    v15 = v6:GetAttribute("Ammo")
                    u28[v6] = not (typeof(v15) ~= "number") and v15
                        or u25.setting(v6, "Magazine")
                end

                v18 = if not (v3 <= 0) then if not v12 then "SEMI" else "AUTO" else "EMPTY"
            else
                v18 = "RELOADING"
            end

            note.Text = v18
            u9.bar.Size = UDim2.new(v10 or 0, 0, 0, 3)
            local cross = u9.cross

            if Attribute_3 == nil then
                v18 = false

                if Attribute_3 == nil then
                    v18 = v5
                end
            else
                v3 = false

                if Attribute_3 == "FPS" then
                    v3 = v13
                end

                v18 = not v3

                if not v18 then
                    v18 = false

                    if Attribute_3 == nil then
                        v18 = v5
                    end
                end
            end

            cross.Visible = v18
            v2 = u33 * 6 + 6
            v12 = v2 * (if not Attribute_3 then 1 else if v13 then 1 else 1.6)

            for i, j in u9.ticks do
                j.frame.Position = UDim2.fromOffset(j.d.X * (v12 + 4), j.d.Y * (v12 + 4))
            end

            v13 = v7 < u34

            for k, n in u9.marks do
                n.Visible = v13
            end
        end
    )
end

return u25