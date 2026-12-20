-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.CrewAim
-- Decompile time: 19.91 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CrewWelds = require(ReplicatedStorage.VehicleModuleScripts:WaitForChild("CrewWelds"))
local u12 = {}
u12.__index = u12

local function wrapAngle(a1) -- Line: 18
    return (a1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
end

local function parseLimits(a1) -- Line: 22
    local v1, v2 = string.match(tostring(a1), "([^,]+),([^,]+)")
    return tonumber(v1) or -180, tonumber(v2) or 180
end

local function hingeOf(a1, a2, a3) -- Line: 27
    local GyroPartRoll = a3:FindFirstChild("GyroPartRoll") or a3:FindFirstChild("AlignPartRoll")
    local TurretHinge = a2:FindFirstChild("TurretHinge")
        or GyroPartRoll and GyroPartRoll:FindFirstChild("TurretHinge")
    local v1 = a3:FindFirstChild("AlignPartVt")

    return TurretHinge, v1 and v1:FindFirstChild("HingeConstraint")
end

function u12.new(a1) -- Line: 35; upvalues: CrewWelds (val), u12 (val), hingeOf (val), ReplicatedStorage (val)
    local chassis = a1.chassis
    local HullNode = chassis and chassis:FindFirstChild("HullNode")
    local Turret = chassis and chassis:FindFirstChild("Turret")

    if HullNode and Turret then
        local v1 = CrewWelds.get(chassis, true)

        if not v1 then
            return nil
        end

        local v2 = setmetatable(
            {},
            u12
        )
        v2.module = a1
        v2.chassis = chassis
        v2.hullNode = HullNode
        v2.entry = v1
        v2.hzSign = tonumber(v1.hzSign) or 1
        local Config = chassis.Turret[chassis.TurretStr.Value].Config
        local v3, v4 = string.match(tostring(Config.HzLimits.Value), "([^,]+),([^,]+)")
        local v5 = tonumber(v3) or -180
        local v6 = tonumber(v4) or 180
        local v7, v8 = string.match(tostring(Config.VtLimits.Value), "([^,]+),([^,]+)")
        local v9 = tonumber(v7) or -180
        local v10 = tonumber(v8)
        v4 = false

        if v5 <= -180 then
            v4 = v6 >= 180
        end

        v2.hzFull = v4
        v4 = math.rad(v5)
        v7 = math.rad(v6)
        v2.cfgHzLo = v4
        v2.cfgHzHi = v7
        v4 = math.rad(v9)
        v7 = math.rad(v10 or 180)
        v2.cfgVtLo = v4
        v2.cfgVtHi = v7
        v4, v7 = hingeOf(chassis, HullNode, Turret)
        v2.hzHinge = v4
        v2.vtHinge = v7
        v2.servoSpeedHz = tonumber(a1.storeSpeedHz) or 1
        v2.servoSpeedVt = tonumber(a1.storeSpeedVt) or 1
        local Responsiveness = Config:FindFirstChild("Responsiveness")
        v2.servoResp = Responsiveness and tonumber(Responsiveness.Value) or 50
        v2.yaw = v1.yaw
        v2.pitch = v1.pitch
        v2.omegaHz = 0
        v2.omegaVt = 0
        v2.hzVel = 0
        v2.vtVel = 0
        v2.hzResp = 0
        v2.vtResp = 0
        v2.yawTarget = v2.yaw
        v2.pitchTarget = v2.pitch
        v2.hzMult = 1
        v2.vtMult = 1
        v2.remote = ReplicatedStorage:FindFirstChild("CrewTurret")
        v2.lastSend = 0

        CrewWelds.apply(v1, v2.yaw, v2.pitch)

        return v2
    end

    return nil
end

function u12.setGoals(a1, a2, a3, a4, a5) -- Line: 82
    if a4 then
        a1.hzMult = a4
    end

    if a5 then
        a1.vtMult = a5
    end

    a1.hzGoalLook = a2.LookVector
    a1.vtGoalLook = a3.LookVector
end

function u12:hzLimits() -- Line: 93
    local hzHinge = self.hzHinge

    if hzHinge and hzHinge.LimitsEnabled then
        local v1 = math.rad(hzHinge.LowerAngle)
        local v2 = math.rad(hzHinge.UpperAngle)

        if self.hzSign < 0 then
            local v3 = -v2
            v2 = -v1
            v1 = v3
        end

        return true, v1, v2
    end

    if self.hzFull then
        return false, -3.141592653589793, 3.141592653589793
    end

    return true, self.cfgHzLo, self.cfgHzHi
end

function u12:vtLimits() -- Line: 108
    local vtHinge = self.vtHinge

    if vtHinge and vtHinge.LimitsEnabled then
        return -math.rad(vtHinge.UpperAngle), -math.rad(vtHinge.LowerAngle)
    end

    return self.cfgVtLo, self.cfgVtHi
end

function u12:refreshTargets() -- Line: 116; upvalues: CrewWelds (val)
    local v1, v2
    local CFrame = self.hullNode.CFrame
    local axis = self.entry.axis
    local v3, v4, v5 = self:hzLimits()

    if self.hzGoalLook then
        v1 = CFrame:VectorToObjectSpace(self.hzGoalLook)
        v1 = v1 - v1:Dot(axis) * axis

        if 0.0001 < v1.Magnitude then
            v2 = math.atan2(-v1.X, -v1.Z)

            if v3 then
                v2 = math.clamp((v2 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793, v4, v5)
            end

            self.yawTarget = v2
        end
    end

    if self.vtGoalLook then
        v4 = (CrewWelds.turretCFrame(self.entry, self.hullNode, self.yawTarget)):VectorToObjectSpace(self.vtGoalLook)

        if 0.0001 < v4.Magnitude then
            v1, v2 = self:vtLimits()
            self.pitchTarget = math.clamp(math.atan2(v4.Y, -v4.Z), v1, v2)
        end
    end
end

function u12:rates(a2) -- Line: 141; upvalues: CrewWelds (val)
    local hzVel_2, servoResp, servoResp_2, v1, v2, vtVel_2
    local module = self.module

    if not (module.stabiliserActive == true) then
        self.hzVel = 0
        self.vtVel = 0
        self.hzResp = 0
        self.vtResp = 0
        hzVel_2 = self.servoSpeedHz * math.max(self.hzMult, 0)
        vtVel_2 = self.servoSpeedVt * math.max(self.vtMult, 0)
        servoResp = self.servoResp
        servoResp_2 = self.servoResp
    else
        local v3 = shared.TurretWeight or 1
        local GunWeight = shared.GunWeight
        local v4 = math.clamp(v3 * 1.25 / (v3 + (GunWeight or 1)), 0, 1)
        v2 = math.clamp(self.hzMult / math.max(shared.hzMult or 1, 1e-06), 0, 1)
        v3 = math.clamp(self.vtMult / math.max(shared.vtMult or 1, 1e-06), 0, 1)
        local qtune = shared.qtune
        local v5 = math.clamp((shared.HzTraverse or self.servoSpeedHz) * (shared.hzMult or 1) * v4 * v2 * (qtune and qtune.hz or 1), 0, 999)
        v2 = math.clamp((shared.VtTraverse or self.servoSpeedVt) * (shared.vtMult or 1) * v4 * v3 * (qtune and qtune.vt or 1), 0, 999)
        local v6 = if not (self.hzVel < v5) then 0.2 else 0.2
        v4 = if not (self.vtVel < v2) then 1 else 2
        self.hzVel = self.hzVel + (v5 - self.hzVel) * (1 - math.exp(-v6 * a2))
        self.vtVel = self.vtVel + (v2 - self.vtVel) * (1 - math.exp(-v4 * a2))
        v5 = if not (0.01 < self.hzVel) then 0 else 70
        v2 = if not (0.01 < self.vtVel) then 0 else 70
        self.hzResp = self.hzResp + (v5 - self.hzResp) * (1 - math.exp(-v6 * a2))
        self.vtResp = self.vtResp + (v2 - self.vtResp) * (1 - math.exp(-v4 * a2))
        hzVel_2 = self.hzVel
        vtVel_2 = self.vtVel
        servoResp = math.max(self.hzResp, 1)
        servoResp_2 = math.max(self.vtResp, 1)
    end

    if v1 then
        local Attribute = self.hullNode:GetAttribute("SyncAngVel")
            or self.hullNode.AssemblyAngularVelocity
        v2 = self.hullNode.CFrame:VectorToWorldSpace(self.entry.axis)
        local RightVector = (CrewWelds.turretCFrame(self.entry, self.hullNode, self.yaw)).RightVector
        hzVel_2 = hzVel_2 + math.abs((Attribute:Dot(v2)))
        vtVel_2 = vtVel_2 + math.abs((Attribute:Dot(RightVector)))
    end

    if self.hzMult <= 0 or module.hzFixed then
        hzVel_2 = 0
    end

    if self.vtMult <= 0 or module.vtFixed then
        vtVel_2 = 0
    end

    return hzVel_2, vtVel_2, servoResp, servoResp_2, v1
end

function u12.step(a1, a2) -- Line: 186; upvalues: CrewWelds (val)
    if a1.chassis.Parent and not a1.chassis:GetAttribute("Dead") then
        if a2 <= 0 then
            return
        end

        a1:refreshTargets()

        local v1, v2, v3, v4, v5 = a1:rates(a2)
        local v6, v7, v8 = a1:hzLimits()
        local v9, v10 = a1:vtLimits()
        local v11 = v6 and a1.yawTarget - a1.yaw
            or (a1.yawTarget - a1.yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
        local v12 = a1.pitchTarget - a1.pitch
        local v13 = math.clamp(v11 * v3, -v1, v1)
        local v14 = math.clamp(v12 * v4, -v2, v2)
        local v15 = 1 - math.exp(-(v5 and v3 or 200) * a2)
        v3 = 1 - math.exp(-(v5 and v4 or 200) * a2)
        a1.omegaHz = a1.omegaHz + (v13 - a1.omegaHz) * v15
        a1.omegaVt = a1.omegaVt + (v14 - a1.omegaVt) * v3

        if v1 <= 0 then
            a1.omegaHz = 0
        end

        if v2 <= 0 then
            a1.omegaVt = 0
        end

        v15 = a1.omegaHz * a2
        local v16 = math.abs(v15)

        if math.abs(v11) < v16 and v15 > 0 == (v11 > 0) then
            v15 = v11
        end

        v14 = a1.omegaVt * a2
        v16 = math.abs(v14)

        if math.abs(v12) < v16 and v14 > 0 == (v12 > 0) then
            v14 = v12
        end

        a1.yaw = a1.yaw + v15
        a1.pitch = a1.pitch + v14

        if not v6 then
            a1.yaw = (a1.yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
        else
            a1.yaw = math.clamp(a1.yaw, v7, v8)
        end

        a1.pitch = math.clamp(a1.pitch, v9, v10)
        CrewWelds.apply(a1.entry, a1.yaw, a1.pitch)

        v15 = os.clock()

        if a1.remote and 0.05 <= v15 - a1.lastSend then
            if a1.sentYaw ~= a1.yaw or a1.sentPitch ~= a1.pitch then
                a1.lastSend = v15
                a1.sentYaw = a1.yaw
                a1.sentPitch = a1.pitch

                a1.remote:FireServer(a1.yaw, a1.pitch)
            end
        end
    end
end

function u12.hingeAngles(a1) -- Line: 240
    return (math.deg(a1.yaw)) * a1.hzSign, -math.deg(a1.pitch)
end

function u12.angularRates(a1) -- Line: 244
    return a1.omegaHz, a1.omegaVt
end

function u12.onTarget(a1) -- Line: 248
    local v1 = false

    if (math.abs(a1:hzLimits() and a1.yawTarget - a1.yaw or (a1.yawTarget - a1.yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793))
        < 0.008726646259971648 then
        v1 = (math.abs(a1.pitchTarget - a1.pitch)) < 0.008726646259971648
    end

    return v1
end

return u12