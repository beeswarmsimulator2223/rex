-- Script path: game:GetService("ReplicatedStorage").PlaneHi.CrashCam
-- Decompile time: 29.53 ms

local v1
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Debris = game:GetService("Debris")
local u20 = {
    ORBIT_RATE = 0.35,
    BLEND_TIME = 1.2,
    MAX_HOLD = 25,
    FOV = 60,
    EXPLOSION_CALIBER = 150,
    BURST_SIZE = 45,
    DIRT_SCALE = 3,
    DIRT_LIFE_MIN = 1.5,
    DIRT_LIFE_MAX = 6,
}
local u30 = {"PlaneFlightDisplay", "RepairGUIs", "FlightCrosshairs", "ownNotif"}
local u35 = nil

local function hideHud(a1) -- Line: 22; upvalues: u30 (val)
    local v1
    local v2 = {}
    local SSG = a1:FindFirstChild("SSG")
    local FrameBox = SSG and SSG:FindFirstChild("FrameBox")

    if FrameBox and FrameBox.Visible then
        FrameBox.Visible = false
        table.insert(
            v2,
            {prop = "Visible", inst = FrameBox}
        )
    end

    for i, v in ipairs(u30) do
        v1 = a1:FindFirstChild(v)

        if v1 and v1:IsA("ScreenGui") and v1.Enabled then
            v1.Enabled = false
            table.insert(
                v2,
                {prop = "Enabled", inst = v1}
            )
        end
    end

    return v2
end

local function restoreHud(a1) -- Line: 40
    for i, v in ipairs(a1) do
        if v.inst.Parent then
            pcall(function() -- Line: 43; upvalues: v (val)
                v.inst[v.prop] = true
            end)
        end
    end
end

local function particlesFolder() -- Line: 50; upvalues: ReplicatedStorage (val)
    local VehicleModuleScripts = ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
    return VehicleModuleScripts and VehicleModuleScripts:FindFirstChild("Particles")
end

local function airburst(a1, a2) -- Line: 55; upvalues: ReplicatedStorage (val)
    local VehicleModuleScripts = ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
    local v1 = VehicleModuleScripts and VehicleModuleScripts:FindFirstChild("Particles")
    local AirBurst = v1 and v1:FindFirstChild("AirBurst")
    local v2 = AirBurst and AirBurst:FindFirstChild("ab")

    if v2 and type(v2.Value) == "string" and v2.Value ~= "" then
        local ImageLabel
        local u34 = Instance.new("BillboardGui")
        u34.LightInfluence = 0.5
        u34.Brightness = 1
        u34.StudsOffset = Vector3.new(0, a2 * 0.25, 0)
        u34.Size = UDim2.new(a2, 0, a2, 0)
        u34.Parent = a1
        local v3 = math.random(-180, 180)
        local u58 = {}

        for i, v in ipairs(string.split(v2.Value)) do
            ImageLabel = Instance.new("ImageLabel")
            ImageLabel.Rotation = v3
            ImageLabel.Size = UDim2.new(0.001, 0, 0.001, 0)
            ImageLabel.BackgroundTransparency = 1
            ImageLabel.BorderSizePixel = 0
            ImageLabel.Image = v
            ImageLabel.Parent = u34

            table.insert(u58, ImageLabel)
        end

        task.spawn(function() -- Line: 80; upvalues: u58 (val), u34 (val)
            local v1

            for i, v in ipairs(u58) do
                v.Size = UDim2.new(1, 0, 1, 0)

                if i > 1 then
                    v1 = u58[i - 1]
                    v1.Size = UDim2.new(0.001, 0, 0.001, 0)
                end

                task.wait(if not (i < 7) then 0.04 else 0)
            end

            task.wait(0.2)
            u34:Destroy()
        end)
    end
end

local function dirt(a1) -- Line: 93; upvalues: ReplicatedStorage (val), u20 (val)
    local v1
    local VehicleModuleScripts = ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
    local v2 = VehicleModuleScripts and VehicleModuleScripts:FindFirstChild("Particles")
    local Dirt = v2 and v2:FindFirstChild("Dirt")

    if not Dirt then
        return
    end

    local DIRT_SCALE = u20.DIRT_SCALE

    for i, v in ipairs(Dirt:GetChildren()) do
        if v:IsA("ParticleEmitter") then
            v1 = v:Clone()
            v1.Enabled = false
            v1.Parent = a1

            if not v.Name:find("Sparks") then
                v1.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0, 0),
                    NumberSequenceKeypoint.new(0.02, 3.4 * DIRT_SCALE, 0.5),
                    NumberSequenceKeypoint.new(0.11, 8.8 * DIRT_SCALE, 0.5),
                    NumberSequenceKeypoint.new(0.4, 9.7 * DIRT_SCALE, 0.3),
                    (NumberSequenceKeypoint.new(1, 10 * DIRT_SCALE, 0)),
                })
                v1.Lifetime = NumberRange.new(u20.DIRT_LIFE_MIN, u20.DIRT_LIFE_MAX)

                v1:Emit(12)
            else
                v1.Lifetime = NumberRange.new(0.15, 0.4)
                v1.Size = NumberSequence.new(DIRT_SCALE * 1.5)

                v1:Emit(10)
            end
        end
    end
end

local function explode(a1, a2)
    -- Line: 125
    -- upvalues: Debris (val), u20 (val), airburst (val), dirt (val), ReplicatedStorage (val)
    local Attachment = Instance.new("Attachment")
    Attachment.WorldPosition = a1
    Attachment.Parent = workspace.Terrain

    Debris:AddItem(Attachment, u20.DIRT_LIFE_MAX + 2)
    airburst(Attachment, u20.BURST_SIZE)
    dirt(Attachment)

    local VehicleModuleScripts = ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
    local HitFXHE = VehicleModuleScripts and VehicleModuleScripts:FindFirstChild("HitFXHE")

    if HitFXHE then
        local success, err = pcall(require, HitFXHE)

        if success and err then
            local CurrentCamera = workspace.CurrentCamera
            pcall(err.createSound, Attachment, 0, CurrentCamera and (CurrentCamera.CFrame.Position - a1).Magnitude or 0, u20.EXPLOSION_CALIBER, "Terrain", nil, a2 or workspace.Terrain)
        end
    end

    local Explosion = Instance.new("Explosion")
    Explosion.BlastPressure = 0
    Explosion.BlastRadius = 0
    Explosion.DestroyJointRadiusPercent = 0
    Explosion.ExplosionType = Enum.ExplosionType.NoCraters
    Explosion.Visible = false
    Explosion.Position = a1
    Explosion.Parent = workspace
end

local function burn(a1, a2) -- Line: 152; upvalues: ReplicatedStorage (val)
    local VehicleModuleScripts = ReplicatedStorage:FindFirstChild("VehicleModuleScripts")
    local Particles = VehicleModuleScripts and VehicleModuleScripts:FindFirstChild("Particles")

    if Particles and a1 then
        local v1, v2
        local u14 = {}
        local _ipairs = ipairs
        local v3 = {"DeathFire", "DeathFireB"}

        for i, v in _ipairs(v3) do
            v2 = Particles:FindFirstChild(v)

            if v2 then
                v1 = v2:Clone()
                v1.Parent = a1

                table.insert(u14, v1)
            end
        end

        local DeathSprites = Particles:FindFirstChild("DeathSprites")

        if DeathSprites then
            v3 = DeathSprites:Clone()
            v3.Enabled = true
            v3.Parent = a1
        end

        local heli_fx_rep = ReplicatedStorage:FindFirstChild("heli_fx_rep")
        local DeathFire = Particles:FindFirstChild("DeathFire")

        if heli_fx_rep and DeathFire then
            pcall(
                heli_fx_rep.FireServer,
                heli_fx_rep,
                DeathFire,
                a1,
                {emit = 8}
            )
        end

        task.spawn(function() -- Line: 178; upvalues: a2 (val), a1 (val), u14 (val)
            while a2.running do
                if not a1.Parent then
                    break
                end

                for i, v in ipairs(u14) do
                    v:Emit(1)
                end

                task.wait(0.3)
            end
        end)
    end
end

function u20.stop() -- Line: 188; upvalues: u35 (ref), restoreHud (val)
    local v1 = u35

    if not v1 then
        return
    end

    u35 = nil
    v1.running = false

    if v1.conn then
        v1.conn:Disconnect()
    end

    for i, v in ipairs(v1.conns) do
        v:Disconnect()
    end

    restoreHud(v1.hidden)
end

function u20.start(a1)
    -- Line: 204
    -- upvalues: u20 (val), Players (val), u35 (ref), hideHud (val), explode (val), burn (val), RunService (val)
    local v1
    u20.stop()

    local chassis = a1.chassis
    local hull = a1.hull or chassis and chassis.PrimaryPart
    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
    local CurrentCamera = workspace.CurrentCamera
    local impactPos = a1.impactPos
        or hull and hull.Position or CurrentCamera.CFrame.Position
    local u23 = {running = true, conns = {}, hidden = {}}
    u35 = u23

    if a1.mouseController then
        pcall(function() -- Line: 217; upvalues: a1 (val)
            a1.mouseController:Stop()
        end)
    end

    if shared.stopRep then
        pcall(shared.stopRep)
    end

    u23.hidden = hideHud(PlayerGui)
    explode(impactPos, a1.hitPart)
    burn(hull, u23)

    local Magnitude = 40

    if chassis then
        local success_3, err = pcall(chassis.GetExtentsSize, chassis)

        if success_3 and err then
            Magnitude = err.Magnitude
        end
    end

    local u82 = math.clamp(Magnitude * 1.6, 35, 110)
    local u83 = u82 * 0.45
    local u86 = impactPos + Vector3.new(0, 3, 0)
    local CFrame_2 = CurrentCamera.CFrame
    local v2 = CFrame_2.Position - u86
    local u97 = math.atan2(v2.Z, v2.X)
    local u98 = 0
    local u99 = nil
    local u102 = RaycastParams.new()
    u102.FilterType = Enum.RaycastFilterType.Exclude
    local u104 = {}

    if chassis then
        table.insert(u104, chassis)
    end

    local AirframeDebris = workspace:FindFirstChild("AirframeDebris")

    if AirframeDebris then
        table.insert(u104, AirframeDebris)
    end

    u102.FilterDescendantsInstances = u104
    u102.RespectCanCollide = false

    local function occluder(a1, a2) -- Line: 257; upvalues: u104 (val), u102 (val)
        local Instance_2, v1
        local v2 = {}

        for i = 1, 6 do
            v1 = table.clone(u104)

            for i2, v in ipairs(v2) do
                table.insert(v1, v)
            end

            u102.FilterDescendantsInstances = v1
            v1 = workspace:Raycast(v3, v4, u102)

            if not v1 then
                return nil
            end

            Instance_2 = v1.Instance

            if not Instance_2:IsA("Terrain") then
                if Instance_2:IsA("BasePart") and Instance_2.Transparency < 0.9 then
                    return v1
                end

                continue
            end

            return v1
        end

        return nil
    end

    CurrentCamera.CameraType = Enum.CameraType.Scriptable
    local UserInputService = game:GetService("UserInputService")
    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    u23.conn = RunService.RenderStepped:Connect(function(a1)
        -- Line: 281
        -- upvalues: u23 (val), u98 (ref), u20 (upval), u97 (val), u82 (val), u83 (val), occluder (val), u86 (val)
        -- upvalues: u99 (ref), CurrentCamera (val), CFrame_2 (val)
        debug.profilebegin("CrashCam")

        if not u23.running then
            debug.profileend()
            return
        end

        u98 = u98 + a1
        local v1 = u98

        if u20.MAX_HOLD < v1 then
            u20.stop()
            debug.profileend()

            return
        end

        local v2 = u97 + u98 * u20.ORBIT_RATE
        local v3 = Vector3.new((math.cos(v2)) * u82, u83, (math.sin(v2)) * u82)
        local Magnitude = v3.Magnitude
        local v4 = v3 / Magnitude
        local v5 = Magnitude
        v2 = occluder(u86, v3)

        if v2 then
            v5 = math.max(v2.Distance - 2, 6)
        end

        if u99 then
            v3 = if not (v5 < u99) then 1.5 else 5
            u99 = u99 + (v5 - u99) * (1 - math.exp(-a1 * v3))
        else
            u99 = v5
        end

        v4 = CFrame.lookAt(u86 + v4 * u99, u86)
        CurrentCamera.CameraType = Enum.CameraType.Scriptable
        CurrentCamera.CFrame = CFrame_2:Lerp(v4, 1 - (1 - math.min(u98 / u20.BLEND_TIME, 1)) ^ 3)
        CurrentCamera.FieldOfView = CurrentCamera.FieldOfView
            + (u20.FOV - CurrentCamera.FieldOfView) * math.min(a1 * 3, 1)

        debug.profileend()
    end)

    if chassis then
        table.insert(
            u23.conns,
            (chassis.AncestryChanged:Connect(function(a1, a2)
                -- Line: 319
                -- upvalues: u35 (upval), u23 (val), u20 (upval)
                if not a2 and u35 == u23 then
                    u20.stop()
                end
            end))
        )
    end

    return u23
end

function u20.isActive() -- Line: 329; upvalues: u35 (ref)
    return u35 ~= nil
end

return u20