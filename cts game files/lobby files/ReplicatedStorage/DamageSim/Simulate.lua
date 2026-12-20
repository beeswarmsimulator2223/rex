-- Script path: game:GetService("ReplicatedStorage").DamageSim.Simulate
-- Decompile time: 78.67 ms

local u0 = {}
local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local VehicleModuleScripts = ReplicatedStorage:WaitForChild("VehicleModuleScripts")
local temp = script.Parent:WaitForChild("temp")
local crewtbl = require(ReplicatedStorage:WaitForChild("crewtbl"))
local Notification = require(ReplicatedStorage:WaitForChild("Notification"))
local Notifications = (LocalPlayer.PlayerGui:WaitForChild("Notifications")):WaitForChild("Notifications")
local u58 = {
    "CritSound",
    "ReplicatorShellHit",
    "ReplicatorShellMark",
    "ReplicatorShellPos",
    "ReplicatorATGMPos",
    "ReplicatorHit",
    "ReplicatorHE",
    "ReplicateDmgInd",
    "mongus",
    "atgm_d",
    "atgm_i",
    "dr",
}
local u71 = {HE = true, HESH = true, HEAT = true, ATGM = true}
local u72 = {AP = true, APHE = true, APDS = true, APFSDS = true}
local u73 = {HE = 12, HESH = 12, APHE = 150}
local u78 = BrickColor.new(1, 0.533333, 0)
local u83 = BrickColor.new(0.99, 0.91, 0.55)
local u88 = Color3.fromRGB(255, 225, 52)
local u93 = Color3.new(0.470588, 0.470588, 0.470588)
local u98 = Color3.new(1, 0, 0)
local u103 = Color3.new(0, 0, 1)
local u104 = {
    "LuaSourceContainer",
    "JointInstance",
    "Constraint",
    "WeldConstraint",
    "NoCollisionConstraint",
    "BodyMover",
    "ParticleEmitter",
    "Trail",
    "Beam",
    "Light",
    "Sound",
    "GuiBase",
    "Decal",
    "Highlight",
    "Fire",
    "Smoke",
}
local u121 = nil
local u122 = 0

local function standIn(a1, a2) -- Line: 97
    local Name = a1.Name
    a1.Name = Name .. "_PenSim"
    local v1 = a2 or Instance.new(a1.ClassName)
    v1.Name = Name
    v1.Parent = a1.Parent

    return {real = a1, dummy = v1, name = Name}
end

local u124 = nil
local u125 = false

local function loadLive()
    -- Line: 112
    -- upvalues: u125 (ref), u124 (ref), VehicleModuleScripts (val), ReplicatedStorage (val), temp (val)
    while u125 do
        task.wait()
    end

    if u124 then
        return u124
    end

    u125 = true
    local _shared = shared
    local turretConns = shared.turretConns or {}
    _shared.turretConns = turretConns
    local u12 = {}
    local u13 = nil
    local success, err = pcall(function()
        -- Line: 126
        -- upvalues: VehicleModuleScripts (upval), ReplicatedStorage (upval), u13 (ref), u12 (val)
        local Name_2, v1, v2
        local v3 = {}

        for i, j in {
            "HitCam",
            "Damage",
            "OnHit",
            "OnHitHE",
            "HitFX",
            "HitFXHE",
            "TrajectoryShared",
            "InFlightSeeker",
            "GuidanceHandler",
        } do
            v3[j] = (require(VehicleModuleScripts[j]))
        end

        if VehicleModuleScripts:FindFirstChild("KillcamTrace") then
            require(VehicleModuleScripts.KillcamTrace)
        end

        for k, n in {"RoPID", "SyncedPhysicsClock", "MultModule"} do
            require(ReplicatedStorage[n])
        end

        u13 = VehicleModuleScripts.Trajectory:Clone()
        u13.Name = "PenSimTrajectory"
        local GuiCreator = VehicleModuleScripts.GuiCreator
        local v4 = script.Parent.GuiStub:Clone()
        local Name = GuiCreator.Name
        GuiCreator.Name = Name .. "_PenSim"
        local v5 = v4 or Instance.new(GuiCreator.ClassName)
        v5.Name = Name
        v5.Parent = GuiCreator.Parent

        table.insert(
            u12,
            {real = GuiCreator, dummy = v5, name = Name}
        )

        for m, i5 in {"Mookata", "aou"} do
            v2 = ReplicatedStorage:FindFirstChild(i5)

            if v2 then
                Name_2 = v2.Name
                v2.Name = Name_2 .. "_PenSim"
                v1 = Instance.new(v2.ClassName)
                v1.Name = Name_2
                v1.Parent = v2.Parent

                table.insert(
                    u12,
                    {real = v2, dummy = v1, name = Name_2}
                )
            end
        end

        u13.Parent = VehicleModuleScripts
        v3.Trajectory = require(u13)

        return v3
    end)

    for i, j in u12 do
        j.dummy.Parent = temp
        j.real.Name = j.name
    end

    u125 = false

    if not success then
        if u13 then
            u13:Destroy()
        end

        error(err, 0)
    end

    return err
end

local function ghost(a1) -- Line: 174
    a1.Anchored = true
    a1.CanCollide = false
    a1.CanTouch = false
    a1.CanQuery = false
    a1.CollisionGroup = "1IGNORED"
end

local function drawImpact(a1, a2) -- Line: 182; upvalues: TweenService (val), Debris (val)
    local v1 = a2 * 0.00357
    local v2 = math.max(a2 / 200, 0.3)
    local Part = Instance.new("Part")
    Part.Shape = Enum.PartType.Ball
    Part.Material = Enum.Material.Neon
    Part.Color = Color3.fromRGB(255, 163, 83)
    Part.Size = Vector3.new(1, 1, 1) * v1
    Part.Position = a1
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanTouch = false
    Part.CanQuery = false
    Part.CollisionGroup = "1IGNORED"
    Part.Parent = workspace.Projectiles

    TweenService:Create(
        Part,
        TweenInfo.new(v2),
        {Transparency = 1, Size = Vector3.new(1, 1, 1) * v1 * 10}
    ):Play()

    Debris:AddItem(Part, v2)
end

local function cylinder(a1, a2, a3) -- Line: 197
    local Magnitude = (a2 - a1).Magnitude
    local Part = Instance.new("Part")
    Part.Shape = Enum.PartType.Cylinder
    Part.Size = Vector3.new(Magnitude, a3, a3)
    Part.CFrame = (CFrame.lookAt(a1, a2)) * CFrame.new(0, 0, -Magnitude / 2)
        * CFrame.Angles(0, 1.5707963267948966, 0)
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanTouch = false
    Part.CanQuery = false
    Part.CollisionGroup = "1IGNORED"

    return Part
end

local function drawLine(a1, a2, a3, a4, a5) -- Line: 207; upvalues: cylinder (val)
    if (a2 - a1).Magnitude < 0.001 then
        return
    end

    local v1 = cylinder(a1, a2, a3)
    v1.Material = Enum.Material.Neon
    v1.Color = a4
    v1.Transparency = a5 or 0
    local Highlight = Instance.new("Highlight")
    Highlight.FillColor = a4
    Highlight.FillTransparency = 0.5
    Highlight.OutlineTransparency = 0.7
    Highlight.Parent = v1
    v1.Parent = workspace.VehiclesSim
end

local function drawSpall(a1, a2, a3, a4)
    -- Line: 224
    -- upvalues: u124 (ref), cylinder (val), u78 (val), u83 (val), u88 (val)
    if _G.showballistics and not ((a3 - a2).Magnitude <= 0.0001) then
        local Highlight, v1

        if a4 then
            if not a1.spall then
                a1.spall = Instance.new("Model")
                a1.spall.Name = "Shrapnel"
            end

            v1 = cylinder(a2 - Vector3.new(0, 1500, 0), a3 - Vector3.new(0, 1500, 0), 0.08)
            v1.Material = Enum.Material.SmoothPlastic
            v1.BrickColor = if not a4 then u83 else u78
            v1.EnableFluidForces = false
            Highlight = Instance.new("Highlight")
            Highlight.FillColor = if not a4 then u83.Color else u88
            Highlight.FillTransparency = 0.5
            Highlight.OutlineTransparency = 1
            Highlight.Adornee = v1
            Highlight.Parent = v1
            v1.Parent = a1.spall

            return
        end

        if not (40 <= a1.inertSpall) and u124.Damage.shouldShowNonDamagingSpall() then
            a1.inertSpall = a1.inertSpall + 1

            if not a1.spall then
                a1.spall = Instance.new("Model")
                a1.spall.Name = "Shrapnel"
            end

            v1 = cylinder(a2 - Vector3.new(0, 1500, 0), a3 - Vector3.new(0, 1500, 0), 0.08)
            v1.Material = Enum.Material.SmoothPlastic
            v1.BrickColor = if not a4 then u83 else u78
            v1.EnableFluidForces = false
            Highlight = Instance.new("Highlight")
            Highlight.FillColor = if not a4 then u83.Color else u88
            Highlight.FillTransparency = 0.5
            Highlight.OutlineTransparency = 1
            Highlight.Adornee = v1
            Highlight.Parent = v1
            v1.Parent = a1.spall
        end
    end
end

local function drawDamage(a1, a2, a3) -- Line: 253
    local v1, v2
    local v3 = if not ((if not (a3 > 0) then 0 else a2 / a3) <= 0) then
        Color3.fromHSV(math.min(v1, 1) / 3, 1, 1)
    else
        Color3.fromRGB(61, 1, 1)
    v1 = a1:FindFirstChild("DamageHL")

    if not v1 then
        v1 = Instance.new("Highlight")
        v1.Name = "DamageHL"

        v1:AddTag("SimHL")
    end

    v1.FillColor = v3
    v1.OutlineColor = v3
    v1.FillTransparency = if not v2 then 0.5 else 0.4
    v1.OutlineTransparency = if not v2 then 0.7 else 0.15
    v1.Parent = a1

    if not a1:GetAttribute("OrigTransparency") then
        a1:SetAttribute("OrigTransparency", a1.Transparency)
    end

    a1.Transparency = 0
end

local function safely(a1, ...) -- Line: 277
    local success, err = pcall(a1, ...)

    if not success then
        warn("[PenSim] " .. tostring(err))
    end
end

local function later(a1, a2, ...) -- Line: 285
    table.insert(a1.toShow, (table.pack(a2, ...)))
end

local function valueOf(a1, a2, a3) -- Line: 292
    local v1 = a1:FindFirstChild(a2)

    if v1 then
        return v1.Value
    end

    return a3
end

local function setValue(a1, a2, a3) -- Line: 300
    local v1 = a1:FindFirstChild(a2)

    if not v1 then
        v1 = Instance.new("NumberValue")
        v1.Name = a2
        v1.Parent = a1
    end

    v1.Value = a3
end

local function speedOf(a1) -- Line: 310
    return a1.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1)
end

local function missileAttribute(a1, a2) -- Line: 314; upvalues: VehicleModuleScripts (val)
    local ATGMType = a1:FindFirstChild("ATGMType")
    local v1 = ATGMType and VehicleModuleScripts.ATGMTypes:FindFirstChild(ATGMType.Value)
    local v2 = v1 and v1:GetAttribute(a2)

    if v2 == nil then
        v2 = a1:GetAttribute(a2)
    end

    return v2
end

local function isKineticMissile(a1) -- Line: 324; upvalues: VehicleModuleScripts (val)
    local v1 = false

    if a1.Name == "ATGM" then
        local ATGMType = a1:FindFirstChild("ATGMType")
        local v2 = ATGMType and VehicleModuleScripts.ATGMTypes:FindFirstChild(ATGMType.Value)
        local v3 = v2 and v2:GetAttribute("Kinetic")

        if v3 == nil then
            v3 = a1:GetAttribute("Kinetic")
        end

        v1 = v3 == true
    end

    return v1
end

local function missileSpeedAt(a1, a2) -- Line: 329; upvalues: VehicleModuleScripts (val)
    local v1 = a1.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1)
    local LaunchVelocity = a1:FindFirstChild("LaunchVelocity")
    local Value = if not LaunchVelocity then 0 else LaunchVelocity.Value
    local ATGMType = a1:FindFirstChild("ATGMType")
    local v2 = ATGMType and VehicleModuleScripts.ATGMTypes:FindFirstChild(ATGMType.Value)
    local v3 = v2 and v2:GetAttribute("AccelTime")

    if v3 == nil then
        v3 = a1:GetAttribute("AccelTime")
    end

    if not v3 then
        v3 = math.sqrt(v1) / 8
    end

    local v4 = math.max(v3, 0.01)
    local v5 = Value * 3.57
    local ActivationTime = a1:FindFirstChild("ActivationTime")
    v3 = v5 * (if not ActivationTime then 0 else ActivationTime.Value)
    v5 = math.min(Value, v1)
    v2 = 0

    while v3 < a2 * 3.57 do
        if not (v5 < v1) then
            break
        end

        v2 = v2 + 0.016666666666666666
        v5 = v1 * math.clamp(v2 / v4 + Value / v1, 0, 1)
        v3 = v3 + v5 * 3.57 * 0.016666666666666666
    end

    return v5
end

function u0.PenetrationAt(a1, a2) -- Line: 344; upvalues: VehicleModuleScripts (val), missileSpeedAt (val), u71 (val)
    local v1, v2, v3
    local Value = a1.Penetration.Value
    local v4 = false

    if a1.Name == "ATGM" then
        local ATGMType = a1:FindFirstChild("ATGMType")
        v2 = ATGMType and VehicleModuleScripts.ATGMTypes:FindFirstChild(ATGMType.Value)
        v1 = v2 and v2:GetAttribute("Kinetic")

        if v1 == nil then
            v1 = a1:GetAttribute("Kinetic")
        end

        v4 = v1 == true
    end

    if v4 then
        return Value
            * math.clamp((missileSpeedAt(a1, a2)) / (a1.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1)), 0, 1)
                ^ 2
    end

    if u71[a1.Name] then
        return Value
    end

    local Value_3 = a1.Parent.Parent.GunCaliber.Value
    v1 = a1.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1) * 3.57
        * 0.016666666666666666
    local v5 = a2 * 3.57
    v2 = 0

    while v2 < v5 do
        if not (v1 > 0) then
            break
        end

        v2 = math.min(v2 + v1, v5)
        v3 = Value_3 / 3

        if a1.Name == "APFSDS" or a1.Name == "APDS" or Value < v3 then
            v3 = 0
        end

        Value = math.max(Value - Value * v2 / (12000 * Value_3), v3)
    end

    return Value
end

local function missileInFlight(a1, a2) -- Line: 370; upvalues: VehicleModuleScripts (val), missileSpeedAt (val)
    local v1 = a1.Parent.Parent:Clone()
    local v2 = v1[a1.Parent.Name][a1.Name]
    local ActivationTime = v2:FindFirstChild("ActivationTime")

    if not ActivationTime then
        ActivationTime = Instance.new("NumberValue")
        ActivationTime.Name = "ActivationTime"
        ActivationTime.Parent = v2
    end

    ActivationTime.Value = 0
    local v3 = false

    if a1.Name == "ATGM" then
        local ATGMType = a1:FindFirstChild("ATGMType")
        local v4 = ATGMType and VehicleModuleScripts.ATGMTypes:FindFirstChild(ATGMType.Value)
        local v5 = v4 and v4:GetAttribute("Kinetic")

        if v5 == nil then
            v5 = a1:GetAttribute("Kinetic")
        end

        v3 = v5 == true
    end

    local v6 = if not v3 then
        a1.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1)
    else
        missileSpeedAt(a1, a2)
    local LaunchVelocity = v2:FindFirstChild("LaunchVelocity")

    if not LaunchVelocity then
        LaunchVelocity = Instance.new("NumberValue")
        LaunchVelocity.Name = "LaunchVelocity"
        LaunchVelocity.Parent = v2
    end

    LaunchVelocity.Value = v6

    return v2, v1
end

local function ensure(a1, a2, a3) -- Line: 381
    local v1 = a1:FindFirstChild(a3)

    if not v1 then
        v1 = Instance.new(a2)
        v1.Name = a3
        v1.Parent = a1
    end

    return v1
end

local function isStripped(a1) -- Line: 391; upvalues: u104 (val)
    if a1.Name == "zonky" then
        return true
    end

    for i, j in u104 do
        if a1:IsA(j) then
            return true
        end
    end

    return false
end

local function buildTarget(a1, a2) -- Line: 404; upvalues: u104 (val), crewtbl (val)
    local Attribute, Attribute_2, Hull_2, Model, Turret, v1, v2, v3, v4, v5, v6, v7, v8
    local shown = a1.shown

    for i, j in a2:GetDescendants() do
        if j:IsA("BasePart") then
            j:SetAttribute("PartRef", i)

            shown[i] = j
        end
    end

    local Archivable = a2.Archivable
    a2.Archivable = true
    local v9 = a2:Clone()
    a2.Archivable = Archivable
    local v10 = Instance.new("Actor")
    v10.Name = "ChassisPenSimTarget"

    table.insert(a1.temporary, v10)

    for k, n in a2:GetAttributes() do
        v10:SetAttribute(k, n)
    end

    for m, i5 in {"Dead", "BOT", "team"} do
        v10:SetAttribute(i5, nil)
    end

    v10:SetAttribute("Owner", "PenSimTarget")
    v10:SetAttribute("Server", true)

    for i6, i7 in v9:GetChildren() do
        i7.Parent = v10
    end

    v9:Destroy()

    local v11 = a1

    for i8, i9 in v10:GetDescendants() do
        if i9.Name ~= "zonky" then
            for i10, i11 in u104 do
                if i9:IsA(i11) then
                    if false then
                        for i12, i13 in i9:GetTags() do
                            i9:RemoveTag(i13)
                        end

                        if i9:IsA("BasePart") then
                            i9.Anchored = true
                            i9.CFrame = i9.CFrame + Vector3.new(0, 1500, 0)

                            i9:SetAttribute("Owner", "PenSimTarget")
                            i9:SetAttribute("Server", true)
                            i9:SetAttribute("team", nil)

                            v9 = i9:GetAttribute("Health")

                            if v9 and not i9:GetAttribute("TotalHealth") then
                                i9:SetAttribute("TotalHealth", v9)
                            end
                        elseif i9:IsA("Model") and i9.Name == "APS" then
                            if not _G.apstoggle then
                                i9.Name = "APS (off)"
                            else
                                i9:SetAttribute("LastFiredTime", nil)

                                v11.aps[i9] = i9:GetAttribute("Charges") or 0
                            end
                        end
                    else
                        i9:Destroy()
                    end

                    break
                end
            end

            v8 = false
        else
            v8 = true
        end

        if not v8 then
            for i14, i15 in i9:GetTags() do
                i9:RemoveTag(i15)
            end

            if i9:IsA("BasePart") then
                i9.Anchored = true
                i9.CFrame = i9.CFrame + Vector3.new(0, 1500, 0)

                i9:SetAttribute("Owner", "PenSimTarget")
                i9:SetAttribute("Server", true)
                i9:SetAttribute("team", nil)

                v9 = i9:GetAttribute("Health")

                if v9 and not i9:GetAttribute("TotalHealth") then
                    i9:SetAttribute("TotalHealth", v9)
                end
            elseif i9:IsA("Model") and i9.Name == "APS" then
                if not _G.apstoggle then
                    i9.Name = "APS (off)"
                else
                    i9:SetAttribute("LastFiredTime", nil)

                    v11.aps[i9] = i9:GetAttribute("Charges") or 0
                end
            end
        else
            i9:Destroy()
        end
    end

    local v12 = assert(v10:FindFirstChild("HullNode"), "the vehicle has no HullNode")
    v12:SetAttribute("waaa", "happy")
    v12:SetAttribute("Owner", "PenSimTarget")
    v12:SetAttribute("Server", true)

    v10.PrimaryPart = v12
    v11.air = if v10:GetAttribute("heli") then true else not not v10:GetAttribute("plane")
    local v13 = {"Hull", "Turret", "Gun"}
    local v14 = nil
    local v15 = nil

    for i16, i17 in v13, v14, v15 do
        v1 = v10:FindFirstChild(i17)

        if not v1 then
            v1 = Instance.new("Folder")
            v1.Name = i17
            v1.Parent = v10
        end

        v3 = i17 .. "Str"
        v2 = v10:FindFirstChild(v3)

        if not v2 then
            v2 = Instance.new("StringValue")
            v2.Name = v3
            v2.Parent = v10
        end

        if not v1:FindFirstChild(v2.Value) then
            Model = v1:FindFirstChildWhichIsA("Model")

            if not Model then
                v2.Value = "None"

                if not v1:FindFirstChild("None") then
                    v4 = Instance.new("Model")
                    v4.Name = "None"
                    v4.Parent = v1
                end
            else
                v2.Value = Model.Name
            end
        end

        if i17 ~= "Gun" and not v11.air then
            v4 = v1[v2.Value]
            v3 = v4:FindFirstChild("Config")

            if not v3 then
                v3 = Instance.new("Folder")
                v3.Name = "Config"
                v3.Parent = v4
            end

            v4 = v3:FindFirstChild(i17 .. "Weight")

            if not v4 then
                v5 = i17 .. "Weight"
                v6 = v3:FindFirstChild(v5)

                if not v6 then
                    v6 = Instance.new("NumberValue")
                    v6.Name = v5
                    v6.Parent = v3
                end

                v6.Value = 1
            else
                v11.weight[i17] = v4.Value
            end
        end
    end

    v13 = v10.Hull:FindFirstChild(v10.HullStr.Value)
    local TrackWidth = v13
        and not v11.air
            and not v13:GetAttribute("Wheeled") and v13.Config:FindFirstChild("TrackWidth")
    v13 = false

    for i18, i19 in v10:GetDescendants() do
        if i19:IsA("BasePart") then
            Hull_2 = v10.Hull
            v3 = i19:IsDescendantOf(Hull_2)
            Turret = v10.Turret
            v4 = i19:IsDescendantOf(Turret)

            if TrackWidth and v3 and string.find(i19.Name, "Track") then
                v7 = TrackWidth.Value * 100
                i19:SetAttribute("Health", v7)

                v7 = TrackWidth.Value * 100
                i19:SetAttribute("TotalHealth", v7)
            end

            Attribute = i19:GetAttribute("TotalHealth")

            if Attribute then
                v13 = true
                Attribute_2 = i19:GetAttribute("PartRef")

                if Attribute_2 and i19:GetAttribute("Health") then
                    v11.modules[Attribute_2] = {
                        health = i19:GetAttribute("Health"),
                        total = Attribute,
                        crew = table.find(crewtbl, i19.Name) ~= nil,
                        hull = v3,
                        turret = v4,
                    }
                end
            end
        end
    end

    if not v13 then
        v12:SetAttribute("PartRef", 0)
        v12:SetAttribute("TotalHealth", 0)
    end

    v10.Parent = workspace.Vehicles

    return v10
end

local u146 = nil

local function getShooter() -- Line: 531; upvalues: u146 (ref)
    if not u146 then
        local v1, v2
        u146 = Instance.new("Model")
        u146.Name = "PenSimShooter"
        local v3 = u146
        local v4 = v3:FindFirstChild("HullNode")

        if not v4 then
            v4 = Instance.new("Part")
            v4.Name = "HullNode"
            v4.Parent = v3
        end

        v4.Anchored = true

        for i, j in {"HullStr", "TurretStr", "GunStr"} do
            v1 = u146

            if not v1:FindFirstChild(j) then
                v2 = Instance.new("StringValue")
                v2.Name = j
                v2.Parent = v1
            end
        end
    end

    return u146
end

local function apsFired(a1) -- Line: 546
    for i, j in a1.aps do
        if (i:GetAttribute("Charges") or 0) < j then
            return true
        end
    end

    return false
end

local function noteAPS(a1, a2)
    -- Line: 555
    -- upvalues: apsFired (val), u72 (val), later (val), Notification (val), Notifications (val)
    if not a1.apsNoted and apsFired(a1) then
        a1.apsNoted = true
        local v1 = ""

        if type(a2) == "number" and u72[a1.name] then
            v1 = (" -%*mm"):format((math.floor(a1.pen - a2)))
        end

        later(
            a1,
            Notification.New,
            Notifications,
            "Shell intercepted by APS!" .. v1,
            false,
            {TextColor3 = Color3.fromRGB(234, 234, 234)}
        )
    end
end

local function reached(a1, a2)
    -- Line: 567
    -- upvalues: later (val), drawImpact (val), drawLine (val), u93 (val), u103 (val), u98 (val)
    local v1 = a2 - Vector3.new(0, 1500, 0)
    later(a1, drawImpact, v1, a1.caliber)

    if not a1.lastHit then
        a1.landing = v1
        later(a1, drawLine, a1.eye, v1, 0.05, u93, 0.5)
    elseif not a1.ricocheting then
        later(a1, drawLine, a1.lastHit, v1, 0.2, u98)
    else
        later(a1, drawLine, a1.lastHit, v1, 0.1, u103)
    end

    a1.lastHit = v1
end

local function hook(a1, a2, a3, a4) -- Line: 581
    local v1 = a2[a3]

    if type(v1) == "function" then
        table.insert(
            a1.hooks,
            {tbl = a2, key = a3, real = v1}
        )

        a2[a3] = (a4(v1))
    end
end

local function ignored() -- Line: 589
    return function() -- Line: 590
    end
end

local function installHooks(a1)
    -- Line: 593
    -- upvalues: u124 (ref), safely (val), drawSpall (val), ignored (val), noteAPS (val), reached (val)
    local createImpactFX, createSound, v1
    local Damage_2 = u124.Damage

    local function v2(a1_2) -- Line: 594; upvalues: a1 (val), safely (upval), drawSpall (upval)
        return function(a1_3, a2, a3, a4, a5, ...)
            -- Line: 595
            -- upvalues: a1_2 (val), a1 (upval), safely (upval), drawSpall (upval)
            local v1 = a1_2(a1_3, a2, a3, a4, a5, ...)
            a1.damage[v1] = true
            local v2 = false

            if a5 ~= nil then
                v2 = 0 < (a5:GetAttribute("Health") or 0)
            end

            if v2 then
                _G.didhit = true
            end

            if not a3 then
                safely(drawSpall, a1, a1_3, a2, v2)
            end

            return v1
        end
    end

    local Damage = Damage_2.Damage

    if type(Damage) == "function" then
        table.insert(
            a1.hooks,
            {key = "Damage", tbl = Damage_2, real = Damage}
        )

        function Damage_2.Damage(a1_2, a2, a3, a4, a5, ...)
            -- Line: 595
            -- upvalues: Damage (val), a1 (val), safely (upval), drawSpall (upval)
            local v1 = Damage(a1_2, a2, a3, a4, a5, ...)
            a1.damage[v1] = true
            local v2 = false

            if a5 ~= nil then
                v2 = 0 < (a5:GetAttribute("Health") or 0)
            end

            if v2 then
                _G.didhit = true
            end

            if not a3 then
                safely(drawSpall, a1, a1_2, a2, v2)
            end

            return v1
        end
    end

    local Damage_3 = u124.Damage

    function v2(a1_2) -- Line: 609; upvalues: a1 (val)
        return function(a1_3) -- Line: 610; upvalues: a1_2 (val), a1 (upval)
            local v1 = a1_2(a1_3)
            a1.direct[a1_3] = true

            table.insert(a1.packets, v1)

            return v1
        end
    end

    local takeUnsent = Damage_3.takeUnsent

    if type(takeUnsent) == "function" then
        table.insert(
            a1.hooks,
            {key = "takeUnsent", tbl = Damage_3, real = takeUnsent}
        )

        function Damage_3.takeUnsent(a1_2) -- Line: 610; upvalues: takeUnsent (val), a1 (val)
            local v1 = takeUnsent(a1_2)
            a1.direct[a1_2] = true

            table.insert(a1.packets, v1)

            return v1
        end
    end

    local HitCam = u124.HitCam

    function v2() -- Line: 618; upvalues: u124 (upval)
        return function(a1) -- Line: 619; upvalues: u124 (upval)
            local v1
            local v2 = u124.HitCam.findLiveChassis("Chassis" .. tostring((a1:GetAttribute("Owner"))), a1)
            _, v1 = u124.HitCam.acquireSim(v2)

            if not v1 then
                return {}, nil, {}, {}
            end

            return v1.moduleReal, nil, v1.moduleReal, v1.moduleRealSim
        end
    end

    local HitCam_2 = HitCam.HitCam

    if type(HitCam_2) == "function" then
        table.insert(
            a1.hooks,
            {key = "HitCam", tbl = HitCam, real = HitCam_2}
        )

        function HitCam.HitCam(a1) -- Line: 619; upvalues: u124 (upval)
            local v1
            local v2 = u124.HitCam.findLiveChassis("Chassis" .. tostring((a1:GetAttribute("Owner"))), a1)
            _, v1 = u124.HitCam.acquireSim(v2)

            if not v1 then
                return {}, nil, {}, {}
            end

            return v1.moduleReal, nil, v1.moduleReal, v1.moduleRealSim
        end
    end

    local HitCam_3 = u124.HitCam
    local prewarmShot = HitCam_3.prewarmShot

    if type(prewarmShot) == "function" then
        table.insert(
            a1.hooks,
            {key = "prewarmShot", tbl = HitCam_3, real = prewarmShot}
        )

        function HitCam_3.prewarmShot() -- Line: 590
        end
    end

    for i, j in {u124.OnHit, u124.OnHitHE} do
        function v1(a1_2) -- Line: 631; upvalues: safely (upval), noteAPS (upval), a1 (val), reached (upval)
            return function(a1_3, a2, a3, ...)
                -- Line: 632
                -- upvalues: a1_2 (val), safely (upval), noteAPS (upval), a1 (upval), reached (upval)
                local v1, v2, v3, v4, v5 = a1_2(a1_3, a2, a3, ...)
                safely(noteAPS, a1, a3)
                safely(reached, a1, a2)

                a1.ricocheting = if v5 ~= "Ricochet" then nil else v3

                return v1, v2, v3, v4, v5
            end
        end

        local PenArmour = j.PenArmour

        if type(PenArmour) == "function" then
            table.insert(
                a1.hooks,
                {key = "PenArmour", tbl = j, real = PenArmour}
            )

            function j.PenArmour(a1_2, a2, a3, ...)
                -- Line: 632
                -- upvalues: PenArmour (val), safely (upval), noteAPS (upval), a1 (val), reached (upval)
                local v1, v2, v3, v4, v5 = PenArmour(a1_2, a2, a3, ...)
                safely(noteAPS, a1, a3)
                safely(reached, a1, a2)

                a1.ricocheting = if v5 ~= "Ricochet" then nil else v3

                return v1, v2, v3, v4, v5
            end
        end
    end

    local v3 = {u124.HitFX, u124.HitFXHE}
    v2 = nil
    local v4 = nil

    for k, n in v3, v2, v4 do
        function v1() -- Line: 642; upvalues: a1 (val), safely (upval), reached (upval)
            return function(a1_2) -- Line: 643; upvalues: a1 (upval), safely (upval), reached (upval)
                if not a1.lastHit then
                    safely(reached, a1, a1_2.WorldPosition)
                end
            end
        end

        createImpactFX = n.createImpactFX

        if type(createImpactFX) == "function" then
            table.insert(
                a1.hooks,
                {key = "createImpactFX", tbl = n, real = createImpactFX}
            )

            function n.createImpactFX(a1_2) -- Line: 643; upvalues: a1 (val), safely (upval), reached (upval)
                if not a1.lastHit then
                    safely(reached, a1, a1_2.WorldPosition)
                end
            end
        end

        createSound = n.createSound

        if type(createSound) == "function" then
            table.insert(
                a1.hooks,
                {key = "createSound", tbl = n, real = createSound}
            )

            function n.createSound() -- Line: 590
            end
        end
    end
end

local function removeHooks(a1) -- Line: 654
    local v1

    for i = #a1.hooks, 1, -1 do
        v1 = a1.hooks[i]
        v1.tbl[v1.key] = v1.real
    end

    table.clear(a1.hooks)
end

local function mute(a1) -- Line: 663; upvalues: u58 (val), ReplicatedStorage (val)
    local Name, muted, v1, v2

    for i, j in u58 do
        v2 = ReplicatedStorage:FindFirstChild(j)

        if v2 then
            muted = a1.muted
            Name = v2.Name
            v2.Name = Name .. "_PenSim"
            v1 = Instance.new(v2.ClassName)
            v1.Name = Name
            v1.Parent = v2.Parent

            table.insert(
                muted,
                {real = v2, dummy = v1, name = Name}
            )
        end
    end
end

local function unmute(a1) -- Line: 672
    for i, j in a1.muted do
        j.dummy:Destroy()

        j.real.Name = j.name
    end

    table.clear(a1.muted)
end

local function overpressureKills(a1, a2, a3) -- Line: 683; upvalues: u73 (val)
    local v1 = u73[a1.name]
    local Hull = a1.weight.Hull
    local Turret = a1.weight.Turret

    if v1 and Hull and Turret and a1.lastHit then
        local v2
        local v3 = (a1.caliber / 40) ^ 3 * a1.shellFolder.ExplosiveMult.Value / v1
        local Magnitude = (a1.lastHit + Vector3.new(0, 1500, 0) - a1.centre).Magnitude

        if a2 then
            v2 = true

            if not (Hull * 1.5 < v3) then
                if not a3 then
                    v2 = false

                    if Hull * 1.5 < v3 then
                        v2 = Magnitude * 2.5 < v3
                    end
                else
                    v2 = true

                    if not (Turret * 3 < v3) then
                        v2 = false

                        if Hull * 1.5 < v3 then
                            v2 = Magnitude * 2.5 < v3
                        end
                    end
                end
            end
        elseif not a3 then
            v2 = false

            if Hull * 1.5 < v3 then
                v2 = Magnitude * 2.5 < v3
            end
        else
            v2 = true

            if not (Turret * 3 < v3) then
                v2 = false

                if Hull * 1.5 < v3 then
                    v2 = Magnitude * 2.5 < v3
                end
            end
        end

        return v2
    end

    return false
end

local function showResult(a1)
    -- Line: 696
    -- upvalues: safely (val), overpressureKills (val), drawDamage (val), drawLine (val), u103 (val)
    local n, v1, v2, v3

    for i, j in a1.toShow do
        n = j.n
        safely(table.unpack(j, 1, n))
    end

    local packets = a1.packets

    for k in a1.damage do
        if not a1.direct[k] then
            table.insert(packets, k)
        end
    end

    local v4 = false
    local v5 = false
    local v6 = {}
    local v7 = nil
    local v8 = nil
    local v9 = a1

    for n2, m in packets, v7, v8 do
        v1 = nil
        v2 = nil

        for i5, i6 in m, v1, v2 do
            v3 = v9.modules[i5]

            if v3 then
                v3.health = math.max(v3.health + math.modf(i6), 0)
                v6[i5] = true
                v4 = v4 or v3.hull
                v5 = v5 or v3.turret
            end
        end
    end

    if next(v6) and overpressureKills(v9, v4, v5) then
        for i7, i8 in v9.modules do
            if i8.crew then
                i8.health = 0
                v6[i7] = true
            end
        end
    end

    for i9 in v6 do
        v5 = v9.shown[i9]

        if v5 and v5.Parent then
            drawDamage(v5, v9.modules[i9].health, v9.modules[i9].total)
        end
    end

    if v9.ricocheting and v9.lastHit then
        v6 = RaycastParams.new()
        v6.ExcludeInstances = {workspace.Projectiles, workspace.VehiclesGarage, workspace.VehiclesSim}
        v4 = v9.ricocheting.Unit * 100
        local v10 = workspace:Raycast(v9.lastHit, v4, v6)

        drawLine(v9.lastHit, v10 and v10.Position or v9.lastHit + v4, 0.1, u103)
    end

    if v9.spall then
        v9.spall.Parent = workspace.ViewportF
    end
end

local function settle(a1) -- Line: 749; upvalues: unmute (val), Players (val)
    local v1

    if a1.settled then
        return
    end

    a1.settled = true

    for i, j in {a1.watcher or false, a1.flight or false} do
        if j then
            j:Disconnect()
        end
    end

    for k = #a1.hooks, 1, -1 do
        v1 = a1.hooks[k]
        v1.tbl[v1.key] = v1.real
    end

    table.clear(a1.hooks)
    unmute(a1)

    if shared.gunBrick == a1.gunBrick then
        shared.gunBrick = a1.oldGunBrick
    end

    Players:SetAttribute("CombatState", a1.oldCombatState)

    if a1.shell then
        a1.shell:Destroy()
    end

    for n, m in a1.temporary do
        m:Destroy()
    end
end

local function finish(a1, a2) -- Line: 773; upvalues: u121 (ref), settle (val), safely (val), showResult (val)
    if a1.over then
        return
    end

    a1.over = true

    if u121 == a1 then
        u121 = nil
    end

    settle(a1)

    if a1.approach then
        a1.approach:Disconnect()
    end

    if a1.shownShell then
        a1.shownShell:Destroy()
    end

    if a2 then
        if a1.spall then
            a1.spall:Destroy()
        end

        return
    end

    safely(showResult, a1)

    if _G.nopenfunc then
        _G.nopenfunc()
    end
end

local function showShell(a1, a2, a3) -- Line: 802; upvalues: RunService (val), u121 (ref), settle (val), finish (val)
    local u6 = a1.shell:Clone()
    u6.Name = "PenSimShell"

    u6:ClearAllChildren()

    for i, j in u6:GetTags() do
        u6:RemoveTag(j)
    end

    for k in u6:GetAttributes() do
        u6:SetAttribute(k, nil)
    end

    u6.Anchored = true
    u6.CanCollide = false
    u6.CanTouch = false
    u6.CanQuery = false
    u6.CollisionGroup = "1IGNORED"
    u6.Transparency = 0
    u6.CFrame = CFrame.lookAlong(a1.eye, a3)
    u6.Parent = workspace.Projectiles
    a1.shownShell = u6
    local u53 = if a1.name == "HEAT" then
        0
    else
        if a1.name == "APFSDS" then 0 else if a1.name ~= "ATGM" then 1.2 else 0
    local u55 = 0
    local u56 = 0
    a1.approach = RunService.Heartbeat:Connect(function(a1_2)
        -- Line: 820
        -- upvalues: u6 (val), a2 (val), a1 (val), u121 (upval), settle (upval), u55 (ref), finish (upval), u56 (ref)
        -- upvalues: u53 (val), a3 (val)
        if u6.Parent and a2.Parent then
            local Magnitude = (a1.landing - a1.eye).Magnitude
            u55 = u55 + 14 * a1_2

            if Magnitude <= u55 then
                u55 = Magnitude

                if a1.settled then
                    finish(a1)
                    return
                end
            end

            u56 = u56 + u53 * a1_2
            u6.CFrame = (CFrame.lookAlong(a1.eye + a3 * u55, a3))
                * CFrame.Angles(0, 0, u56)

            return
        end

        local v1 = a1

        if v1.over then
            return
        end

        v1.over = true

        if u121 == v1 then
            u121 = nil
        end

        settle(v1)

        if v1.approach then
            v1.approach:Disconnect()
        end

        if v1.shownShell then
            v1.shownShell:Destroy()
        end

        if v1.spall then
            v1.spall:Destroy()
        end
    end)
    shared.simthread = a1.approach
end

local function launch(a1, a2, a3, a4, a5)
    -- Line: 843
    -- upvalues: buildTarget (val), u0 (val), missileInFlight (val), temp (val), getShooter (val), installHooks (val)
    -- upvalues: mute (val), u124 (ref), RunService (val), safely (val), noteAPS (val), settle (val), showShell (val)
    local v1, v2
    local shellFolder = a1.shellFolder
    local Parent = shellFolder.Parent.Parent
    local v3 = shellFolder.ShellSpeed.Value * (workspace:GetAttribute("shellspeedmult") or 1)
    local v4 = buildTarget(a1, a2)
    a1.centre = v4.PrimaryPart.Position
    local v5 = 4

    if 75 <= a1.caliber then
        for i in a1.aps do
            v5 = math.max(v5, v3 * 3.57 * (((i:GetAttribute("ReactionTime")) or 0) + 0.3))
        end
    end

    local v6 = RaycastParams.new()
    v6.IncludeInstances = {v4}
    local v7 = a3 + Vector3.new(0, 1500, 0)
    local v8 = workspace:Raycast(v7, a4 * 5000, v6)

    if not v8 then
        v6 = RaycastParams.new()
        v6.ExcludeInstances = {workspace.Projectiles, workspace.VehiclesGarage, workspace.VehiclesSim}
        v1 = a4 * 60
        local v9 = workspace:Raycast(a3, v1, v6)
        local Position = v9 and v9.Position or a3 + v1
        a1.landing = Position
    else
        a1.landing = v8.Position - Vector3.new(0, 1500, 0)
    end

    if v8 then
        if v5 > 4 or 4 < v8.Distance then
            v7 = v8.Position - a4 * v5
        end
    end

    v1 = shellFolder
    local Value = u0.PenetrationAt(shellFolder, a5)
    a1.pen = Value

    if a1.name == "ATGM" then
        local v10
        v2, v10 = missileInFlight(shellFolder, a5)
        v1 = v2
        Value = shellFolder.Penetration.Value

        table.insert(a1.temporary, v10)
    end

    if not v1:FindFirstChild("ImpactSound") then
        v8 = Instance.new("Sound")
        v8.Name = "ImpactSound"
        v8.Parent = v1
    end

    local v11 = Instance.new("Part")
    v11.Name = "PenSimGunBrick"
    v11.Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806)
    v11.Anchored = true
    v11.CanCollide = false
    v11.CanTouch = false
    v11.CanQuery = false
    v11.CollisionGroup = "1IGNORED"
    v11.Transparency = 1
    v11.CFrame = CFrame.lookAlong(v7, a4)
    v11.Parent = temp

    table.insert(a1.temporary, v11)

    a1.gunBrick = v11
    shared.gunBrick = v11
    local v12 = getShooter()
    v12.HullNode.CFrame = v11.CFrame

    installHooks(a1)
    mute(a1)

    v2 = {}

    for j, k in workspace.Projectiles:GetChildren() do
        v2[k] = true
    end

    local _shared = shared
    local zoomed = shared.zoomed or Instance.new("BoolValue")
    _shared.zoomed = zoomed
    local _shared_2 = shared
    local GunfireLights = shared.GunfireLights or Instance.new("BoolValue")
    _shared_2.GunfireLights = GunfireLights
    local _shared_3 = shared
    local ballisticstbl = shared.ballisticstbl or {}
    _shared_3.ballisticstbl = ballisticstbl
    local ballisticstbl_2 = shared.ballisticstbl
    local v13 = ballisticstbl_2[#ballisticstbl_2]
    local multCannon = shared.multCannon
    shared.multCannon = 1
    local v14 = {v4}
    local success, err = pcall(u124.Trajectory.Trajectory, v12, a4, v3, v7, a1.caliber, 0, Vector3.new(0, 0, 0), Value, v11.Orientation, false, v1, v11, v14, "Main", nil, nil, nil)
    shared.multCannon = multCannon

    for n, m in workspace.Projectiles:GetChildren() do
        if not v2[m] and m:IsA("BasePart") and m:GetAttribute("uniqueid") then
            a1.shell = m
        end
    end

    if not success then
        error(err, 0)
    end

    local u338 = ballisticstbl_2[#ballisticstbl_2]

    if u338 == v13 or not a1.shell then
        error("the live shell didn't start", 0)
    end

    a1.flight = u338
    local shell = a1.shell
    local centre = a1.centre
    local u367 = math.max((v7 - centre).Magnitude, v5) + 300
    local u382 = os.clock() + u367 * 2 / (math.max(v3, 30) * 3.57) + 2
    a1.watcher = RunService.Heartbeat:Connect(function()
        -- Line: 935
        -- upvalues: u338 (val), shell (val), u382 (val), centre (val), u367 (val), safely (upval), noteAPS (upval)
        -- upvalues: a1 (val), settle (upval)
        if not u338.Connected
            or not shell.Parent
            or u382 < os.clock()
            or u367 < (shell.Position - centre).Magnitude then
            safely(noteAPS, a1)
            settle(a1)
        end
    end)

    showShell(a1, a2, a4)
end

function u0.Fire(a1, a2, a3, a4, a5)
    -- Line: 945
    -- upvalues: u0 (val), u122 (ref), loadLive (val), Players (val), u121 (ref), launch (val), settle (val)
    -- upvalues: Notification (val), Notifications (val)
    u0.Cancel()

    _G.didhit = false

    if a1 and a2 and a2.Parent then
        local err_2, success_2, u18, v1, v2, v3
        local success, err = pcall(loadLive)

        if not success then
            u18 = nil
            v3 = success
            v1 = err

            if success then
                success_2, err_2 = pcall(function()
                    -- Line: 961
                    -- upvalues: u18 (ref), a1 (val), a3 (val), Players (upval), u121 (upval), launch (upval), a2 (val)
                    -- upvalues: a4 (val), a5 (val)
                    u18 = {
                        inertSpall = 0,
                        name = a1.Name,
                        shellFolder = a1,
                        caliber = a1.Parent.Parent.GunCaliber.Value,
                        eye = a3,
                        shown = {},
                        modules = {},
                        weight = {},
                        aps = {},
                        toShow = {},
                        damage = {},
                        direct = {},
                        packets = {},
                        hooks = {},
                        muted = {},
                        temporary = {},
                        oldGunBrick = shared.gunBrick,
                        oldCombatState = Players:GetAttribute("CombatState"),
                    }
                    u121 = u18

                    launch(u18, a2, a3, a4.Unit, a5 or 0)
                end)
                v3 = success_2
                v1 = err_2
            end

            if not v3 then
                if u18 then
                    v2 = u18

                    if not v2.over then
                        v2.over = true

                        if u121 == v2 then
                            u121 = nil
                        end

                        settle(v2)

                        if v2.approach then
                            v2.approach:Disconnect()
                        end

                        if v2.shownShell then
                            v2.shownShell:Destroy()
                        end

                        if v2.spall then
                            v2.spall:Destroy()
                        end
                    end
                end

                warn("[PenSim] " .. tostring(v1))

                Notification.New(
                    Notifications,
                    "Couldn't simulate that shot!",
                    false,
                    {TextColor3 = Color3.fromRGB(234, 43, 94)}
                )
            end

            return
        end

        if u122 == u122 and a2.Parent then
            u18 = nil
            v3 = success
            v1 = err

            if success then
                success_2, err_2 = pcall(function()
                    -- Line: 961
                    -- upvalues: u18 (ref), a1 (val), a3 (val), Players (upval), u121 (upval), launch (upval), a2 (val)
                    -- upvalues: a4 (val), a5 (val)
                    u18 = {
                        inertSpall = 0,
                        name = a1.Name,
                        shellFolder = a1,
                        caliber = a1.Parent.Parent.GunCaliber.Value,
                        eye = a3,
                        shown = {},
                        modules = {},
                        weight = {},
                        aps = {},
                        toShow = {},
                        damage = {},
                        direct = {},
                        packets = {},
                        hooks = {},
                        muted = {},
                        temporary = {},
                        oldGunBrick = shared.gunBrick,
                        oldCombatState = Players:GetAttribute("CombatState"),
                    }
                    u121 = u18

                    launch(u18, a2, a3, a4.Unit, a5 or 0)
                end)
                v3 = success_2
                v1 = err_2
            end

            if not v3 then
                if u18 then
                    v2 = u18

                    if not v2.over then
                        v2.over = true

                        if u121 == v2 then
                            u121 = nil
                        end

                        settle(v2)

                        if v2.approach then
                            v2.approach:Disconnect()
                        end

                        if v2.shownShell then
                            v2.shownShell:Destroy()
                        end

                        if v2.spall then
                            v2.spall:Destroy()
                        end
                    end
                end

                warn("[PenSim] " .. tostring(v1))

                Notification.New(
                    Notifications,
                    "Couldn't simulate that shot!",
                    false,
                    {TextColor3 = Color3.fromRGB(234, 43, 94)}
                )
            end
        end
    end
end

function u0.Cancel() -- Line: 996; upvalues: u122 (ref), u121 (ref), settle (val)
    u122 = u122 + 1

    if u121 then
        local v1 = u121

        if v1.over then
            return
        end

        v1.over = true

        if u121 == v1 then
            u121 = nil
        end

        settle(v1)

        if v1.approach then
            v1.approach:Disconnect()
        end

        if v1.shownShell then
            v1.shownShell:Destroy()
        end

        if v1.spall then
            v1.spall:Destroy()
        end
    end
end

return u0