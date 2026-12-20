-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.CrewWelds
-- Decompile time: 32.86 ms

local CrewRole, v1
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local u10 = {}

if not RunService:IsClient() then
    CrewRole = nil
else
    CrewRole = require(script.Parent:WaitForChild("CrewRole"))

    if not CrewRole then
        CrewRole = nil
    end
end

local u27 = setmetatable(
    {},
    {__mode = "k"}
)

local function pitchOf(a1) -- Line: 15
    local LookVector = a1.LookVector
    return (math.atan2(LookVector.Y, -LookVector.Z))
end

local function wrapAngle(a1) -- Line: 20
    return (a1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
end

function u10.cframes(a1, a2, a3) -- Line: 24
    local Position = a1.baseHz.Position
    return (CFrame.new(Position)) * CFrame.fromAxisAngle(a1.axis, a2)
        * CFrame.new(-Position)
        * a1.baseHz, (CFrame.new(a1.baseVt.Position)) * CFrame.Angles(a3, 0, 0)
end

function u10.turretCFrame(a1, a2, a3) -- Line: 31
    local Position = a1.baseHz.Position
    return a2.CFrame * CFrame.new(Position) * CFrame.fromAxisAngle(a1.axis, a3)
        * CFrame.new(-Position)
        * a1.baseHz
end

function u10.readMount(a1) -- Line: 36
    local Attribute = a1:GetAttribute("Kind")
    local Part0 = a1.Part0
    local Part1 = a1.Part1

    if type(Attribute) == "string" and Part0 and Part1 then
        local Holder = a1:FindFirstChild("Holder")
        local v1 = {
            theta = 0,
            target = 0,
            weld = a1,
            base = Part0,
            mount = Part1,
            kind = Attribute,
            axis = a1:GetAttribute("Axis") or Vector3.new(0, 1, 0),
            pivot = a1:GetAttribute("Pivot") or Vector3.new(0, 0, 0),
        }
        local Attribute_2 = a1:GetAttribute("BaseC0") or a1.C0
        v1.baseC0 = Attribute_2
        v1.a0 = tonumber((a1:GetAttribute("A0"))) or 0
        v1.sign = tonumber((a1:GetAttribute("Sign"))) or 1
        v1.lo = tonumber((a1:GetAttribute("Lo")))
        v1.hi = tonumber((a1:GetAttribute("Hi")))
        v1.order = tonumber((a1:GetAttribute("Order"))) or 0
        v1.holder = Holder and Holder.Value or nil

        if v1.lo and v1.hi and v1.hi < v1.lo then
            local hi = v1.hi
            local lo_2 = v1.lo
            v1.lo = hi
            v1.hi = lo_2
        end

        return v1
    end

    return nil
end

function u10.mountC0(a1, a2) -- Line: 66
    local pivot = a1.pivot
    return (CFrame.new(pivot)) * CFrame.fromAxisAngle(a1.axis, a2)
        * CFrame.new(-pivot)
        * a1.baseC0
end

function u10.clampTheta(a1, a2) -- Line: 71
    if a1.lo and a1.hi and a1.lo <= a1.hi then
        return a1.sign
            * ((math.clamp(a1.a0 + a1.sign * a2, a1.lo, a1.hi))
                - a1.a0)
    end

    return a2
end

function u10.sightTheta(a1, a2, a3, a4) -- Line: 79; upvalues: u10 (val)
    return u10.clampTheta(a1, a1.sign * ((not (a1.kind ~= "hzsight") and a2 * a4 or a3) - a1.a0))
end

function u10.aimTheta(a1, a2, a3) -- Line: 84; upvalues: u10 (val)
    local v1
    local axis = a1.axis
    local LookVector = a1.baseC0.LookVector
    local v2 = LookVector - axis * LookVector:Dot(axis)

    if v2.Magnitude < 0.0001 then
        return a1.theta
    end

    local v3 = a2:PointToObjectSpace(a3)
    local theta = a1.theta

    for i = 1, 2 do
        v1 = v3 - u10.mountC0(a1, theta).Position
        v1 = v1 - axis * v1:Dot(axis)

        if v1.Magnitude < 0.0001 then
            return a1.theta
        end

        theta = math.atan2((v2:Cross(v1)):Dot(axis), (v2:Dot(v1)))
    end

    return u10.clampTheta(a1, theta)
end

function u10.recoilC0(a1, a2) -- Line: 104
    return (CFrame.new(a1.axis * a2 * a1.sign)) * a1.baseC0
end

function u10.mountAlive(a1) -- Line: 108
    local AssignedTo = a1.mount:FindFirstChild("AssignedTo")
    local Value = AssignedTo and AssignedTo.Value

    if Value then
        local v1 = Value:GetAttribute("Health")

        if v1 ~= nil and v1 <= 0 then
            return false
        end
    end

    return true
end

local u44 = setmetatable(
    {},
    {__mode = "k"}
)

local function serverInfos(a1) -- Line: 122; upvalues: u44 (val), u10 (val)
    local v1 = u44[a1]

    if v1 then
        for i, v in ipairs(v1.all) do
            if not v.weld.Parent then
                v1 = nil
                break
            end
        end
    end

    if not v1 then
        local v2
        v1 = {all = {}, sights = {}, misc = {}}

        for i2, i3 in ipairs(a1:GetDescendants()) do
            if i3.Name == "CrewMount" and i3:IsA("Weld") then
                v2 = u10.readMount(i3)

                if v2 then
                    table.insert(v1.all, v2)
                    table.insert(not (v2.kind ~= "misc") and v1.misc or v1.sights, v2)
                end
            end
        end

        table.sort(
            v1.misc,
            function(a1, a2) -- Line: 143
                return a1.order < a2.order
            end
        )

        u44[a1] = v1
    end

    return v1
end

function u10.applyServer(a1, a2, a3, a4) -- Line: 151; upvalues: serverInfos (val), u10 (val)
    for i, v in ipairs(serverInfos(a1).sights) do
        v.weld.C0 = u10.mountC0(v, u10.sightTheta(v, a2, a3, a4))
    end
end

function u10.applyServerMisc(a1, a2) -- Line: 157; upvalues: serverInfos (val), u10 (val)
    local CFrame_2, v1
    local v2 = {}

    for i, v in ipairs(serverInfos(a1).misc) do
        CFrame_2 = v2[v.base] or v.base.CFrame
        v.theta = u10.aimTheta(v, CFrame_2, v3)
        v1 = u10.mountC0(v, v.theta)
        v.weld.C0 = v1
        v2[v.mount] = CFrame_2 * v1
    end
end

local function localize(a1, a2) -- Line: 168
    local Weld = Instance.new("Weld")
    Weld.Name = a2
    Weld.Part0 = a1.Part0
    Weld.Part1 = a1.Part1
    Weld.C0 = a1.C0
    Weld.C1 = a1.C1
    Weld.Parent = a1.Parent

    a1:Destroy()

    return Weld
end

local function refreshMounts(a1) -- Line: 180; upvalues: u10 (val)
    local v1, v2, v3
    local chassis = a1.chassis
    a1.stage = chassis:GetAttribute("CrewRig")
    local v4 = false
    local v5 = a1

    for i, v in ipairs(chassis:GetDescendants()) do
        if v:IsA("Weld") then
            if v.Name == "CrewMount" or v.Name == "CrewRecoil" then
                v2 = u10.readMount(v)

                if v2 then
                    v1 = v.Name .. "Local"
                    v3 = Instance.new("Weld")
                    v3.Name = v1
                    v3.Part0 = v.Part0
                    v3.Part1 = v.Part1
                    v3.C0 = v.C0
                    v3.C1 = v.C1
                    v3.Parent = v.Parent

                    v:Destroy()

                    v2.weld = v3

                    if v2.kind == "recoil" then
                        table.insert(v5.recoils, v2)
                    else
                        if v2.kind ~= "misc" then
                            table.insert(v5.sights, v2)
                        else
                            table.insert(v5.mounts, v2)
                        end

                        v4 = true
                    end
                end
            end
        end
    end

    if v4 then
        table.sort(
            v5.mounts,
            function(a1, a2) -- Line: 202
                return a1.order < a2.order
            end
        )

        v5.applied = false

        if v5.hz then
            u10.apply(v5, v5.yaw, v5.pitch)
        end
    end
end

function u10.get(a1, a2) -- Line: 212; upvalues: u27 (val), refreshMounts (val), u10 (val)
    local v1 = u27[a1]

    if v1 and v1.hz.Parent and v1.vt.Parent then
        if v1.stage ~= a1:GetAttribute("CrewRig") then
            refreshMounts(v1)
        end

        return v1
    end

    local HullNode = a1:FindFirstChild("HullNode")
    local Turret = a1:FindFirstChild("Turret")
    local AlignPartHz = Turret and Turret:FindFirstChild("AlignPartHz")
    local AlignPartVt = Turret and Turret:FindFirstChild("AlignPartVt")

    if HullNode and AlignPartHz and AlignPartVt then
        local CrewHz = a2 and HullNode:WaitForChild("CrewHz", 10) or HullNode:FindFirstChild("CrewHz")
        local v2 = a2 and AlignPartHz:WaitForChild("CrewVt", 10) or AlignPartHz:FindFirstChild("CrewVt")

        if CrewHz and v2 then
            local v3 = {chassis = a1, hull = HullNode}
            local Attribute = CrewHz:GetAttribute("BaseC0") or CrewHz.C0
            v3.baseHz = Attribute
            local Attribute_2 = v2:GetAttribute("BaseC0") or v2.C0
            v3.baseVt = Attribute_2
            v3.axis = CrewHz:GetAttribute("RingAxis") or Vector3.new(0, 1, 0)
            v3.hzSign = tonumber((CrewHz:GetAttribute("HzSign"))) or 1
            v3.yaw = tonumber((CrewHz:GetAttribute("Yaw"))) or 0
            local v4 = tonumber((v2:GetAttribute("Pitch")))

            if not v4 then
                local LookVector = v2.C0.LookVector
                v4 = math.atan2(LookVector.Y, -LookVector.Z)
            end

            v3.pitch = v4
            v3.mounts = {}
            v3.sights = {}
            v3.recoils = {}
            v3.samples = {}
            v3.miscSamples = {}
            local u143 = v3
            local Weld = Instance.new("Weld")
            Weld.Name = "CrewHzLocal"
            Weld.Part0 = CrewHz.Part0
            Weld.Part1 = CrewHz.Part1
            Weld.C0 = CrewHz.C0
            Weld.C1 = CrewHz.C1
            Weld.Parent = CrewHz.Parent

            CrewHz:Destroy()

            u143.hz = Weld
            local Weld_2 = Instance.new("Weld")
            Weld_2.Name = "CrewVtLocal"
            Weld_2.Part0 = v2.Part0
            Weld_2.Part1 = v2.Part1
            Weld_2.C0 = v2.C0
            Weld_2.C1 = v2.C1
            Weld_2.Parent = v2.Parent

            v2:Destroy()

            u143.vt = Weld_2

            for k in next, u27 do
                if not k.Parent then
                    u27[k] = nil
                end
            end

            u27[a1] = u143
            a1.Destroying:Once(function() -- Line: 255; upvalues: u27 (upval), a1 (val), u143 (ref)
                if u27[a1] == u143 then
                    u27[a1] = nil
                end
            end)

            refreshMounts(u143)
            u10.apply(u143, u143.yaw, u143.pitch)

            return u143
        end

        return nil
    end

    return nil
end

function u10.apply(a1, a2, a3) -- Line: 265; upvalues: u10 (val)
    if a1.applied and a2 == a1.yaw and a3 == a1.pitch then
        return
    end

    local v1, v2 = u10.cframes(a1, a2, a3)
    a1.hz.C0 = v1
    a1.vt.C0 = v2
    a1.yaw = a2
    a1.pitch = a3
    a1.applied = true

    for i, v in ipairs(a1.sights) do
        v.weld.C0 = u10.mountC0(v, u10.sightTheta(v, a2, a3, a1.hzSign))
    end
end

local function pushSample(a1, a2) -- Line: 280
    local v1 = os.clock()
    local v2 = #a1
    local v3 = a1[v2]

    if v3 then
        local v4 = v1 - v3.t

        if v4 < 0.001 then
            v3.v = a2
            return
        end

        a1.gap = a1.gap and a1.gap + (v4 - a1.gap) * 0.25 or v4
    end

    a1[v2 + 1] = {t = v1, v = a2}
end

local function sampleAt(a1, a2) -- Line: 295
    local v1, v2
    local v3 = #a1

    if v3 == 0 then
        return nil
    end

    local v4 = math.clamp((a1.gap or 0.1) * 2, 0.08, 0.35)
    local v5 = os.clock() - v4

    while v3 > 2 do
        if not (a1[2].t < v5) then
            break
        end

        table.remove(a1, 1)

        v3 = v3 - 1
    end

    if v5 <= a1[1].t then
        return a1[1].v
    end

    if a1[v3].t <= v5 then
        return a1[v3].v
    end

    local v6 = v3 - 1

    for i = 1, v6 do
        v1 = a1[i]
        v2 = a1[i + 1]

        if v5 <= v2.t then
            return a2(v1.v, v2.v, (v5 - v1.t) / math.max(v2.t - v1.t, 0.0001))
        end
    end

    return a1[v3].v
end

local function lerpAngles(a1, a2, a3) -- Line: 321
    return Vector2.new(a1.X + ((a2.X - a1.X + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * a3, a1.Y + (a2.Y - a1.Y) * a3)
end

local function lerpVec(a1, a2, a3) -- Line: 325
    return a1:Lerp(a2, a3)
end

function u10.push(a1, a2, a3) -- Line: 329; upvalues: pushSample (val)
    pushSample(a1.samples, Vector2.new(a2, a3))
end

function u10.stepRemote(a1) -- Line: 333; upvalues: sampleAt (val), lerpAngles (val), u10 (val)
    local v1 = sampleAt(a1.samples, lerpAngles)

    if v1 then
        u10.apply(a1, (v1.X + 3.141592653589793) % 6.283185307179586 - 3.141592653589793, v1.Y)
    end
end

function u10.pushMisc(a1, a2) -- Line: 340; upvalues: pushSample (val)
    pushSample(a1.miscSamples, a2)
end

function u10.stepRemoteMisc(a1) -- Line: 344; upvalues: sampleAt (val), lerpVec (val)
    local v1 = sampleAt(a1.miscSamples, lerpVec)

    if v1 then
        a1.miscTarget = v1
    end
end

function u10.aimMisc(a1, a2) -- Line: 351
    a1.miscTarget = a2
end

function u10.stepMounts(a1, a2) -- Line: 355; upvalues: u10 (val)
    local CFrame_2, v1

    if #a1.mounts == 0 then
        return
    end

    local v2 = 1 - math.exp(-14 * a2)
    local v3 = {}
    local miscTarget = a1.miscTarget

    for i, v in ipairs(a1.mounts) do
        CFrame_2 = v3[v.base] or v.base.CFrame

        if miscTarget and u10.mountAlive(v) then
            v.target = u10.aimTheta(v, CFrame_2, miscTarget)
        end

        v1 = v.target - v.theta

        if not v.lo then
            v1 = (v1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
        end

        if 1e-05 < (math.abs(v1)) then
            v.theta = v.theta + v1 * v2
            v.weld.C0 = u10.mountC0(v, v.theta)
        end

        v3[v.mount] = CFrame_2 * v.weld.C0
    end
end

function u10.recoil(a1, a2, a3, a4) -- Line: 379; upvalues: TweenService (val), u10 (val)
    local holder, u48

    for i, v in ipairs(a1.recoils) do
        holder = v.holder

        if holder then
            if a2 ~= holder and not a2:IsDescendantOf(holder) then
                continue
            end

            if v.tween then
                v.tween:Cancel()
            end

            u48 = TweenService:Create(
                v.weld,
                TweenInfo.new(0.05, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
                {C0 = u10.recoilC0(v, -a3)}
            )
            v.tween = u48

            u48:Play()

            task.delay(
                0.05,
                function() -- Line: 389; upvalues: v (val), u48 (val), TweenService (upval), a4 (val), u10 (upval)
                    if v.tween ~= u48 then
                        return
                    end

                    local v1 = TweenService:Create(
                        v.weld,
                        TweenInfo.new(math.max(a4 / 200, 0.05), Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
                        {C0 = u10.recoilC0(v, 0)}
                    )
                    v.tween = v1

                    v1:Play()
                end
            )

            return true
        end
    end

    return false
end

function u10.rigged(a1) -- Line: 403
    local v1 = false

    if a1 ~= nil then
        v1 = a1:GetAttribute("CrewRig") ~= nil
    end

    return v1
end

function u10.ghostOwner(a1) -- Line: 407; upvalues: CrewRole (val)
    if not CrewRole then
        return false
    end

    local chassis = a1.chassis
    local v1 = CrewRole.isGunner()

    if v1 then
        v1 = not CrewRole.out()

        if v1 then
            v1 = false

            if CrewRole.chassisName() == chassis.Name then
                v1 = false

                if chassis.Parent ~= nil then
                    v1 = not chassis:GetAttribute("Dead")
                end
            end
        end
    end

    return v1
end

function u10.stepGhost(a1, a2) -- Line: 415
    a1.ghost = nil
    shared.crewGhostActive = nil

    return false
end

return u10