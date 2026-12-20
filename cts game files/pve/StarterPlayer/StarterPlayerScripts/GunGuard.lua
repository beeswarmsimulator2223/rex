-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GunGuard
-- Decompile time: 17.43 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local u26 = workspace:WaitForChild("Vehicles")
local u27 = {}
local u28 = 0
local u29 = 0
local u30 = nil

local function rigOf(a1) -- Line: 51
    if not a1:GetAttribute("Dead")
        and not a1:GetAttribute("IsDead")
        and not a1:GetAttribute("TurretPopped") then
        if not a1:GetAttribute("CrewRig")
            and not a1:GetAttribute("heli")
            and not a1:GetAttribute("plane") then
            local GunStr = a1:FindFirstChild("GunStr")
            local Gun = a1:FindFirstChild("Gun")
            local v1 = GunStr and Gun and Gun:FindFirstChild(GunStr.Value)
            local v2 = v1 and v1:FindFirstChild("Recoil")
            local v3 = a1:FindFirstChild("Turret")
            local AlignPartVt = v3 and v3:FindFirstChild("AlignPartVt")
            v3 = AlignPartVt and AlignPartVt:FindFirstChild("HingeConstraint")
            local HullNode = a1:FindFirstChild("HullNode")
            local Hull = a1:FindFirstChild("Hull")

            if v2
                and v2:IsA("PrismaticConstraint")
                and v2.Enabled
                and v3
                and HullNode
                and Hull then
                local Attachment0 = v2.Attachment0
                local Attachment1 = v2.Attachment1

                if Attachment0 and Attachment1 and v3.Attachment0 and v3.Attachment1 then
                    local v4 = Attachment0
                    local v5 = Attachment1

                    if Attachment1.Parent.AssemblyRootPart == AlignPartVt.AssemblyRootPart then
                        v4 = Attachment1
                        v5 = Attachment0
                    end

                    if v4.Parent.AssemblyRootPart == v5.Parent.AssemblyRootPart then
                        return nil
                    end

                    return {
                        chassis = a1,
                        gun = v1,
                        slide = v2,
                        held = v4,
                        moving = v5,
                        barrel = v5.Parent,
                        hinge = v3,
                        vtPart = AlignPartVt,
                        node = HullNode,
                        hull = Hull,
                    }
                end

                return nil
            end

            return nil
        end

        return nil
    end

    return nil
end

local function slideError(a1) -- Line: 109
    local v1
    local slide = a1.slide
    local v2 = slide.Attachment0.WorldCFrame:ToObjectSpace(slide.Attachment1.WorldCFrame)
    _, v1 = v2:ToAxisAngle()
    local v3 = 0

    if slide.ActuatorType == Enum.ActuatorType.Servo and 0 < slide.ServoMaxForce then
        local TargetPosition = slide.TargetPosition

        if slide.LimitsEnabled then
            TargetPosition = math.clamp(TargetPosition, slide.LowerLimit, slide.UpperLimit)
        end

        v3 = v2.X - TargetPosition
    end

    return v3, (math.sqrt(v2.Y * v2.Y + v2.Z * v2.Z)), (math.deg((math.abs(v1))))
end

local function canLift(a1) -- Line: 130
    return a1.vtPart.AssemblyRootPart
        ~= a1.hinge.Attachment1.Parent.AssemblyRootPart
end

local function jammed(a1, a2, a3, a4) -- Line: 134
    if a1.chassis:GetAttribute("SpawnReleased")
        and not a1.barrel.Anchored
        and not a1.vtPart.Anchored then
        if not (2 < (math.abs(a2))) and not (a3 > 0.15) and not (a4 > 1) then
            local hinge = a1.hinge
            local LimitsEnabled = hinge.LimitsEnabled

            if LimitsEnabled then
                LimitsEnabled = true
                local CurrentAngle = hinge.CurrentAngle

                if not (hinge.UpperAngle + 1 < CurrentAngle) then
                    LimitsEnabled = hinge.CurrentAngle < hinge.LowerAngle - 1
                end
            end

            return LimitsEnabled
        end

        return true
    end

    return false
end

local function collidersOf(a1) -- Line: 150
    local v1 = {}

    for i, j in a1.gun:GetDescendants() do
        if j:IsA("BasePart") and j.CanCollide then
            table.insert(v1, j)
        end
    end

    return v1
end

local function place(a1, a2, a3) -- Line: 164
    local hinge = a1.hinge

    if a3 then
        a1.vtPart.CFrame = hinge.Attachment1.WorldCFrame
            * CFrame.Angles(math.rad(a2), 0, 0)
            * hinge.Attachment0.CFrame:Inverse()
    end

    a1.barrel.CFrame = a1.held.WorldCFrame * a1.moving.CFrame:Inverse()
end

local function clips(a1, a2) -- Line: 176
    for i, j in a1 do
        a2.CollisionGroup = j.CollisionGroup

        if #workspace:GetPartsInPart(j, a2) > 0 then
            return true
        end
    end

    return false
end

local function clearElevation(a1, a2, a3, a4) -- Line: 189; upvalues: clips (val), place (val)
    local hinge = a1.hinge
    local v1 = -hinge.LowerAngle
    local v2 = -hinge.UpperAngle
    local v3 = math.clamp(-hinge.CurrentAngle, v2, v1)

    if not a4 then
        local hinge_2 = a1.hinge
        a1.barrel.CFrame = a1.held.WorldCFrame * a1.moving.CFrame:Inverse()

        if clips(a2, a3) then
            return nil
        end

        return v3
    end

    for i = v3, v1 do
        place(a1, i, true)

        if not clips(a2, a3) then
            return i
        end
    end

    for j = v3 - 1, v2, -1 do
        place(a1, j, true)

        if not clips(a2, a3) then
            return j
        end
    end

    return nil
end

local function reset(a1, a2, a3, a4) -- Line: 220; upvalues: clearElevation (val), collidersOf (val)
    local v1 = -a1.hinge.CurrentAngle
    local CFrame_2 = a1.vtPart.CFrame
    local CFrame_3 = a1.barrel.CFrame
    local v2 = a1.vtPart.AssemblyRootPart
        ~= a1.hinge.Attachment1.Parent.AssemblyRootPart
    local v3 = OverlapParams.new()
    v3.FilterType = Enum.RaycastFilterType.Include
    v3.FilterDescendantsInstances = {a1.hull}
    v3.RespectCanCollide = true
    v3.MaxParts = 1
    local v4 = clearElevation(a1, collidersOf(a1), v3, v2)

    if not v4 then
        if v2 then
            a1.vtPart.CFrame = CFrame_2
        end

        a1.barrel.CFrame = CFrame_3
        warn(("[GunGuard] no clear elevation yet for %s (slide %.2f, off axis %.2f)"):format(a1.gun.Name, a2, a3))

        return nil
    end

    for i, j in {a1.vtPart, a1.barrel} do
        j.AssemblyLinearVelocity = a1.node.AssemblyLinearVelocity
        j.AssemblyAngularVelocity = a1.node.AssemblyAngularVelocity
    end

    warn(("[GunGuard] reset %s: slide %.2f, off axis %.2f, twist %.1f deg, elevation %.1f to %.1f"):format(a1.gun.Name, a2, a3, a4, v1, v4))

    return v4
end

local function remember(a1, a2, a3, a4, a5) -- Line: 263; upvalues: u30 (ref), u28 (ref), u27 (val), u29 (ref)
    local AssemblyLinearVelocity = a1.node.AssemblyLinearVelocity
    local TurretHinge = a1.node:FindFirstChild("TurretHinge")
    local Cannon = a1.gun:FindFirstChild("Cannon", true)
    local v1 = 0

    if Cannon and Cannon.CollisionGroup == "8GUN" then
        v1 = v1 + 1
    end

    if a1.chassis:GetAttribute("SpawnReleased") then
        v1 = v1 + 2
    end

    if a1.vtPart.AssemblyRootPart ~= a1.hinge.Attachment1.Parent.AssemblyRootPart then
        v1 = v1 + 4
    end

    if a1.node.Anchored then
        v1 = v1 + 8
    end

    if a1.slide.TargetPosition < -0.01 then
        u30 = a2
    end

    u28 = u28 % 40 + 1
    local v2 = u28
    local v3 = {
        a2 - u29,
        a3,
        a4,
        a5,
        -a1.hinge.CurrentAngle,
        TurretHinge and TurretHinge.CurrentAngle or 0,
        AssemblyLinearVelocity.Magnitude,
        AssemblyLinearVelocity.Y,
    }
    v3[9] = v1
    u27[v2] = v3
end

local function report(a1, a2, a3, a4, a5)
    -- Line: 303
    -- upvalues: ReplicatedStorage (val), u27 (val), u28 (ref), u29 (ref), u30 (ref), LocalPlayer (val)
    -- upvalues: UserInputService (val)
    local v1, v2, v3
    local GunGuardReport = ReplicatedStorage:FindFirstChild("GunGuardReport")

    if not GunGuardReport then
        return
    end

    local v4 = {}
    local v5 = #u27

    for i = 1, v5 do
        v1 = u27[(u28 + i - 1) % v5 + 1]
        v2 = table.create(#v1)

        for j, k in v1 do
            v3 = k * 100
            v2[j] = math.round(v3) / 100
        end

        v4[i] = v2
    end

    v5 = os.clock()
    GunGuardReport:FireServer(
        a1,
        {
            age = v5 - u29,
            shot = u30 and v5 - u30,
            from = a4,
            to = a5,
            tries = a3,
            fps = workspace:GetRealPhysicsFPS(),
            ping = LocalPlayer:GetNetworkPing() * 1000,
            owned = a2.barrel.ReceiveAge == 0,
            touch = UserInputService.TouchEnabled,
            track = v4,
        }
    )
end

local u42 = 0
local u43 = nil
local u44 = nil
local u45 = 0
local u46 = 0
local u47 = 0

RunService.Heartbeat:Connect(function(a1)
    -- Line: 343
    -- upvalues: u42 (ref), u26 (val), LocalPlayer (val), u43 (ref), u44 (ref), u45 (ref), u46 (ref), u47 (ref)
    -- upvalues: u27 (val), u28 (ref), u29 (ref), u30 (ref), rigOf (val), slideError (val), remember (val), jammed (val)
    -- upvalues: report (val), reset (val)
    u42 = u42 + a1

    if u42 < 0.1 then
        return
    end

    u42 = 0
    local v1 = os.clock()
    local v2 = u26:FindFirstChild("Chassis" .. LocalPlayer.Name)

    if v2 ~= u43 then
        u43 = v2
        u44 = nil
        u45 = 0
        u46 = 0
        u47 = 0

        table.clear(u27)

        u28 = 0
        u29 = v1
        u30 = nil
    end

    local v3 = v2 and rigOf(v2)

    if not v3 then
        u44 = nil
        return
    end

    local v4, v5, v6 = slideError(v3)
    remember(v3, v1, v4, v5, v6)

    if not jammed(v3, v4, v5, v6) then
        if u44 and u47 < 2 then
            u47 = u47 + 1
            report("knock", v3, u46)
        end

        u44 = nil

        return
    end

    u44 = u44 or v1

    if not (v1 - u44 < 0.5) and not (v1 < u45) and not (u46 >= 8) then
        u46 = u46 + 1
        u45 = v1 + (if not (u46 < 3) then 5 else 1)
        v2 = -v3.hinge.CurrentAngle
        v1 = reset(v3, v4, v5, v6)

        report(if not v1 then "noclear" else "jam", v3, u46, v2, v1)

        if v1 then
            u44 = nil
        end
    end
end)