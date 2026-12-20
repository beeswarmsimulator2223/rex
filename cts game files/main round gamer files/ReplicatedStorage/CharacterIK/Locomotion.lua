-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Locomotion
-- Decompile time: 1223.36 ms

local v1, v2
local Stance = require(script.Parent.Stance)
local Steps = require(script.Parent.Steps)
local Rig = require(script.Parent.Rig)
local Gait = require(script.Parent.Gait)
local Net = require(script.Parent.Net)
local ZeroG = script.Parent:FindFirstChild("ZeroG")
local u34 = ZeroG

if u34 then
    u34 = require(ZeroG)
end

local u47 = script.Parent:FindFirstChild("Climb")

if u47 then
    u47 = require(script.Parent.Climb)
end

local Mantle = script.Parent:FindFirstChild("Mantle")
local u57 = Mantle

if u57 then
    u57 = require(Mantle)
end

local v3 = script.Parent:FindFirstChild("Idle")
local u68 = v3

if u68 then
    u68 = require(v3)
end

v3 = script.Parent:FindFirstChild("Hold")
local u79 = v3

if u79 then
    u79 = require(v3)
end

v3 = script.Parent:FindFirstChild("Hatch")
local u90 = v3

if u90 then
    u90 = require(v3)
end

local u91 = {}
u91.__index = u91
local new = Vector3.new
local identity = CFrame.identity
u91.WalkSpeed = 3
u91.RunSpeed = 24
u91.RunLookBy = 12
u91.StopTime = 0.3
u91.Decel = 26
u91.MinDecel = 6
u91.DashFrom = 7
u91.DashTime = 0.65
u91.DashRamp = 0.05
local u108 = math.sqrt(u91.RunSpeed) * 2 / u91.DashTime

local function isDash(a1) -- Line: 78; upvalues: u91 (val)
    local v1 = false

    if a1 ~= nil then
        v1 = u91.DashFrom < a1
    end

    return v1
end

function u91.decelRate(a1, a2, a3)
    -- Line: 84
    -- upvalues: u91 (val), u108 (val)
    -- types: a1: number, a2: number?, a3: number?
    local v1 = false

    if a2 ~= nil then
        v1 = u91.DashFrom < a2
    end

    if not v1 then
        return (math.min(u91.Decel, (math.max(a1 / u91.StopTime, u91.MinDecel))))
    end

    v1 = math.clamp((a3 or u91.DashRamp) / u91.DashRamp, 0, 1)

    return (math.max(u108 * math.sqrt((math.max(a1, 0))) * (v1 * 0.4 * v1 * (3 - v1 * 2) + 0.6), 1.5))
end

local function dashRest(a1, a2, a3) -- Line: 94; upvalues: u91 (val)
    local v1
    local v2 = 0
    local v3 = 0
    local v4 = a1

    while v4 > 0 do
        if not (v2 < 3) then
            break
        end

        v1 = v4 - u91.decelRate(v4, a2, (a3 or 0) + v2) * 0.008333333333333333
        v3 = v3 + (v4 + math.max(v1, 0)) * 0.5 * 0.008333333333333333
        v4 = v1
        v2 = v2 + 0.008333333333333333
    end

    return v2, v3
end

function u91.stopTime(a1, a2, a3)
    -- Line: 107
    -- upvalues: u91 (val), dashRest (val)
    -- types: a1: number, a2: number?, a3: number?
    local v1
    local v2 = false

    if a2 ~= nil then
        v2 = u91.DashFrom < a2
    end

    if v2 then
        return (dashRest(a1, a2, a3))
    end

    local StopTime = u91.StopTime
    local Decel = u91.Decel
    local MinDecel = u91.MinDecel
    local v3 = Decel * StopTime
    local v4 = MinDecel * StopTime
    local v5 = 0

    if not (v3 < a1) then
        v1 = a1
    else
        v5 = v5 + (a1 - v3) / Decel
        v1 = v3
    end

    if v4 < v1 then
        v5 = v5 + StopTime * math.log(v1 / v4)
        v1 = v4
    end

    return v5 + v1 / MinDecel
end

function u91.stopDistance(a1, a2, a3)
    -- Line: 126
    -- upvalues: u91 (val), dashRest (val)
    -- types: a1: number, a2: number?, a3: number?
    local v1
    local v2 = false

    if a2 ~= nil then
        v2 = u91.DashFrom < a2
    end

    if v2 then
        local v3
        _, v3 = dashRest(a1, a2, a3)

        return v3
    end

    local StopTime = u91.StopTime
    local Decel = u91.Decel
    local MinDecel = u91.MinDecel
    local v4 = 0
    local v5 = Decel * StopTime
    local v6 = MinDecel * StopTime

    if not (v5 < a1) then
        v1 = a1
    else
        v4 = v4 + (a1 * a1 - v5 * v5) / (2 * Decel)
        v1 = v5
    end

    if v6 < v1 then
        v4 = v4 + StopTime * (v1 - v6)
        v1 = v6
    end

    return v4 + v1 * v1 / (2 * MinDecel)
end

local u116 = {2.5, 6.5}
local u119 = {0.22, 0.14, 0.32}
local DashFrom = u91.DashFrom
local u124 = {
    walk = {
        S = 3.4,
        beta = 0.6,
        tan = 0.85,
        lift = 0.28,
        width = 0.24,
        zOff = -0.08,
        heel = 14,
        toe = -38,
        swingPitch = 6,
        toeOut = 5,
    },
    run = {
        S = 12.5,
        beta = 0.22,
        tan = 0.7,
        lift = 1.35,
        width = 0.195,
        zOff = -0.3,
        heel = 18,
        toe = -65,
        swingPitch = -25,
        toeOut = 3,
    },
}
local u127 = {}

for i in u124.walk do
    table.insert(u127, i)
end

local function damp(a1, a2, a3, a4) -- Line: 290
    return a1 + (a2 - a1) * (1 - math.exp(-a3 * a4))
end

local function smoothstep(a1, a2, a3) -- Line: 294
    local v1 = math.clamp((a3 - a1) / (a2 - a1), 0, 1)
    return v1 * v1 * (3 - v1 * 2)
end

local function lerp(a1, a2, a3) -- Line: 299
    return a1 + (a2 - a1) * a3
end

local function soft(a1, a2) -- Line: 304
    return a2 * math.tanh(a1 / a2)
end

local function hermite(a1, a2, a3, a4, a5) -- Line: 308
    local v1 = a5 * a5
    local v2 = a5 * a5 * a5

    return (2 * v2 - 3 * v1 + 1) * a1 + (v2 - 2 * v1 + a5) * a2
        + (-2 * v2 + 3 * v1) * a3
        + (v2 - v1) * a4
end

local function footCycle(a1, a2) -- Line: 314
    local v1, v2, v3, v4, v5
    local beta = a1.beta
    local v6 = beta * a1.S
    local v7 = v6 * 0.5

    if a2 < beta then
        v3 = a2 / beta

        if v3 < 0.2 then
            local heel = a1.heel
            v1 = math.clamp((v3 - 0) / 0.2, 0, 1)
            v4 = heel * (1 - v1 * v1 * (3 - v1 * 2))
        elseif not (v3 < 0.5) then
            local toe = a1.toe
            v5 = math.clamp((v3 - 0.5) / 0.5, 0, 1)
            v4 = toe * (v5 * v5 * (3 - v5 * 2))
        else
            v4 = 0
        end

        return v7 - v3 * v6, 0, v4, 1, nil
    end

    v3 = (a2 - beta) / (1 - beta)
    v4 = -v6 * (1 - beta) / beta * a1.tan
    local v8 = -v7
    local v9 = v3 * v3
    v5 = v3 * v3 * v3
    v6 = (2 * v5 - 3 * v9 + 1) * v8 + (v5 - 2 * v9 + v3) * v4
        + (-2 * v5 + 3 * v9) * v7
        + (v5 - v9) * v4
    v4 = v3 ^ 0.85
    local lift = a1.lift
    v9 = v4 < 0.5 and math.sin(3.141592653589793 * v4)
        or math.sin(3.141592653589793 * v4) ^ 1.6
    v7 = lift * v9

    if v3 < 0.25 then
        local toe_2 = a1.toe
        v4 = math.clamp((v3 - 0) / 0.25, 0, 1)
        v8 = toe_2 * (1 - 0.4 * (v4 * v4 * (3 - v4 * 2)))
    elseif not (v3 < 0.5) then
        local swingPitch_2 = a1.swingPitch
        local heel_2 = a1.heel
        v2 = math.clamp((v3 - 0.5) / 0.35, 0, 1)
        v1 = v2 * v2 * (3 - v2 * 2)
        v8 = swingPitch_2 + (heel_2 - swingPitch_2) * v1
    else
        v9 = a1.toe * 0.6
        local swingPitch = a1.swingPitch
        local v10 = math.clamp((v3 - 0.25) / 0.25, 0, 1)
        v1 = v10 * v10 * (3 - v10 * 2)
        v8 = v9 + (swingPitch - v9) * v1
    end

    v2 = math.clamp((v3 - 0) / 0.12, 0, 1)
    v5 = 1 - v2 * v2 * (3 - v2 * 2)
    v2 = math.clamp((v3 - 0.9) / 0.09999999999999998, 0, 1)

    return v6, v7, v8, v5 + v2 * v2 * (3 - v2 * 2), v3
end

local function footPhase(a1, a2, a3, a4, a5) -- Line: 355
    local v1
    local beta = a3.beta

    if a1.cyc == nil then
        a1.cyc = if not (a2 < beta) then "swing" else "stance"
        v1 = a2 < beta and a2 / beta or (a2 - beta) / (1 - beta)
        a1.cs = v1
    end

    v1 = math.clamp(1 + 3 * ((a2 - (not (a1.cyc ~= "stance") and a1.cs * beta or beta + a1.cs * (1 - beta)) + 0.5) % 1 - 0.5), 0.65, 1.5)
    local v2 = not (a1.cyc ~= "stance") and beta or 1 - beta
    local v3 = a5 * a4 * v1 / v2

    if a1.cyc == "swing" then
        v3 = math.max(v3, a5 / 0.55)
    end

    a1.cs = a1.cs + v3

    if 1 <= a1.cs then
        v3 = (a1.cs - 1) * v2
        a1.cyc = if a1.cyc ~= "stance" then "stance" else "swing"
        a1.cs = math.min(v3 / (not (a1.cyc ~= "stance") and beta or 1 - beta), 0.99)
    end

    return not (a1.cyc ~= "stance") and a1.cs * beta or beta + a1.cs * (1 - beta)
end

function u91.remainAfter(a1, a2, a3, a4)
    -- Line: 381
    -- upvalues: u91 (val)
    -- types: a1: number, a2: number, a3: number?, a4: number?
    local v1 = 0
    local v2 = a4 or 0
    local v3 = a1

    while v3 > 0 do
        if not (v1 < a2) then
            break
        end

        v3 = v3 - u91.decelRate(v3, a3, v2 + v1) * 0.008333333333333333
        v1 = v1 + 0.008333333333333333
    end

    return u91.stopDistance(math.max(v3, 0), a3, v2 + v1)
end

local function debugOn() -- Line: 396
    return workspace:GetAttribute("IKDebug") == true
end

local function dbgPrint(...) -- Line: 400
    print("[CharacterIK]", string.format(...))
end

local function traceOn() -- Line: 406
    return workspace:GetAttribute("IKTrace") == true
end

local function spring(a1, a2, a3, a4, a5) -- Line: 411
    local v1 = 6.283185307179586 * a3
    a1.v = a1.v + (v1 * v1 * (a2 - a1.x) - 2 * a4 * v1 * a1.v) * a5
    a1.x = a1.x + a1.v * a5

    return a1.x
end

function u91.new(a1, a2, a3, a4)
    -- Line: 419
    -- upvalues: u91 (val), Rig (val), Stance (val), Steps (val), u68 (val), Gait (val)
    -- types: a1: userdata, a2: userdata, a3: userdata?, a4: number?
    local arms, v1
    local u7 = setmetatable(
        {},
        u91
    )
    u7.model = a1
    u7.root = a2
    u7.humanoid = a3
    u7.rig = Rig.get(a1)
    u7.k = a4 or Rig.scale(a1, u7.rig)
    u7.stance = Stance.new(a1, a2, u7.rig, u7.k)
    u7.steps = Steps.new(a1, a2)
    u7.stepPlant = {}
    u7.space = u7.stance.space
    local skel = u7.stance.skel
    u7.skel = skel
    u7.bones = {}

    for i, j in u7.rig.Body do
        u7.bones[i] = (skel:bone(j))
    end

    u7.arms = {}

    for k, n in u7.rig.Arms do
        arms = u7.arms
        v1 = {
            upper = skel:bone(n.upper),
            fore = skel:bone(n.fore),
            hand = skel:bone(n.hand),
            shoulder = skel:bone(n.shoulder),
        }
        arms[k] = v1
    end

    u7.rootBone = u7.stance.rootBone
    u7.floorY = u7.stance.floorY
    u7.restZ = {}

    for m, i5 in u7.stance.legs do
        u7.restZ[m] = i5.foot.P.Z
    end

    u7.phase = 0
    u7.speed = 0
    u7.dir = Vector3.new(0, 0, -1)
    u7.moving = false
    u7.locoW = 0
    u7.runW = 0
    u7.airW = 0
    u7.grounded = true
    u7.airTime = 0
    u7.vy = 0
    u7.lastVel = Vector3.new(0, 0, 0)
    u7.accel = Vector3.new(0, 0, 0)
    u7.t = math.random() * 10
    u7.land = {x = 0, v = 0}
    u7.lean = {x = 0, v = 0}
    u7.bank = {x = 0, v = 0}
    u7.armLag = {x = 0, v = 0}
    u7.surge = {x = 0, v = 0}
    u7.yawSpring = nil
    u7.follow = {}
    u7.legYaw = 0
    u7.prepT = 0
    u7.crouch = 0
    u7.rest = {L = {w = 0, clock = math.random() * 0.1}, R = {w = 0, clock = 0}}
    u7.armsOut = {}
    u7.idle = u68 and u68.new()
    u7.bal = {L = 0, R = 0}
    u7.sinceJump = (1 / 0)
    u7.jumpRun = 0
    u7.lead = "L"
    u7.feet = {L = {}, R = {}}
    u7.out = {L = {}, R = {}}
    u7.rot = {}
    u7.gait = {}
    local v2 = Gait.read(a1, u7.rig)
    u7.style = v2
    u7.feetIn = 0.75 * v2.Width
    u7.standIn = 0.75 * v2.StandWidth

    u7.stance:aimKnees((u7.rig.KneeOut or 0) + v2.KneeOut)

    if u7.idle then
        u7.idle.weights = v2.Idle
    end

    u7.styleConn = Gait.watch(
        a1,
        u7.rig,
        function(a1) -- Line: 486; upvalues: u7 (val)
            u7.style = a1
            u7.feetIn = 0.75 * a1.Width
            u7.standIn = 0.75 * a1.StandWidth

            u7.stance:aimKnees((u7.rig.KneeOut or 0) + a1.KneeOut)

            if u7.idle then
                u7.idle.weights = a1.Idle
            end
        end
    )
    u7.rayParams = RaycastParams.new()
    u7.rayParams.FilterType = Enum.RaycastFilterType.Exclude
    u7.rayParams.FilterDescendantsInstances = {a1}
    u7.rayParams.RespectCanCollide = true
    u7.isLocal = false

    return u7
end

function u91:matchGroup() -- Line: 507
    local CollisionGroup
    local Collider = self.root:FindFirstChild("Collider") or self.root

    if (if not self.humanoid then
        Collider.CollisionGroup
    else
        if not self.humanoid.Sit then Collider.CollisionGroup else "Default")
        == self.group then
        return
    end

    self.group = CollisionGroup
    self.rayParams.CollisionGroup = CollisionGroup
    self.stance.params.CollisionGroup = CollisionGroup

    if self.steps and self.steps.params then
        self.steps.params.CollisionGroup = CollisionGroup
    end
end

function u91:groundCheck(a2, a3) -- Line: 522; upvalues: new (val); types: self: table, a2: userdata, a3: number
    local humanoid = self.humanoid

    if humanoid and self.isLocal then
        local State = humanoid:GetState()

        if State ~= Enum.HumanoidStateType.Jumping
            and State ~= Enum.HumanoidStateType.Freefall then
            return humanoid.FloorMaterial ~= Enum.Material.Air
        end

        return false
    end

    local v1 = -self.floorY + 0.6
    local v2 = false

    if (self.space:raycast(a2.Position, a2:VectorToWorldSpace((new(0, -v1, 0))), self.rayParams))
        ~= nil then
        v2 = a3 < 7
    end

    return v2
end

function u91:findRest(a2, a3) -- Line: 537; upvalues: new (val); types: self: table, a2: userdata, a3: string
    local arms = self.stance.arms and self.stance.arms[a3]
    local v1 = self.stance.legs[a3]

    if arms and v1 then
        local P = arms.thigh.P
        local Y = v1.thigh.P.Y
        v1 = arms.l1 + arms.l2
        local v2 = a2:PointToWorldSpace((new(P.X * 0.4, Y + 0.4, 0)))
        local v3 = a2:VectorToWorldSpace((new((if a3 ~= "L" then 1 else -1) * (math.abs(P.X) + v1), 0, 0)))
        local v4 = self.space:raycast(v2, v3, self.rayParams)

        if v4 then
            local v5 = math.abs(v4.Normal.Y)

            if not (v5 > 0.4) then
                v2 = v4.Position + v3.Unit * 0.2
                local Y_3 = (a2:PointToWorldSpace((new(0, P.Y + 0.8, 0)))).Y
                local v6 = P.Y + 0.8 - (Y - 0.8)
                local v7 = self.space:raycast(new(v2.X, Y_3, v2.Z), new(0, -v6, 0), self.rayParams)

                if v7 and not (v7.Normal.Y < 0.7) and v7.Instance == v4.Instance then
                    local Y_4 = a2:PointToObjectSpace(v7.Position).Y

                    if not (Y_4 < Y - 0.6) and not (P.Y - 0.1 < Y_4) then
                        v6 = v7.Position - v3.Unit * 0.05
                            + Vector3.new(0, 0.07999999821186066, 0)
                        local Magnitude = ((a2:PointToObjectSpace(v6)) - P).Magnitude

                        if v1 * 0.97 < Magnitude then
                            return nil
                        end

                        v5 = a2:VectorToObjectSpace(v4.Normal)
                        local Unit = new(v5.X, 0, v5.Z).Unit
                        v2 = Vector3.new(0, 0, -1) - Unit * Unit.Z * -1
                        v2 = new(v2.X, 0, v2.Z)
                        v2 = 0.001 < v2.Magnitude and v2.Unit or Vector3.new(0, 0, -1)

                        if 0 < v2.Z then
                            v2 = -v2
                        end

                        return v6,
                            {
                                edge = v4.Position + v3.Unit * 0.15,
                                topY = v7.Position.Y,
                                out = -v4.Normal,
                                along = a2:VectorToWorldSpace(v2),
                            }
                    end

                    return nil
                end

                return nil
            end
        end

        return nil
    end

    return nil
end

function u91:findFrontRest(a2) -- Line: 591; upvalues: new (val); types: self: table, a2: userdata
    local arms = self.stance.arms
    local L = self.stance.legs.L

    if arms and arms.L and arms.R and L then
        local Y = arms.L.thigh.P.Y
        local Y_2 = L.thigh.P.Y
        local v1 = self.space:raycast(a2:PointToWorldSpace((new(0, Y_2 + 0.5, 0))), a2:VectorToWorldSpace((new(0, 0, -(0.9 + arms.L.l1)))), self.rayParams)

        if v1 then
            local v2 = math.abs(v1.Normal.Y)

            if not (v2 > 0.4) then
                v2 = a2:VectorToObjectSpace(v1.Normal)
                v2 = new(v2.X, 0, v2.Z)

                if not (v2.Magnitude < 0.001) and not (v2.Unit.Z < 0.7) then
                    local Unit = v2.Unit
                    local v3 = v1.Position - v1.Normal * 0.2
                    local Y_4 = a2:PointToWorldSpace((new(0, Y + 0.8, 0))).Y
                    local v4 = self.space:raycast(new(v3.X, Y_4, v3.Z), new(0, -(Y + 0.8 - (Y_2 - 0.8)), 0), self.rayParams)

                    if v4 and not (v4.Normal.Y < 0.7) and v4.Instance == v1.Instance then
                        local Y_5 = a2:PointToObjectSpace(v4.Position).Y

                        if not (Y_5 < Y_2 - 0.2) and not (Y - 0.1 < Y_5) then
                            local P, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17
                            local v18 = a2:PointToObjectSpace(v1.Position)
                            local v19 = new(Unit.Z, 0, -Unit.X)
                            local v20 = 0.2

                            for i = 0.45, 1.65, 0.3 do
                                v5 = v1.Position - v1.Normal * i
                                v6 = self.space:raycast(new(v5.X, Y_4, v5.Z), new(0, -(Y + 0.8 - (Y_2 - 0.8)), 0), self.rayParams)

                                if not v6
                                    or 0.1 < (math.abs(v6.Position.Y - v4.Position.Y)) then
                                    break
                                end

                                v20 = i
                            end

                            local v21 = {}
                            local v22 = nil
                            local v23 = nil

                            for j, k in arms, v22, v23 do
                                P = k.thigh.P
                                v17 = new(P.X, 0, P.Z)
                                v7 = v17 - Unit * (v17 - new(v18.X, 0, v18.Z)):Dot(Unit)
                                    - Unit * 0.15
                                v8 = v19 * (if 0 <= v19.X ~= (P.X < 0) then -1 else 1)
                                v9 = k.l2 * 0.97
                                v10 = math.max(v20 - 0.25, 0)
                                v11 = math.max(math.abs((v7:Dot(v19))) - 0.15, 0)
                                v12 = math.min(v9, v10)
                                v13 = math.min(math.sqrt((math.max(v9 * v9 - v12 * v12, 0))), v11)
                                v12 = math.sqrt((math.max(v9 * v9 - v13 * v13, 0)))
                                v11 = v8 * v13 - Unit * v12
                                v11 = 0.001 < v11.Magnitude and v11.Unit or -Unit
                                v13 = nil

                                if v10 < v9 * 0.8 then
                                    v12 = math.max(math.abs((v7:Dot(v19))), 0.4)
                                    v8 = v17
                                        - Unit * (v17 - new(v18.X, 0, v18.Z)):Dot(Unit)
                                    v15 = v8 - v19 * v8:Dot(v19)
                                    v16 = v19 * v12
                                    v14 = v15
                                        + v16 * (if P.X < 0 ~= (0 <= v19.X) then 1 else -1)
                                        - Unit * math.clamp(v20 - 0.15, 0.15, 0.5)
                                    v13 = a2:PointToWorldSpace((new(v14.X, Y_5 + 0.08, v14.Z)))
                                    v11 = -Unit
                                end

                                v14 = {
                                    hand = v13,
                                    len = v9,
                                    edge = a2:PointToWorldSpace(v7),
                                    topY = v4.Position.Y,
                                    out = -v1.Normal,
                                    along = a2:VectorToWorldSpace(v11),
                                }
                                v21[j] = v14
                            end

                            return v21
                        end

                        return nil
                    end

                    return nil
                end

                return nil
            end
        end

        return nil
    end

    return nil
end

function u91:idleSpot(a2) -- Line: 675; upvalues: new (val); types: self: table, a2: string
    local v1 = if a2 ~= "L" then 1 else -1
    return (CFrame.Angles(0, self.legYaw, 0))
        * new(v1 * 0.3 * self.standIn, 0, self.restZ[a2])
end

local function stale(a1, a2, a3, a4) -- Line: 685; types: a2: userdata, a3: number, a4: number
    local cf = a1.cf

    if cf and not (a4 <= a3 - a1.t) then
        if 0.04 < (a2.Position - cf.Position).Magnitude then
            return true
        end

        return (a2.LookVector:Dot(cf.LookVector)) < 0.9996573249755573
    end

    return true
end

function u91:lookTarget(a2, a3, a4) -- Line: 697; types: self: table, a2: userdata, a3: number, a4: number
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = 0
    local v9 = 0
    local LookVector = nil
    local v10 = nil

    if self.isLocal then
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            LookVector = CurrentCamera.CFrame.LookVector
            v10 = self.space:p(CurrentCamera.CFrame.Position)
        end
    elseif self.net then
        LookVector = self.net.look
        v10 = self.net.cam and a2.Position + self.space:v(self.net.cam)
    end

    if LookVector ~= nil then
        v1 = a2:VectorToObjectSpace(LookVector)
        v2 = math.atan2(-v1.X, -v1.Z)
        v3 = (math.asin((math.clamp(v1.Y, -1, 1)))) * 0.5

        if (math.abs(v2)) < 1.7453292519943295 then
            v5 = math.clamp((math.abs(v2) - 1.0471975511965976) / 0.6981317007977319, 0, 1)
            v1 = 1 - v5 * v5 * (3 - v5 * 2)
            v8 = math.clamp(v2, -1.0471975511965976, 1.0471975511965976) * v1
            v9 = math.clamp(v3, -0.5235987755982988, 0.20943951023931956) * v1
        end

        local lastCamLook = self.lastCamLook
        v4 = false

        if lastCamLook ~= nil then
            v4 = 0.004 < (lastCamLook - LookVector).Magnitude
        end

        self.lastCamLook = LookVector
        v4 = if not v4 then (self.camStill or 0) + a3 else 0
        self.camStill = v4
    end

    v8 = v8 + math.clamp(a4 * 0.18, -0.6, 0.6)

    if not self.moving then
        v7 = 0
    else
        local v11 = math.clamp((self.dir.Z - 0.25) / 0.5, 0, 1)
        v7 = v11 * v11 * (3 - v11 * 2) * math.min(self.speed / 1.2, 1) or 0
    end

    if v7 > 0.01 then
        local backLook = self.backLook

        if not backLook then
            self.backLook = {side = 1, untilT = 0, next = self.t + 1.5}
        end

        if self.dir.X < -0.15 then
            backLook.side = 1
        elseif 0.15 < self.dir.X then
            backLook.side = -1
        end

        if backLook.next <= self.t then
            backLook.untilT = self.t + 0.6 + math.random() * 0.4
            backLook.next = backLook.untilT + 2 + math.random() * 2.5
        end

        v2 = if not (self.t < backLook.untilT) then 0 else 1
        v4 = backLook.check or 0
        backLook.check = v4 + (v2 - v4) * (1 - math.exp(-6 * a3))
        v8 = v8
            + backLook.side * (0.6632251157578453 + 0.5235987755982988 * backLook.check) * v7
        v9 = v9 - 0.10471975511965978 * v7
    end

    local idle = self.idle and self.idle.cur

    if self.idle then
        if idle
            or self.idle.ok
            or self.seated and self.chairSleep and self.chairSleep.cur then
            v8 = v8 + self.idle.look.yaw
            v9 = v9 + self.idle.look.pitch
        end
    end

    v1 = not self.moving

    if v1 then
        if not v6 then
            v1 = not idle
        else
            v1 = false

            if 1.5 < (self.camStill or 0) then
                v1 = not idle
            end
        end
    end

    local glance = self.glance

    if not glance then
        self.glance = {yaw = 0, pitch = 0, untilT = 0, next = self.t + 2 + math.random() * 3}
    end

    if v1 and glance.next <= self.t then
        glance.yaw = (math.random() * 2 - 1) * 0.6981317007977318
        glance.pitch = (math.random() * 2 - 1) * 0.20943951023931956
        glance.untilT = self.t + 0.6 + math.random() * 1.1
        glance.next = glance.untilT + 2.5 + math.random() * 4
    end

    if v1 and self.t < glance.untilT then
        v8 = v8 + glance.yaw
        v9 = v9 + glance.pitch
    end

    local cam_3 = v10 and self.idle and self.idle.look.cam or 0
    local glare = v10 and self.idle and self.idle.look.glare or 0
    v6 = 1.0471975511965976
    v2 = v8
    v3 = v9

    if cam_3 > 0.001 or glare > 0.001 then
        local P = self.bones.head and self.bones.head.P
            or Vector3.new(0, 2, 0)
        local v12 = a2:PointToObjectSpace(v10) - P
        v4 = math.atan2(-v12.X, -v12.Z)
        v5 = math.clamp(math.atan2(v12.Y, (math.sqrt(v12.X * v12.X + v12.Z * v12.Z))), -0.5235987755982988, 0.3839724354387525)
        v12 = math.max(cam_3, glare)
        v2 = v8 + (v4 - v8) * v12
        v3 = v9 + (v5 - v9) * v12
        local v13 = math.max(cam_3, glare * 0.3 * (0.5 + (self.idle.anger or 0)))
        local v14 = v8
        v8 = v14 + (v4 - v14) * v13
        v9 = v9 + (v5 - v9) * v13 - 0.12217304763960307 * (self.idle.anger or 0) * v12
        v6 = 1.0471975511965976 + 0.6981317007977319 * cam_3
    end

    self.gazeYaw = v2
    self.gazePitch = v3

    return (math.clamp(v8, -v6, v6)),
        (math.clamp(v9, -0.5235987755982988, 0.20943951023931956 + 0.17453292519943295 * cam_3))
end

function u91:eyesUpdate(a2) -- Line: 802; upvalues: new (val); types: self: table, a2: number
    local v1, v2
    local eyes = self.eyes

    if eyes == nil then
        local Eyes = self.rig.Eyes
        v1 = Eyes and self.skel:bone(Eyes.L)
        v2 = Eyes and self.skel:bone(Eyes.R)
        self.eyes = not (not v1 or not v2)
            and {
                x = 0,
                y = 0,
                tx = 0,
                ty = 0,
                hold = 0,
                l = v1,
                r = v2,
                out = Eyes.Out or 0.03,
                inn = Eyes.In or 0.01,
                ud = Eyes.UpDown or 0.015,
            }
            or false
    end

    local look = self.look

    if eyes and look then
        v1 = math.clamp((self.gazeYaw or 0) - look.y, -0.5585053606381855, 0.5585053606381855)
        v2 = math.clamp((self.gazePitch or 0) - look.p, -0.3839724354387525, 0.3839724354387525)
        local idle = self.idle and self.idle.look
        local cam = idle and idle.cam or 0
        local eyeYaw = idle and idle.eyeYaw or 0
        local eyePitch = idle and idle.eyePitch or 0
        eyes.hold = eyes.hold - a2

        if 0.01 < (math.abs(eyeYaw)) + math.abs(eyePitch) then
            v1 = math.clamp(v1 + eyeYaw, -0.5585053606381855, 0.5585053606381855)
            v2 = math.clamp(v2 + eyePitch, -0.3839724354387525, 0.3839724354387525)
            eyes.tx = v1
            eyes.ty = v2
            eyes.hold = 0.3
        end

        local v3 = (math.abs(v1 - eyes.tx)) + math.abs(v2 - eyes.ty)

        if v3 > 0.2617993877991494 and self.face and math.random() < 0.25 then
            self.face.next = math.min(self.face.next, self.t)
        end

        if v3 > 0.08726646259971647 or eyes.hold <= 0 then
            local v4 = 1 - 0.8 * cam
            eyes.tx = v1 + (math.random() - 0.5) * 0.05235987755982989 * v4
            eyes.ty = v2 + (math.random() - 0.5) * 0.03490658503988659 * v4
            eyes.hold = (0.35 + math.random() * 1.4) * (1 + 1.5 * cam)
        end

        v3 = 1 - math.exp(a2 * -38)
        eyes.x = eyes.x + (eyes.tx - eyes.x) * v3
        eyes.y = eyes.y + (eyes.ty - eyes.y) * v3
        v3 = math.clamp(math.max((self.caution or 0) - 0.15, (self.resist or 0) * 1.3) / 0.6, 0, 1)
        local v5 = self.fear or 0
        local v6 = if not ((self.fear or 0) < v3) then 2 else 6
        self.fear = v5 + (v3 - v5) * (1 - math.exp(-v6 * a2))
        local fear = self.fear
        local v7 = math.clamp(eyes.x / 0.5585053606381855, -1, 1)
        v2 = math.clamp((eyes.y - 0.24434609527920614 * fear) / 0.3839724354387525, -1, 1)
        v1 = v7 >= 0 and eyes.out * v7 or eyes.inn * v7
        local v8 = v7 >= 0 and eyes.inn * v7 or eyes.out * v7
        v7 = -eyes.ud * v2

        if fear > 0.01 then
            v2 = self.t * 15
            local v9 = ((math.noise(v2, 3.1)) + 0.5 * math.noise(v2 * 2.3, 7.7)) * 0.0045
                * fear
            v5 = ((math.noise(v2, 11.3)) + 0.5 * (math.noise(v2 * 2.1, 5.9))) * 0.0045 * 0.8
                * fear
            v1 = v1 + v9
            v8 = v8 + v9
            v7 = v7 + v5
        end

        local moves = eyes.moves or {}
        eyes.moves = moves

        table.clear(moves)

        moves[eyes.l] = eyes.l.R * new(v1, 0, v7)
        moves[eyes.r] = eyes.r.R * new(v8, 0, v7)

        self:faceUpdate(a2, moves)

        return moves
    end

    return nil
end

function u91:faceUpdate(a2, a3)
    -- Line: 874
    -- upvalues: Rig (val), u116 (val), u119 (val), identity (val)
    -- types: self: table, a2: number
    local d, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
    local face = self.face

    if face == nil then
        v8 = Rig.facePoses(self.model, self.rig)
        face = false

        if v8 then
            v10 = (self.model:IsA("Model") and self.model:GetScale() or 1)
                / self.space.k
            v9 = {}
            v11 = false
            v13 = nil
            v1 = nil

            for i, j in v8, v13, v1 do
                v3 = {}

                if type(j) == "table" then
                    for k, n in j do
                        v6 = self.skel:bone(k)

                        if v6 and typeof(n) == "CFrame" then
                            table.insert(
                                v3,
                                {
                                    d = v6,
                                    q = v6.R * n.Rotation * v6.Rinv,
                                    t = v6.R * n.Position * v10,
                                }
                            )
                        end
                    end
                end

                if #v3 > 0 then
                    v9[i] = v3
                    v11 = true
                end
            end

            if v11 then
                face = {
                    blink = -10,
                    again = false,
                    keys = v9,
                    next = self.t + 1 + math.random() * 2,
                    w = {},
                }
            end
        end

        if not face then
            self.faceRetry = self.t + 3
        end

        self.face = face
    elseif face == false then
        local t = self.t

        if (self.faceRetry or 0) <= t then
            v8 = Rig.facePoses(self.model, self.rig)
            face = false

            if v8 then
                v10 = (self.model:IsA("Model") and self.model:GetScale() or 1)
                    / self.space.k
                v9 = {}
                v11 = false
                v13 = nil
                v1 = nil

                for m, i5 in v8, v13, v1 do
                    v3 = {}

                    if type(i5) == "table" then
                        for i6, i7 in i5 do
                            v6 = self.skel:bone(i6)

                            if v6 and typeof(i7) == "CFrame" then
                                table.insert(
                                    v3,
                                    {
                                        d = v6,
                                        q = v6.R * i7.Rotation * v6.Rinv,
                                        t = v6.R * i7.Position * v10,
                                    }
                                )
                            end
                        end
                    end

                    if #v3 > 0 then
                        v9[m] = v3
                        v11 = true
                    end
                end

                if v11 then
                    face = {
                        blink = -10,
                        again = false,
                        keys = v9,
                        next = self.t + 1 + math.random() * 2,
                        w = {},
                    }
                end
            end

            if not face then
                self.faceRetry = self.t + 3
            end

            self.face = face
        end
    end

    if not face then
        return
    end

    local t_2 = self.t
    local idle = self.idle and self.idle.look
    local blink = idle and idle.blink

    if blink then
        idle.blink = nil
        v11 = blink == "slow"
        v12 = blink == "double"
        face.blink = t_2
        face.slow = v11
        face.again = v12
        face.next = math.max(face.next, t_2 + u116[1])
    elseif face.next <= t_2 then
        face.blink = t_2
        face.slow = false
        face.again = math.random() < 0.15
        face.next = t_2
            + (u116[1] + (math.random()) * (u116[2] - u116[1]))
                * (1 - 0.55 * (self.idle and self.idle.anger or 0))
    end

    v11 = 0.07
    v12 = 0
    v13 = 0.12

    if face.slow then
        v11 = u119[1]
        v12 = u119[2]
        v13 = u119[3]
    end

    v10 = t_2 - face.blink
    v1 = 0

    if v10 < 0 then
        v1 = 0
    elseif v10 < v11 then
        v2 = math.clamp((v10 - 0) / (v11 - 0), 0, 1)
        v1 = v2 * v2 * (3 - v2 * 2)
    elseif v10 < v11 + v12 then
        v1 = 1
    elseif v10 < v11 + v12 + v13 then
        v2 = v11 + v12
        v3 = v11 + v12 + v13
        local v14 = math.clamp((v10 - v2) / (v3 - v2), 0, 1)
        v1 = 1 - v14 * v14 * (3 - v14 * 2)
    elseif face.again then
        face.again = false
        face.slow = false
        face.blink = t_2 + 0.08
    end

    v13 = (self.idle and self.idle.anger or 0) * (1 - (self.fear or 0))
    v1 = math.max(v1, idle and idle.lids or 0, 0.5 * v13)
    local w = face.w

    table.clear(w)

    local FaceKeys = self.rig.FaceKeys

    for i8, i9 in FaceKeys.Blink do
        w[i9] = v1
    end

    local cam = self.idle and self.idle.look.cam or 0

    if cam > 0.01 then
        for i10, i11 in FaceKeys.Stare do
            v4 = w[i10] or 0
            v5 = i11 * cam
            w[i10] = (math.max(v4, v5))
        end
    end

    if v13 > 0.01 then
        for i12, i13 in FaceKeys.Anger do
            v4 = w[i12] or 0
            v5 = i13 * v13
            w[i12] = (math.max(v4, v5))
        end
    end

    v1 = self.fear or 0

    if v1 > 0.01 then
        for i14, i15 in FaceKeys.Fear do
            v4 = w[i14] or 0
            v5 = i15 * v1
            w[i14] = (math.max(v4, v5))
        end
    end

    local pose = self.pose and self.pose.rot
    v2 = nil
    v3 = nil

    for i16, i17 in w, v2, v3 do
        v13 = false

        if i17 > 0.001 then
            v13 = face.keys[i16]
        end

        if v13 then
            v4 = nil
            v5 = nil

            for i18, i19 in v13, v4, v5 do
                if pose then
                    d = i19.d
                    v7 = pose[i19.d] or identity
                    pose[d] = v7 * identity:Lerp(i19.q, i17)
                end

                a3[i19.d] = (a3[i19.d] or Vector3.new(0, 0, 0)) + i19.t * i17
            end
        end
    end
end

function u91:duckProbe(a2, a3) -- Line: 989; upvalues: new (val); types: self: table, a2: userdata, a3: number
    local v1
    local head = self.bones.head

    if head and self.stance.probes then
        local Y_2, v2, v3
        local v4 = head.P.Y + self.rig.HeadTop
        local Y = self.bones.chest and self.bones.chest.P.Y
            or head.P.Y - 1
        v1 = Y - 0.2
        local v5 = self.moving and self.dir * (0.9 + 0.25 * self.speed)
            or Vector3.new(0, 0, 0)
        local duckMemo = self.duckMemo or {}
        self.duckMemo = duckMemo

        if not self.moving then
            local t = self.t
            local cf = duckMemo.cf

            if not (if not cf or 0.1 <= t - duckMemo.t then
                true
            else
                if not (0.04 < (a2.Position - cf.Position).Magnitude) then
                    (a2.LookVector:Dot(cf.LookVector)) < 0.9996573249755573
                else
                    true) then
                local need = duckMemo.need
                v3 = self.duck or 0
                v2 = if not ((self.duck or 0) < need) then 3 else 20
                self.duck = v3 + (need - v3) * (1 - math.exp(-v2 * a3))

                return
            end
        end

        local t_2 = self.t
        duckMemo.cf = a2
        duckMemo.t = t_2
        local v6 = (1 / 0)
        local v7 = nil
        v3 = {}
        local v8 = v5 * 0.5 + Vector3.new(0, 0, -0.3499999940395355)
        v3[1] = (Vector3.new(0, 0, -0.3499999940395355))
        v3[2] = (Vector3.new(-0.44999998807907104, 0, -0.30000001192092896))
        v3[3] = (Vector3.new(0.44999998807907104, 0, -0.30000001192092896))
        v3[4] = v8
        v3[5] = v5 + Vector3.new(0, 0, -0.3499999940395355)

        for i, j in v3 do
            v8 = self.space:raycast(a2:PointToWorldSpace((new(j.X, v1, j.Z))), a2:VectorToWorldSpace((new(0, v4 + 0.5 - v1, 0))), self.stance.params)

            if v8 then
                Y_2 = a2:PointToObjectSpace(v8.Position).Y

                if Y_2 < v6 then
                    v6 = Y_2
                    v7 = j
                end
            end
        end

        v1 = v6 < (1 / 0) and math.clamp(v4 + 0.15 - v6, 0, 2) or 0
        duckMemo.need = v1
        v2 = self.duck or 0
        local v9 = if not ((self.duck or 0) < v1) then 3 else 20
        self.duck = v2 + (v1 - v2) * (1 - math.exp(-v9 * a3))

        if v6 < (1 / 0) then
            self.ceil = {y = v6, x = v7.X}
            return
        end

        if self.duck < 0.05 then
            self.ceil = nil
        end

        return
    end

    v1 = self.duck or 0
    self.duck = v1 + (0 - v1) * (1 - math.exp(-3 * a3))
    self.ceil = nil
end

function u91:cautionProbe(a2, a3, a4)
    -- Line: 1035
    -- upvalues: new (val)
    -- types: self: table, a2: userdata, a3: number, a4: boolean
    local Y, floorY, t_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19
    local cau = 0
    local beam = 0
    local edge = 0
    local cautionMemo = self.cautionMemo or {}
    self.cautionMemo = cautionMemo

    if not a4 then
        if not a4 or not self.stance.probes then
            cautionMemo.grounded = false
            v1 = self
        else
            t_2 = self.t
            cautionMemo.cf = a2
            cautionMemo.t = t_2
            cautionMemo.grounded = true
            v19 = CFrame.Angles(0, self.legYaw or 0, 0)
            floorY = self.floorY
            v3 = {L = 0, R = 0}
            v4 = 0
            v5 = self.space:raycast(a2:PointToWorldSpace((new(0, floorY + 1, 0))), a2:VectorToWorldSpace((Vector3.new(0, -1.899999976158142, 0))), self.stance.params)
            Y = v5 and v5.Normal.Y or 1
            v5 = Y >= 0.5735764363510462 and math.sqrt(1 - Y * Y) / Y or 0
            v7 = {0, -0.5}
            v8 = nil
            v9 = nil
            v1, v2, v11 = self, a2, a3

            for i, j in v7, v8, v9 do
                v10 = {0.55, 0.95}
                v12 = nil
                v13 = nil

                for k, n in v10, v12, v13 do
                    v4 = v4 + 1
                    v14 = {L = -1, R = 1}
                    v15 = nil
                    v16 = nil

                    for m, i5 in v14, v15, v16 do
                        v6 = v19 * new(i5 * n, 0, j)

                        if not v1.space:raycast(v2:PointToWorldSpace((new(v6.X, floorY + 1, v6.Z))), v2:VectorToWorldSpace((new(0, -(1.9 + n * v5), 0))), v1.stance.params) then
                            v17 = v3[m]
                            v18 = if not (n < 0.7) then 0.8 else 1.4
                            v3[m] = v17 + v18
                        end
                    end
                end
            end

            v7 = math.min(v3.L / (v4 * 1.1), 1)
            v8 = math.min(v3.R / (v4 * 1.1), 1)
            cau = math.clamp(math.max(v7, v8) * 0.75 + math.min(v7, v8) * 0.5, 0, 1)
            beam = math.min(v7, v8)
            edge = v8 - v7
            cautionMemo.cau = cau
            cautionMemo.beam = beam
            cautionMemo.edge = edge
        end
    elseif self.stance.probes then
        local t = self.t
        local cf = cautionMemo.cf
        v19 = if not cf or 0.2 <= t - cautionMemo.t then
            true
        else
            if not (0.04 < (a2.Position - cf.Position).Magnitude) then
                (a2.LookVector:Dot(cf.LookVector)) < 0.9996573249755573
            else
                true

        if v19 then
            if not a4 or not self.stance.probes then
                cautionMemo.grounded = false
                v1 = self
            else
                t_2 = self.t
                cautionMemo.cf = a2
                cautionMemo.t = t_2
                cautionMemo.grounded = true
                v19 = CFrame.Angles(0, self.legYaw or 0, 0)
                floorY = self.floorY
                v3 = {L = 0, R = 0}
                v4 = 0
                v5 = self.space:raycast(a2:PointToWorldSpace((new(0, floorY + 1, 0))), a2:VectorToWorldSpace((Vector3.new(0, -1.899999976158142, 0))), self.stance.params)
                Y = v5 and v5.Normal.Y or 1
                v5 = Y >= 0.5735764363510462 and math.sqrt(1 - Y * Y) / Y or 0
                v7 = {0, -0.5}
                v8 = nil
                v9 = nil
                v1, v2, v11 = self, a2, a3

                for i12, i13 in v7, v8, v9 do
                    v10 = {0.55, 0.95}
                    v12 = nil
                    v13 = nil

                    for i14, i15 in v10, v12, v13 do
                        v4 = v4 + 1
                        v14 = {L = -1, R = 1}
                        v15 = nil
                        v16 = nil

                        for i16, i17 in v14, v15, v16 do
                            v6 = v19 * new(i17 * i15, 0, i13)

                            if not v1.space:raycast(v2:PointToWorldSpace((new(v6.X, floorY + 1, v6.Z))), v2:VectorToWorldSpace((new(0, -(1.9 + i15 * v5), 0))), v1.stance.params) then
                                v17 = v3[i16]
                                v18 = if not (i15 < 0.7) then 0.8 else 1.4
                                v3[i16] = v17 + v18
                            end
                        end
                    end
                end

                v7 = math.min(v3.L / (v4 * 1.1), 1)
                v8 = math.min(v3.R / (v4 * 1.1), 1)
                cau = math.clamp(math.max(v7, v8) * 0.75 + math.min(v7, v8) * 0.5, 0, 1)
                beam = math.min(v7, v8)
                edge = v8 - v7
                cautionMemo.cau = cau
                cautionMemo.beam = beam
                cautionMemo.edge = edge
            end
        elseif cautionMemo.grounded then
            cau = cautionMemo.cau
            beam = cautionMemo.beam
            edge = cautionMemo.edge
            v1 = self
        elseif not a4 or not self.stance.probes then
            cautionMemo.grounded = false
            v1 = self
        else
            t_2 = self.t
            cautionMemo.cf = a2
            cautionMemo.t = t_2
            cautionMemo.grounded = true
            v19 = CFrame.Angles(0, self.legYaw or 0, 0)
            floorY = self.floorY
            v3 = {L = 0, R = 0}
            v4 = 0
            v5 = self.space:raycast(a2:PointToWorldSpace((new(0, floorY + 1, 0))), a2:VectorToWorldSpace((Vector3.new(0, -1.899999976158142, 0))), self.stance.params)
            Y = v5 and v5.Normal.Y or 1
            v5 = Y >= 0.5735764363510462 and math.sqrt(1 - Y * Y) / Y or 0
            v7 = {0, -0.5}
            v8 = nil
            v9 = nil
            v1, v2, v11 = self, a2, a3

            for i18, i19 in v7, v8, v9 do
                v10 = {0.55, 0.95}
                v12 = nil
                v13 = nil

                for i20, i21 in v10, v12, v13 do
                    v4 = v4 + 1
                    v14 = {L = -1, R = 1}
                    v15 = nil
                    v16 = nil

                    for i22, i23 in v14, v15, v16 do
                        v6 = v19 * new(i23 * i21, 0, i19)

                        if not v1.space:raycast(v2:PointToWorldSpace((new(v6.X, floorY + 1, v6.Z))), v2:VectorToWorldSpace((new(0, -(1.9 + i21 * v5), 0))), v1.stance.params) then
                            v17 = v3[i22]
                            v18 = if not (i21 < 0.7) then 0.8 else 1.4
                            v3[i22] = v17 + v18
                        end
                    end
                end
            end

            v7 = math.min(v3.L / (v4 * 1.1), 1)
            v8 = math.min(v3.R / (v4 * 1.1), 1)
            cau = math.clamp(math.max(v7, v8) * 0.75 + math.min(v7, v8) * 0.5, 0, 1)
            beam = math.min(v7, v8)
            edge = v8 - v7
            cautionMemo.cau = cau
            cautionMemo.beam = beam
            cautionMemo.edge = edge
        end
    elseif not a4 or not self.stance.probes then
        cautionMemo.grounded = false
        v1 = self
    else
        t_2 = self.t
        cautionMemo.cf = a2
        cautionMemo.t = t_2
        cautionMemo.grounded = true
        v19 = CFrame.Angles(0, self.legYaw or 0, 0)
        floorY = self.floorY
        v3 = {L = 0, R = 0}
        v4 = 0
        v5 = self.space:raycast(a2:PointToWorldSpace((new(0, floorY + 1, 0))), a2:VectorToWorldSpace((Vector3.new(0, -1.899999976158142, 0))), self.stance.params)
        Y = v5 and v5.Normal.Y or 1
        v5 = Y >= 0.5735764363510462 and math.sqrt(1 - Y * Y) / Y or 0
        v7 = {0, -0.5}
        v8 = nil
        v9 = nil
        v1, v2, v11 = self, a2, a3

        for i6, i7 in v7, v8, v9 do
            v10 = {0.55, 0.95}
            v12 = nil
            v13 = nil

            for i8, i9 in v10, v12, v13 do
                v4 = v4 + 1
                v14 = {L = -1, R = 1}
                v15 = nil
                v16 = nil

                for i10, i11 in v14, v15, v16 do
                    v6 = v19 * new(i11 * i9, 0, i7)

                    if not v1.space:raycast(v2:PointToWorldSpace((new(v6.X, floorY + 1, v6.Z))), v2:VectorToWorldSpace((new(0, -(1.9 + i9 * v5), 0))), v1.stance.params) then
                        v17 = v3[i10]
                        v18 = if not (i9 < 0.7) then 0.8 else 1.4
                        v3[i10] = v17 + v18
                    end
                end
            end
        end

        v7 = math.min(v3.L / (v4 * 1.1), 1)
        v8 = math.min(v3.R / (v4 * 1.1), 1)
        cau = math.clamp(math.max(v7, v8) * 0.75 + math.min(v7, v8) * 0.5, 0, 1)
        beam = math.min(v7, v8)
        edge = v8 - v7
        cautionMemo.cau = cau
        cautionMemo.beam = beam
        cautionMemo.edge = edge
    end

    local v20 = v1.caution or 0
    v4 = if not ((v1.caution or 0) < cau) then 2.5 else 4
    v1.caution = v20 + (cau - v20) * (1 - math.exp(-v4 * v11))
    v20 = v1.beam or 0
    v1.beam = v20 + (beam - v20) * (1 - math.exp(-4 * v11))
    v20 = v1.edgeSide or 0
    v1.edgeSide = v20 + (edge - v20) * (1 - math.exp(-3 * v11))

    if v1.isLocal then
        local v21 = math.floor(v1.caution * 20 + 0.5) / 20

        if v1.model:GetAttribute("IKCaution") ~= v21 then
            v1.model:SetAttribute("IKCaution", v21)
        end
    end
end

local u171 = {}
local v4 = {
    name = "upright",
    recline = 6,
    curl = -2,
    slide = 0,
    handY = 0.22,
    handZ = 0.38,
    handX = 0.33,
    handPole = Vector3.new(0.800000011920929, -0.6000000238418579, 0.6000000238418579),
    footX = 0.34,
    footZ = -0.12,
    footLift = 0,
    cross = 0,
    toe = 0,
}
local v5 = {
    name = "lean in",
    recline = -8,
    curl = -6,
    slide = -0.05,
    handY = 0.18,
    handZ = -0.12,
    handX = 0.07,
    handPole = Vector3.new(1, -1, 0.20000000298023224),
    footX = 0.3,
    footZ = 0.12,
    footLift = 0,
    cross = 0,
    toe = -10,
}
local v6 = {
    name = "lean back",
    recline = 15,
    curl = 1,
    slide = 0.16,
    handY = 0.14,
    handZ = 0.62,
    handX = 0.12,
    handPole = Vector3.new(0.699999988079071, -1, 0.4000000059604645),
    footX = 0.06,
    footZ = -0.6,
    footLift = 0,
    cross = 0.11,
    toe = 8,
}
u171[1] = v4
u171[2] = v5
u171[3] = v6
local u175 = {8, 16}
local u178 = {25, 50}

function u91:weldSeat() -- Line: 1111
    local root = self.root
    local Sit = self.humanoid.Sit and root.AssemblyRootPart

    if Sit and not Sit:IsDescendantOf(self.model) then
        local Part1

        if self.weldSeatOf == Sit and self.weldSeatPart and self.weldSeatPart.Parent then
            return self.weldSeatPart
        end

        local v1 = nil
        local v2 = self

        for i, j in root:GetJoints() do
            if not j:IsA("JointInstance") and not j:IsA("WeldConstraint") then
                continue
            end

            Part1 = not (j.Part0 ~= root) and j.Part1 or j.Part0

            if Part1 and Part1:IsA("BasePart") and not Part1:IsDescendantOf(v2.model) then
                v1 = Part1
                break
            end
        end

        v2.weldSeatPart = v1
        v2.weldSeatOf = Sit

        return v1
    end

    self.weldSeatPart = nil
    self.weldSeatOf = nil

    return nil
end

function u91:seatedUpdate(a2, a3, a4)
    -- Line: 1135
    -- upvalues: new (val)
    -- types: self: table, a2: number, a3: userdata, a4: userdata
    local v1, v2
    local v3 = self.sitW or 0
    self.sitW = v3 + (1 - v3) * (1 - math.exp(-6 * a2))
    local sitW = self.sitW
    local stance = self.stance

    if self.seatFiltered ~= a4 then
        local Parent = a4
        local AssemblyRootPart = a4.AssemblyRootPart

        if a4 == self.weldSeatPart and AssemblyRootPart then
            while Parent.Parent do
                if Parent.Parent == workspace or AssemblyRootPart:IsDescendantOf(Parent) then
                    break
                end

                Parent = Parent.Parent
            end
        end

        stance.params.FilterDescendantsInstances = {self.model, Parent}
        self.seatFiltered = a4
    end

    self.seated = true
    self.moving = false
    self.locoW = 0
    local space = self.space
    local v4 = space:p(a4.Size)
    local v5 = a3:PointToObjectSpace(((space:cf(a4.CFrame)):PointToWorldSpace((new(0, v4.Y / 2, 0)))))
    local v6 = a3:PointToObjectSpace((space:p(a4.Position)))
    local v7 = 0
    local v8 = 0

    for i, j in stance.legs do
        v7 = v7 + j.thigh.P.Y / 2
        v8 = v8 + j.thigh.P.Z / 2
    end

    local l1 = 1.1
    local l2 = 1.3

    for k, n in stance.legs do
        l1 = n.l1
        l2 = n.l2
    end

    local v9 = v6.Z - v4.Z / 2
    local v10 = v5.Y + 0.32
    local v11 = math.min(v6.Z + 0.25, v9 + l1 - 0.12)
    v6 = v11 - l1
    local v12 = self.space:raycast(a3:PointToWorldSpace((new(0, v5.Y, v6 - 0.2))), a3:VectorToWorldSpace((Vector3.new(0, -4, 0))), stance.params)
    local Y_2 = v12 and a3:PointToObjectSpace(v12.Position).Y or v5.Y - 1.6
    local rot = self.rot

    table.clear(rot)

    local bones = self.bones

    local function q(a1, a2, a3, a4) -- Line: 1179; upvalues: rot (val), sitW (val)
        if a1 then
            rot[a1] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(a2 * 0.017453292519943295, a3 * 0.017453292519943295, a4 * 0.017453292519943295), sitW))
        end
    end

    local Attribute = a4:GetAttribute("SeatStyle")
        or (if a4:IsA("VehicleSeat") then
            "Pilot"
        else
            if a4 ~= self.weldSeatPart then "Chair" else "Pilot")

    if Attribute == "Chair" then
        return self:chairPose(a2, a3, sitW, v10, v11, v6, Y_2, v7, v8, l2)
    end

    local v13 = math.sin(self.t * 6.283185307179586 / 3.6)
    local rootBone = self.rootBone

    if rootBone then
        rot[rootBone] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(0.12217304763960307, 0, 0), sitW))
    end

    local spine1 = bones.spine1
    local v14 = v13 * 0.5 + -3

    if spine1 then
        rot[spine1] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v14 * 0.017453292519943295, 0, 0), sitW))
    end

    local spine2 = bones.spine2
    v14 = v13 * 0.5 + -2

    if spine2 then
        rot[spine2] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v14 * 0.017453292519943295, 0, 0), sitW))
    end

    local chest = bones.chest
    v14 = -3 - v13 * 1

    if chest then
        rot[chest] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v14 * 0.017453292519943295, 0, 0), sitW))
    end

    v1, v14 = self:lookTarget(a3, a2, 0)
    local look = self.look or {y = 0, p = 0, vy = 0, vp = 0}
    self.look = look
    local v15 = 1 - math.exp(a2 * -7)
    local vy = look.vy
    look.vy = vy + ((v1 - look.y) * 7 - vy) * v15
    local vp = look.vp
    look.vp = vp + ((v14 - look.p) * 7 - vp) * v15
    look.y = look.y + look.vy * a2
    look.p = look.p + look.vp * a2
    look.p = math.max(look.p, -0.13962634015954636)
    local neck = bones.neck
    local v16 = math.deg(look.p) * 0.45 + 2.1
    local v17 = math.deg(look.y) * 0.4

    if neck then
        rot[neck] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v16 * 0.017453292519943295, v17 * 0.017453292519943295, 0), sitW))
    end

    local head = bones.head
    v16 = math.deg(look.p) * 0.45 + 2.1
    v17 = math.deg(look.y) * 0.5

    if head then
        rot[head] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v16 * 0.017453292519943295, v17 * 0.017453292519943295, 0), sitW))
    end

    v16 = nil
    v17 = nil

    for m, i5 in self.arms, v16, v17 do
        v15 = if m ~= "L" then -1 else 1

        if i5.upper then
            rot[i5.upper] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(0.5235987755982988, 0, v15 * (self.rig.ArmDown - 6) * 0.017453292519943295), sitW))
        end

        if i5.fore then
            rot[i5.fore] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(0, -v15 * 60 * 0.017453292519943295, 0), sitW))
        end
    end

    local pose = self.pose or {}
    self.pose = pose
    self.pose.rot = rot
    self.pose.moves = self:eyesUpdate(a2)
    self.pose.offset = new(0, v10 - v7, v11 - v8) * sitW
    local armsOut = self.armsOut

    table.clear(armsOut)

    armsOut.R = {
        pole = Vector3.new(0.6000000238418579, -1, 0.4000000059604645),
        weight = sitW,
        target = new(0.14, v10 + 0.48, v6 + 0.3),
    }
    armsOut.L = {
        pole = Vector3.new(-0.699999988079071, -1, 0.30000001192092896),
        weight = sitW,
        target = new(-0.6, v10 + 0.42, v11 - 0.45),
    }
    self.pose.arms = armsOut
    local out = self.out
    v16 = nil
    v17 = nil

    for i6, i7 in out, v16, v17 do
        v1 = if i6 ~= "L" then 1 else -1
        i7.air = 1
        v13 = v10 - 0.06 - l2 * 0.97
        v11 = math.max(Y_2 + self.rig.AnkleHeight, v13)
        v13 = Y_2 + self.rig.AnkleHeight + 0.05 < v11
        v2 = v1 * 0.3 * 0.75
        i7.airAnkle = new(v2, v11, v6 - (if not v13 then 0.12 else 0.05))
        i7.airPitch = if not v13 then 0 else -0.3141592653589793
        v2 = v1 * 0.3 * 0.75
        i7.pos = new(v2, 0, v6 - 0.12)
        i7.lift = 0
        i7.plant = 1
        i7.swing = nil
        i7.land = nil
        i7.pitch = 0
        i7.still = false
        v1 = self.feet[i6]
        v1.lock = nil
        v1.step = nil
        v1.cyc = nil
        v1.aimAt = nil
    end

    stance:update(a2, out, self.pose)
end

function u91:chairPose(a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 1247
    -- upvalues: u175 (val), u171 (val), u178 (val), new (val)
    -- types: self: table, a2: number, a3: userdata, a4: number, a5: number, a6: number, a7: number, a8: number
    -- types: a9: number, a10: number, a11: number
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
    local stance = self.stance
    local chair = self.chair

    if not chair then
        self.chair = {
            from = 1,
            to = 1,
            k = 1,
            t = 0,
            hold = u175[1],
        }
    end

    chair.t = chair.t + a2
    local isLocal = self.isLocal and self.model:GetAttribute("IKTestSitPose")

    if typeof(isLocal) ~= "number" or not u171[isLocal] then
        if 1 <= chair.k and chair.hold < chair.t then
            chair.from = chair.to
            v3 = math.random(1, #u171 - 1)
            chair.to = chair.from <= v3 and v3 + 1 or v3
            chair.k = 0
            chair.t = 0
            chair.hold = u175[1] + (math.random()) * (u175[2] - u175[1])
        end
    elseif isLocal ~= chair.to then
        chair.from = chair.to
        chair.to = isLocal
        chair.k = 0
        chair.t = 0
    elseif 1 <= chair.k and chair.hold < chair.t then
        chair.from = chair.to
        v3 = math.random(1, #u171 - 1)
        chair.to = chair.from <= v3 and v3 + 1 or v3
        chair.k = 0
        chair.t = 0
        chair.hold = u175[1] + (math.random()) * (u175[2] - u175[1])
    end

    chair.k = math.min(chair.k + a2 / 1.7, 1)
    local u1652 = chair.k * chair.k * chair.k
        * (chair.k * (chair.k * 6 - 15) + 10)
    local u1669 = u171[chair.from]
    local u1686 = u171[chair.to]

    local function mix(a1) -- Line: 1268; upvalues: u1669 (val), u1686 (val), u1652 (val)
        local v1 = u1669[a1]
        local v2 = u1686[a1]

        return not (typeof(v1) ~= "Vector3") and v1:Lerp(v2, u1652)
            or v1 + (v2 - v1) * u1652
    end

    local v14 = (math.sin(3.141592653589793 * u1652)) * (if not (chair.k < 1) then 0 else 0.12)
    local recline = u1669.recline
    local recline_2 = u1686.recline
    local v15 = not (typeof(recline) ~= "Vector3") and recline:Lerp(recline_2, u1652)
        or recline + (recline_2 - recline) * u1652
    local curl = u1669.curl
    local curl_2 = u1686.curl
    local v16 = not (typeof(curl) ~= "Vector3") and curl:Lerp(curl_2, u1652)
        or curl + (curl_2 - curl) * u1652
    local slide = u1669.slide
    local slide_2 = u1686.slide
    local v17 = not (typeof(slide) ~= "Vector3") and slide:Lerp(slide_2, u1652)
        or slide + (slide_2 - slide) * u1652
    local rot = self.rot
    local bones = self.bones

    local function q(a1, a2, a3, a4_2) -- Line: 1277; upvalues: rot (val), a4 (val)
        if a1 then
            rot[a1] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(a2 * 0.017453292519943295, a3 * 0.017453292519943295, a4_2 * 0.017453292519943295), a4))
        end
    end

    local v18 = math.sin(self.t * 6.283185307179586 / 3.8)
    local rootBone = self.rootBone

    if rootBone then
        rot[rootBone] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v15 * 0.017453292519943295, 0, 0), a4))
    end

    local spine1 = bones.spine1
    local v19 = v16 + v18 * 0.5

    if spine1 then
        rot[spine1] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v19 * 0.017453292519943295, 0, 0), a4))
    end

    local spine2 = bones.spine2
    v19 = v16 + v18 * 0.5

    if spine2 then
        rot[spine2] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v19 * 0.017453292519943295, 0, 0), a4))
    end

    local chest = bones.chest
    v19 = v16 - v18 * 1

    if chest then
        rot[chest] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v19 * 0.017453292519943295, 0, 0), a4))
    end

    v4, v19 = self:lookTarget(a3, a2, 0)
    local look = self.look or {y = 0, p = 0, vy = 0, vp = 0}
    self.look = look
    local v20 = 1 - math.exp(a2 * -7)
    local vy = look.vy
    look.vy = vy + ((v4 - look.y) * 7 - vy) * v20
    local vp = look.vp
    look.vp = vp + ((v19 - look.p) * 7 - vp) * v20
    look.y = look.y + look.vy * a2
    look.p = look.p + look.vp * a2
    look.p = math.max(look.p, -0.17453292519943295)
    v20 = -(v15 + 3 * v16) * 0.85
    local neck = bones.neck
    local v21 = v20 * 0.5 + math.deg(look.p) * 0.45
    local v22 = math.deg(look.y) * 0.4

    if neck then
        rot[neck] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v21 * 0.017453292519943295, v22 * 0.017453292519943295, 0), a4))
    end

    local head = bones.head
    v21 = v20 * 0.5 + math.deg(look.p) * 0.45
    v22 = math.deg(look.y) * 0.5

    if head then
        rot[head] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v21 * 0.017453292519943295, v22 * 0.017453292519943295, 0), a4))
    end

    local idle = self.idle
    v19 = nil

    if idle then
        idle.dt = a2
        idle.t = idle.t + a2
        idle.isLocal = self.isLocal
        local look_2 = idle.look
        look_2.yaw = 0
        look_2.pitch = 0
        look_2.cam = 0
        look_2.eyeYaw = 0
        look_2.eyePitch = 0
        look_2.lids = 0
        local chairSleep = self.chairSleep

        if not chairSleep then
            self.chairSleep = {
                next = self.t + u178[1] + (math.random()) * (u178[2] - u178[1]),
            }
        end

        if self.isLocal and self.model:GetAttribute("IKTestIdle") == "sleepy" then
            self.model:SetAttribute("IKTestIdle", nil)

            chairSleep.next = self.t
        end

        if not chairSleep.cur and chairSleep.next <= self.t and not idle.follow then
            chairSleep.cur = {
                name = "sleepy",
                t = 0,
                dur = 18 + math.random() * 6,
                side = if not (math.random() < 0.5) then "R" else "L",
            }
        end

        local cur = chairSleep.cur

        if cur then
            self:wakeCheck(cur)

            cur.t = cur.t + a2
            v19 = {hands = {}, feet = {}}
            local t_4 = cur.t
            local dur = cur.dur
            v19.sway = idle:sleepy(self, rot, v19, cur, t_4, dur, a4, if cur.side ~= "L" then 1 else -1).X
            chair.t = math.min(chair.t, 0)

            if cur.dur <= cur.t then
                chairSleep.cur = nil
                chairSleep.next = self.t + u178[1]
                    + (math.random()) * (u178[2] - u178[1])
            end
        end
    end

    local arms = self.arms
    v21 = nil
    v22 = nil
    local v23, v24 = a6, self

    for i, j in arms, v21, v22 do
        v20 = if i ~= "L" then -1 else 1

        if j.upper then
            rot[j.upper] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(0.3490658503988659, 0, v20 * (v24.rig.ArmDown - 4) * 0.017453292519943295), a4))
        end

        if j.fore then
            rot[j.fore] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(0, -v20 * 50 * 0.017453292519943295, 0), a4))
        end
    end

    local v25 = v23 - v17
    local pose = v24.pose or {}
    v24.pose = pose
    v24.pose.rot = rot
    v24.pose.moves = v24:eyesUpdate(v1)
    v24.pose.offset = new(0, v7 - v26, v25 - v27) * a4
    local armsOut = v24.armsOut

    table.clear(armsOut)

    local handX = u1669.handX
    local handX_2 = u1686.handX
    local v28 = not (typeof(handX) ~= "Vector3") and handX:Lerp(handX_2, u1652)
        or handX + (handX_2 - handX) * u1652
    local handY = u1669.handY
    local handY_2 = u1686.handY
    v21 = not (typeof(handY) ~= "Vector3") and handY:Lerp(handY_2, u1652)
        or handY + (handY_2 - handY) * u1652
    local handZ = u1669.handZ
    local handZ_2 = u1686.handZ
    v22 = not (typeof(handZ) ~= "Vector3") and handZ:Lerp(handZ_2, u1652)
        or handZ + (handZ_2 - handZ) * u1652
    local handPole = u1669.handPole
    local handPole_2 = u1686.handPole
    v16 = not (typeof(handPole) ~= "Vector3") and handPole:Lerp(handPole_2, u1652)
        or handPole + (handPole_2 - handPole) * u1652
    local v29 = {L = -1, R = 1}
    local v30 = nil
    local v31 = nil

    for k, n in v29, v30, v31 do
        v5 = {
            weight = a4,
            target = new(n * v28, v7 + v21, v12 - v17 + v22),
            pole = new(n * v16.X, v16.Y, v16.Z),
        }
        armsOut[k] = v5
        v15 = v19 and v19.hands[k]

        if v15 then
            v5 = armsOut[k]
            v6 = math.clamp(v15.w, 0, 1)
            v5.target = v5.target:Lerp(v15.target, v6)
            v5.pole = v5.pole:Lerp(v15.pole, v6)
        end
    end

    if v19 and v19.sway then
        local pose_3 = v24.pose
        pose_3.offset = pose_3.offset + new(v19.sway, 0, 0)
    end

    v24.pose.arms = armsOut
    local footX = u1669.footX
    local footX_2 = u1686.footX
    v29 = (not (typeof(footX) ~= "Vector3") and footX:Lerp(footX_2, u1652)
        or footX + (footX_2 - footX) * u1652)
        * v24.standIn
    local footZ = u1669.footZ
    local footZ_2 = u1686.footZ
    v30 = not (typeof(footZ) ~= "Vector3") and footZ:Lerp(footZ_2, u1652)
        or footZ + (footZ_2 - footZ) * u1652
    local cross = u1669.cross
    local cross_2 = u1686.cross
    v31 = (not (typeof(cross) ~= "Vector3") and cross:Lerp(cross_2, u1652)
        or cross + (cross_2 - cross) * u1652)
        * v24.style.CrossAnkles
    local toe = u1669.toe
    local toe_2 = u1686.toe
    local v32 = not (typeof(toe) ~= "Vector3") and toe:Lerp(toe_2, u1652)
        or toe + (toe_2 - toe) * u1652
    local out = v24.out
    v5 = nil
    v6 = nil

    for m, i5 in out, v5, v6 do
        v21 = if m ~= "L" then 1 else -1
        i5.air = 1
        v28 = v7 - 0.06 - v2 * 0.97
        v19 = math.max(v13 + v24.rig.AnkleHeight, v28)
        v28 = not (m ~= "L") and v31 or 0
        v8 = v21 * v29 - v21 * v31 * 0.4
        v10 = v19 + v28
        v11 = if not (chair.k < 0.5) then "R" else "L"
        v9 = v10 + v14 * (if m ~= v11 then 0 else 1)
        i5.airAnkle = new(v8, v9, v12 - v17 + v30)
        i5.airPitch = v32 * 0.017453292519943295
        i5.pos = new(v21 * v29, 0, v12 - v17 + v30)
        i5.lift = 0
        i5.plant = 1
        i5.swing = nil
        i5.land = nil
        i5.pitch = 0
        i5.still = false
        v21 = v24.feet[m]
        v21.lock = nil
        v21.step = nil
        v21.cyc = nil
        v21.aimAt = nil
    end

    stance:update(v1, out, v24.pose)
end

function u91:zeroGUpdate(a2, a3, a4)
    -- Line: 1395
    -- upvalues: new (val)
    -- types: self: table, a2: number, a3: userdata
    local handW_2, t_3, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
    local v14 = self.floatW or 0
    self.floatW = v14 + (1 - v14) * (1 - math.exp(-4 * a2))
    local floatW = self.floatW
    local stance = self.stance
    self.moving = false
    self.locoW = 0
    local rot = self.rot

    table.clear(rot)

    local bones = self.bones

    local function q(a1, a2, a3, a4) -- Line: 1403; upvalues: rot (val), floatW (val)
        if a1 then
            rot[a1] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(a2 * 0.017453292519943295, a3 * 0.017453292519943295, a4 * 0.017453292519943295), floatW))
        end
    end

    local v15 = math.sin(self.t * 6.283185307179586 / 4.2)
    local v16 = a3:VectorToObjectSpace((self.space:v(a4.accel or Vector3.new(0, 0, 0))))
    local floatLean = self.floatLean or {x = 0, v = 0}
    self.floatLean = floatLean
    local floatLean_2 = self.floatLean
    floatLean_2.v = floatLean_2.v
        + (39.47841760435743 * ((math.clamp(-v16.Z * 1.2, -12, 12)) - floatLean_2.x)
            - 6.283185307179586 * floatLean_2.v)
            * a2
    floatLean_2.x = floatLean_2.x + floatLean_2.v * a2
    local x = floatLean_2.x
    local rootBone = self.rootBone
    local v17 = -4 - x

    if rootBone then
        rot[rootBone] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v17 * 0.017453292519943295, 0, 0), floatW))
    end

    local spine1 = bones.spine1
    v17 = v15 * 0.6 + -5

    if spine1 then
        rot[spine1] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v17 * 0.017453292519943295, 0, 0), floatW))
    end

    local spine2 = bones.spine2
    v17 = v15 * 0.6 + -6

    if spine2 then
        rot[spine2] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v17 * 0.017453292519943295, 0, 0), floatW))
    end

    local chest = bones.chest
    v17 = -5 - v15 * 0.8

    if chest then
        rot[chest] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v17 * 0.017453292519943295, 0, 0), floatW))
    end

    v3, v17 = self:lookTarget(a3, a2, 0)
    local look = self.look or {y = 0, p = 0, vy = 0, vp = 0}
    self.look = look
    local v18 = 1 - math.exp(a2 * -7)
    local vy = look.vy
    look.vy = vy + ((v3 - look.y) * 7 - vy) * v18
    local vp = look.vp
    look.vp = vp + ((v17 - look.p) * 7 - vp) * v18
    look.y = look.y + look.vy * a2
    look.p = look.p + look.vp * a2
    local neck = bones.neck
    local v19 = math.deg(look.p) * 0.45 + 6
    local v20 = math.deg(look.y) * 0.4

    if neck then
        rot[neck] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v19 * 0.017453292519943295, v20 * 0.017453292519943295, 0), floatW))
    end

    local head = bones.head
    v19 = math.deg(look.p) * 0.45 + 4
    v20 = math.deg(look.y) * 0.5

    if head then
        rot[head] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(v19 * 0.017453292519943295, v20 * 0.017453292519943295, 0), floatW))
    end

    v19 = nil
    v20 = nil
    local v21 = self

    for i, j in self.arms, v19, v20 do
        v18 = if i ~= "L" then -1 else 1

        if j.upper then
            rot[j.upper] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ((v15 * 3 + 38) * 0.017453292519943295, 0, v18 * (v21.rig.ArmDown - 30) * 0.017453292519943295), floatW))
        end

        if j.fore then
            rot[j.fore] = (CFrame.identity:Lerp(CFrame.fromEulerAnglesYXZ(0, -v18 * 48 * 0.017453292519943295, 0), floatW))
        end
    end

    local pose = v21.pose or {}
    v21.pose = pose
    v21.pose.rot = rot
    v21.pose.moves = v21:eyesUpdate(v1)
    v21.pose.offset = Vector3.new(0, 0, 0)
    local armsOut = v21.armsOut

    table.clear(armsOut)

    local handW = v21.handW or {L = 0, R = 0}
    v21.handW = handW
    v19 = nil
    v20 = nil

    for k, n in v22.hands, v19, v20 do
        v3 = true

        if n.mode ~= "hold" then
            v3 = n.mode == "reach"
        end

        handW_2 = v21.handW
        v6 = v21.handW[k]
        v10 = (if not v3 then 0 else 1) - v6
        v12 = -(if not v3 then 5 else 14) * v1
        handW_2[k] = v6 + v10 * (1 - math.exp(v12))
        v5 = v21.handW[k]

        if v5 > 0.01 then
            v3 = if k ~= "L" then 1 else -1
            v2 = v4:PointToObjectSpace((v21.space:p(n.p)))
            v13 = v2 - new(v3 * 0.5, 1.3, 0)
            v15 = 0.2 < v13.Magnitude and v2 - v13.Unit * 0.12 or v2
            v5 = {
                onWall = true,
                weight = v21.handW[k] * floatW,
                target = v15,
                pole = new(v3 * 0.6, -0.8, 0.4),
            }
            armsOut[k] = v5
        end
    end

    v21.pose.arms = armsOut
    local legLag = v21.legLag or {x = {x = 0, v = 0}, y = {x = 0, v = 0}, z = {x = 0, v = 0}}
    v21.legLag = legLag
    local x_2 = v21.legLag.x
    x_2.v = x_2.v
        + (47.768885301272505 * ((math.clamp(-v16.X * 0.015, -0.2, 0.2)) - x_2.x)
            - 4.838052686528282 * x_2.v)
            * v1
    x_2.x = x_2.x + x_2.v * v1
    local x_3 = x_2.x
    local y_3 = v21.legLag.y
    y_3.v = y_3.v
        + (47.768885301272505 * ((math.clamp(-v16.Y * 0.015, -0.2, 0.2)) - y_3.x)
            - 4.838052686528282 * y_3.v)
            * v1
    y_3.x = y_3.x + y_3.v * v1
    local x_4 = y_3.x
    local z = v21.legLag.z
    z.v = z.v
        + (47.768885301272505 * ((math.clamp(-v16.Z * 0.015, -0.2, 0.2)) - z.x)
            - 4.838052686528282 * z.v)
            * v1
    z.x = z.x + z.v * v1
    local x_5 = z.x
    v19 = 0
    v20 = 0

    for m, i5 in stance.legs do
        v19 = v19 + i5.thigh.P.Y / 2
        v20 = v20 + i5.thigh.P.Z / 2
    end

    v16 = math.sin(v21.t * 6.283185307179586 / 13)
    local v23 = nil
    v5 = nil

    for i6, i7 in v21.out, v23, v5 do
        v7 = if i6 ~= "L" then 1 else -1
        v8 = math.clamp(0.5 + v16 * 0.5 * v7, 0, 1)
        t_3 = v21.t
        v9 = t_3 + (if i6 ~= "L" then 2.7 else 0)
        v10 = new(math.sin(v9 * 6.283185307179586 / 6.1) * 0.04, math.sin(v9 * 6.283185307179586 / 4.3) * 0.05, math.sin(v9 * 6.283185307179586 / 5.3) * 0.05)
        v11 = (new(v7 * 0.42 * 0.75, v19 - 1.95, v20 + 1.25)):Lerp(new(v7 * 0.5 * 0.75, v19 - 1.6, v20 + 1.15), v8)
            + v10
            + new(x_3, x_4, x_5)
        i7.air = floatW
        i7.airAnkle = v11
        i7.airPitch = (-38 + 10 * v8) * 0.017453292519943295 * floatW
        i7.yaw = -v7 * 10 * 0.017453292519943295
        i7.pos = new(v11.X, 0, v11.Z)
        i7.lift = 0
        i7.plant = 0
        i7.swing = nil
        i7.land = nil
        i7.pitch = 0
        i7.still = false
        v11 = v21.feet[i6]
        v11.lock = nil
        v11.step = nil
        v11.cyc = nil
        v11.aimAt = nil
    end

    stance:update(v1, v21.out, v21.pose)
end

function u91:headShake(a2, a3, a4) -- Line: 1496; types: self: table, a2: number, a3: number, a4: number
    local v1
    local shake = self.shake or {t = (1 / 0), dur = 0, next = 2, was = 0}
    self.shake = shake
    shake.t = shake.t + a2
    local v2 = math.max(a3, a4)

    if not (a4 > 0.35) then
        if v2 > 0.45 then
            shake.next = shake.next - a2

            if shake.next <= 0 then
                v1 = 0.5 + (math.random()) * 0.4
                shake.t = 0
                shake.dur = v1
                shake.next = 2.5 + math.random() * 4
            end
        end
    elseif shake.was <= 0.35 then
        v1 = 0.7 + (math.random()) * 0.3
        shake.t = 0
        shake.dur = v1
    elseif v2 > 0.45 then
        shake.next = shake.next - a2

        if shake.next <= 0 then
            v1 = 0.5 + (math.random()) * 0.4
            shake.t = 0
            shake.dur = v1
            shake.next = 2.5 + math.random() * 4
        end
    end

    shake.was = a4

    if shake.dur <= shake.t then
        return 0
    end

    v2 = shake.t / shake.dur
    local v3 = (math.sin(3.141592653589793 * v2)) * (1 - 0.5 * v2)

    return math.sin(28.274333882308138 * shake.t) * 20 * 0.017453292519943295 * v3
end

function u91:driveCarry(a2, a3, a4)
    -- Line: 1523
    -- upvalues: Net (val)
    -- types: self: table, a2: userdata, a3: number, a4: userdata
    local v1, v2, v3, v4, v5
    local carry = self.carry
    local model = self.model
    local space = self.space
    local v6 = space:p(a4.Position)
    local v7 = space:p(a4.Size)

    local function ease(a1) -- Line: 1528
        local v1 = math.clamp(a1, 0, 1)
        return v1 * v1 * v1 * (v1 * (v1 * 6 - 15) + 10)
    end

    if not carry.face then
        v1 = a4:FindFirstChild("Left")
        local Right = a4:FindFirstChild("Right")
        v2 = Vector3.new(v6.X - a2.Position.X, 0, v6.Z - a2.Position.Z)
        local Unit = 0.001 < v2.Magnitude and v2.Unit or a2.LookVector

        if v1 and Right and v1:IsA("Attachment") and Right:IsA("Attachment") then
            v3 = Right.WorldPosition - v1.WorldPosition
            v3 = Vector3.new(v3.X, 0, v3.Z)

            if 0.001 < v3.Magnitude then
                v4 = v3.Unit:Cross((Vector3.new(0, 1, 0)))
                Unit = 0 <= (v4:Dot(v2)) and v4 or -v4
            end
        end

        carry.face = Unit
        v2 = a4.CFrame:VectorToObjectSpace(Unit)
        carry.depth = (math.abs(v2.X)) * v7.X + (math.abs(v2.Y)) * v7.Y
            + (math.abs(v2.Z)) * v7.Z
    end

    v1 = 0.55 + carry.depth / 2
    v2 = CFrame.new(0, 0.45, -v1)
    local relRot = carry.relRot or CFrame.identity
    v2 = a2 * (v2 * relRot)
    carry.t = carry.t + a3
    local start = nil

    if carry.phase == "reach" and not carry.stepped then
        carry.stepped = true
        carry.stand = v6 - carry.face * (v1 - 0.1)

        if 0.45
            < Vector3.new(carry.stand.X - a2.Position.X, 0, carry.stand.Z - a2.Position.Z).Magnitude then
            carry.phase = "approach"
            carry.t = 0
        end
    end

    if carry.phase == "approach" or carry.phase == "reach" then
        model:SetAttribute("IKFace", a4.Position)
    end

    if carry.phase == "approach" then
        start = carry.start
        v3 = Vector3.new(carry.stand.X - a2.Position.X, 0, carry.stand.Z - a2.Position.Z)

        if v3.Magnitude < (carry.best or (1 / 0)) - 0.02 then
            local Magnitude = v3.Magnitude
            local t = carry.t
            carry.best = Magnitude
            carry.bestT = t
        end

        v4 = false

        if 0.2 < carry.t - (carry.bestT or 0) then
            v4 = v3.Magnitude < 1.05
        end

        if v3.Magnitude < 0.3 or v4 then
            model:SetAttribute("IKWalkTo", nil)

            carry.phase = "reach"
            carry.t = 0
        elseif not (3 < carry.t) then
            model:SetAttribute("IKWalkTo", (space:out((Vector3.new(carry.stand.X, a2.Position.Y, carry.stand.Z)))))
        else
            model:SetAttribute("IKWalkTo", nil)

            carry.phase = "reach"
            carry.t = 0
        end
    else
        local v8

        if carry.phase == "reach" then
            local grips
            start = carry.start
            v4 = 0.9659258262890683
                < ((Vector3.new(a2.LookVector.X, 0, a2.LookVector.Z)).Unit:Dot(carry.face))
            v3 = 0
            v8 = nil
            local v9 = nil

            for i, j in self.stance.arms, v8, v9 do
                grips = self.grips and self.grips[i]

                if grips then
                    v3 = math.max(v3, ((self.stance.skel:fk(j.foot)).Pc - grips).Magnitude)
                end
            end

            if v3 < (carry.offBest or (1 / 0)) - 0.01 then
                local t_2 = carry.t
                carry.offBest = v3
                carry.offT = t_2
            end

            v5 = true

            if not (v3 < 0.3) then
                v5 = false

                if 0.12 < carry.t - (carry.offT or 0) then
                    v5 = v3 < 0.9
                end
            end

            if not v4 or not v5 then
                if 1.5 <= carry.t then
                    carry.phase = "lift"
                    carry.t = 0

                    model:SetAttribute("IKFace", nil)

                    _, v9 = ((a2.Rotation:Inverse()) * carry.start.Rotation):ToEulerAnglesYXZ()
                    carry.relRot = CFrame.Angles(0, v9, 0)
                    v2 = a2 * ((CFrame.new(0, 0.45, -v1)) * carry.relRot)
                end
            elseif 0.3 <= carry.t or 1.5 <= carry.t then
                carry.phase = "lift"
                carry.t = 0

                model:SetAttribute("IKFace", nil)

                _, v9 = ((a2.Rotation:Inverse()) * carry.start.Rotation):ToEulerAnglesYXZ()
                carry.relRot = CFrame.Angles(0, v9, 0)
                v2 = a2 * ((CFrame.new(0, 0.45, -v1)) * carry.relRot)
            end
        elseif carry.phase == "lift" then
            v4 = math.clamp(carry.t / 0.65, 0, 1)
            v3 = v4 * v4 * v4 * (v4 * (v4 * 6 - 15) + 10)
            start = (CFrame.new((carry.start.Position:Lerp(v2.Position, v3)) + Vector3.new(0, math.sin(3.141592653589793 * v3) * 0.25, 0)))
                * carry.start.Rotation:Lerp(v2.Rotation, v3)

            if 0.65 <= carry.t then
                local Position_9 = start.Position
                carry.phase = "carry"
                carry.t = 0
                carry.p = Position_9
                carry.v = Vector3.new(0, 0, 0)
            end
        elseif carry.phase == "carry" or carry.phase == "settle" then
            local Position_10, UpVector, identity

            if model:GetAttribute("IKPutDown") then
                model:SetAttribute("IKPutDown", nil)

                carry.phase = "settle"
                carry.t = 0
            end

            v3 = space:v(self.root.AssemblyLinearVelocity)

            if carry.phase ~= "settle" then
                Position_10 = v2.Position
                UpVector = a2.UpVector
                v4 = Position_10
                    + UpVector * ((self.pose and self.pose.offset.Y or 0) * 0.5)
                carry.v = carry.v
                    + (142.51708755173033 * (v4 - carry.p) - 9.550441666912972 * carry.v) * a3
                carry.p = carry.p + carry.v * a3
                v5 = carry.p - v4

                if 0.35 < v5.Magnitude then
                    carry.p = v4 + v5.Unit * 0.35
                    v5 = carry.p - v4
                    carry.v = carry.v
                        - v5.Unit * math.max(carry.v:Dot(v5.Unit), 0)
                end

                v4 = Vector3.new(0, 1, 0):Cross(v5)
                identity = 0.0001 < v4.Magnitude
                    and CFrame.fromAxisAngle(v4.Unit, v5.Magnitude * 0.9)
                    or CFrame.identity
                start = CFrame.new(carry.p) * identity * v2.Rotation
                carry.swing = a2:VectorToObjectSpace(v5)
            elseif Vector3.new(v3.X, 0, v3.Z).Magnitude < 0.6 then
                v8 = space:cf(a4.CFrame)
                carry.phase = "lower"
                carry.t = 0
                carry.from = v8
            elseif not (1.2 < carry.t) then
                Position_10 = v2.Position
                UpVector = a2.UpVector
                v4 = Position_10
                    + UpVector * ((self.pose and self.pose.offset.Y or 0) * 0.5)
                carry.v = carry.v
                    + (142.51708755173033 * (v4 - carry.p) - 9.550441666912972 * carry.v) * a3
                carry.p = carry.p + carry.v * a3
                v5 = carry.p - v4

                if 0.35 < v5.Magnitude then
                    carry.p = v4 + v5.Unit * 0.35
                    v5 = carry.p - v4
                    carry.v = carry.v
                        - v5.Unit * math.max(carry.v:Dot(v5.Unit), 0)
                end

                v4 = Vector3.new(0, 1, 0):Cross(v5)
                identity = 0.0001 < v4.Magnitude
                    and CFrame.fromAxisAngle(v4.Unit, v5.Magnitude * 0.9)
                    or CFrame.identity
                start = CFrame.new(carry.p) * identity * v2.Rotation
                carry.swing = a2:VectorToObjectSpace(v5)
            else
                v8 = space:cf(a4.CFrame)
                carry.phase = "lower"
                carry.t = 0
                carry.from = v8
            end
        end
    end

    if carry.phase == "lower" then
        if not carry.sent then
            local LookVector_3 = a2.LookVector
            local v10 = a2.Position
                + (Vector3.new(LookVector_3.X, 0, LookVector_3.Z)).Unit * v1
            v5 = v10 + Vector3.new(0, 1, 0)
            local params = self.stance.params
            v3 = space:raycast(v5, Vector3.new(0, -10, 0), params)
            carry.rest = (CFrame.new(v10.X, v3 and v3.Position.Y + v7.Y / 2 + 0.02 or carry.rest and carry.rest.Position.Y or v6.Y, v10.Z))
                * v2.Rotation
        end

        v4 = math.clamp(carry.t / 1.15, 0, 1)
        v3 = v4 * v4 * v4 * (v4 * (v4 * 6 - 15) + 10)
        start = (CFrame.new((carry.from.Position:Lerp(carry.rest.Position, v3)) + Vector3.new(0, math.sin(3.141592653589793 * v3) * 0.1, 0)))
            * carry.from.Rotation:Lerp(carry.rest.Rotation, v3)

        if 1.15 <= carry.t and not carry.sent then
            carry.sent = true
            local IKGrab = Net.get("IKGrab")

            if IKGrab then
                IKGrab:FireServer("drop", (space:outCF(carry.rest)))
            end
        end

        if 2.65 < carry.t then
            carry.phase = "done"
        end
    end

    if start then
        a4.CFrame = space:outCF(start)
        a4.AssemblyLinearVelocity = self.root.AssemblyLinearVelocity
        a4.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
    end

    local v11 = true

    if carry.phase ~= "reach" then
        v11 = true

        if carry.phase ~= "lift" then
            v11 = true

            if carry.phase ~= "lower" then
                v11 = true

                if carry.phase ~= "approach" then
                    v11 = carry.phase == "settle"
                end
            end
        end
    end

    if not v11 then
        model:SetAttribute("IKFace", nil)
    end

    if (model:GetAttribute("IKBusy")) ~= (v11 or nil) then
        model:SetAttribute("IKBusy", v11 or nil)
    end
end

local UserInputService = game:GetService("UserInputService")
local u193 = {
    Enum.KeyCode.W,
    Enum.KeyCode.A,
    Enum.KeyCode.S,
    Enum.KeyCode.D,
    Enum.KeyCode.Up,
    Enum.KeyCode.Down,
    Enum.KeyCode.Left,
    Enum.KeyCode.Right,
}

function u91:wantsToMove() -- Line: 1689; upvalues: UserInputService (val), u193 (val)
    if not self.isLocal then
        return false
    end

    local Attribute = self.model:GetAttribute("IKIntent")

    if typeof(Attribute) == "Vector3" and 0.01 < Attribute.Magnitude then
        return true
    end

    if typeof((self.model:GetAttribute("IKTestWish"))) == "Vector3" then
        return true
    end

    if UserInputService:GetFocusedTextBox() then
        return false
    end

    for i, j in u193 do
        if UserInputService:IsKeyDown(j) then
            return true
        end
    end

    for k, n in UserInputService:GetGamepadState(Enum.UserInputType.Gamepad1) do
        if n.KeyCode == Enum.KeyCode.Thumbstick1 and 0.3 < n.Position.Magnitude then
            return true
        end
    end

    return false
end

function u91:wakeCheck(a2) -- Line: 1718
    if a2
        and a2.name == "sleepy"
        and a2.asleepNow
        and not a2.wake
        and self:wantsToMove() then
        a2.wake = true
        a2.dur = a2.t + 3.4

        if not self.seated then
            self.wakeHold = self.t + 0.55
            self.model:SetAttribute("IKBusy", true)
        end
    end

    if self.wakeHold and self.wakeHold <= self.t then
        self.wakeHold = nil

        if not self.holding and not self.item then
            self.model:SetAttribute("IKBusy", nil)
        end
    end
end

function u91:fretTurn(a2) -- Line: 1738; upvalues: new (val); types: self: table, a2: userdata
    local cur = self.idle.cur
    local v1 = nil

    if cur and cur.name == "fret" and self.idle.ok then
        if not cur.faceDir then
            local Unit = new(a2.LookVector.X, 0, a2.LookVector.Z).Unit
            local CurrentCamera = workspace.CurrentCamera
            local v2 = 0

            if CurrentCamera then
                local v3 = self.space:p(CurrentCamera.CFrame.Position)
                local v4 = new(v3.X - a2.Position.X, 0, v3.Z - a2.Position.Z)

                if 0.5 < v4.Magnitude then
                    local Unit_2 = v4.Unit
                    v3 = math.atan2((Unit:Cross(Unit_2)).Y, (Unit:Dot(Unit_2)))

                    if 0.2617993877991494 < (math.abs(v3)) then
                        v2 = (math.sign(v3))
                            * math.min(cur.turn or 0.5235987755982988, (math.abs(v3)))
                    end
                end
            end

            cur.turnBy = v2
            cur.homeDir = Unit
            cur.faceDir = (CFrame.Angles(0, v2, 0)):VectorToWorldSpace(Unit)
        end

        if cur.turnBy ~= 0 and 0.25 < cur.t then
            v1 = self.space:out(a2.Position + (cur.t < (cur.lookEnd or cur.dur) - 0.9 and cur.faceDir or cur.homeDir) * 20)
        end
    end

    if not v1 then
        if self.fretFacing then
            self.fretFacing = nil
            self.model:SetAttribute("IKFace", nil)
        end

        return
    end

    local v5 = self.model:GetAttribute("IKFace")

    if typeof(v5) ~= "Vector3" or 0.5 < (v5 - v1).Magnitude then
        self.model:SetAttribute("IKFace", v1)
    end

    self.fretFacing = true
end

function u91:setMode(a2, a3) -- Line: 1782; types: self: table, a2: string, a3: number
    local mode = self.mode
    self.mode = a2

    if mode and mode ~= a2 then
        if mode == "climb" or mode == "mantle" or a2 == "climb" or a2 == "mantle" then
            self.skel:crossfade(a3)
        end
    end
end

function u91:update(a2)
    -- Line: 1790
    -- upvalues: u34 (val), u57 (val), u47 (val), new (val), u91 (val), u127 (val), u124 (val), dbgPrint (val)
    -- upvalues: footPhase (val), footCycle (val), DashFrom (val), identity (val), u79 (val), u90 (val)
    -- types: self: table, a2: number
    local Attribute, Magnitude, State, Y_2, armLag, crouch_2, humanoid, humanoid_2, land, lean, out, out_2, phase,
        root, rot, space, surge, u6595, u6632, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16,
        v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38,
        v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60,
        v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82,
        v83, v84, v85, v86, v87, v88, v89
    local dispatch = 0

    while true do
        if dispatch < 676 then
            if dispatch < 146 then
                if dispatch < 71 then
                    if dispatch < 35 then
                        if dispatch < 18 then
                            if dispatch < 8 then
                                if dispatch < 4 then
                                    if dispatch < 2 then
                                        if not (dispatch < 1) then
                                            return
                                        end

                                        dispatch = if not (a2 <= 0) then 2 else 1
                                    elseif dispatch < 3 then
                                        v2 = math.min(a2, 0.06666666666666667)
                                        self.t = self.t + v2
                                        root = self.root

                                        self:matchGroup()

                                        space = self.space
                                        v35 = space:cf(root.CFrame)
                                        humanoid = self.humanoid
                                        dispatch = if not humanoid then 5 else 3
                                    else
                                        humanoid = self.humanoid.SeatPart
                                        dispatch = if humanoid then 5 else 4
                                    end
                                elseif dispatch < 6 then
                                    if dispatch < 5 then
                                        humanoid = self:weldSeat()
                                        dispatch = 5
                                    else
                                        dispatch = if not humanoid then 7 else 6
                                    end
                                elseif dispatch < 7 then
                                    return self:seatedUpdate(v2, v35, humanoid)
                                else
                                    v46 = u34
                                    dispatch = if not v46 then 10 else 8
                                end
                            elseif dispatch < 12 then
                                if not (dispatch < 10) then
                                    dispatch = if dispatch < 11 then
                                        if not v46 then 13 else 11
                                    else
                                        if not v46.on then 13 else 12
                                elseif dispatch < 9 then
                                    v46 = u34.get(self.model)
                                    dispatch = if v46 then 10 else 9
                                else
                                    v46 = u34.guess(self.model, root, v2)
                                    dispatch = 10
                                end
                            elseif dispatch < 14 then
                                if dispatch < 13 then
                                    self.zeroG = true
                                    return self:zeroGUpdate(v2, v35, v46)
                                else
                                    dispatch = if not self.zeroG then 17 else 14
                                end
                            elseif dispatch < 17 then
                                self.zeroG = false
                                self.floatW = 0
                                out = self.out
                                v68 = nil
                                v79 = nil
                                local dispatchExit = nil

                                for i14, i15 in out, v68, v79 do
                                    local dispatch2 = 15

                                    while true do
                                        i15.air = 0
                                        break
                                    end

                                    if dispatchExit then
                                        break
                                    end
                                end

                                dispatch = 17
                            else
                                dispatch = if not u57 then 27 else 18
                            end
                        elseif dispatch < 26 then
                            if dispatch < 22 then
                                if dispatch < 20 then
                                    if dispatch < 19 then
                                        v46 = u57.get(self.model)
                                        dispatch = if not v46 then 21 else 19
                                    else
                                        dispatch = if v46.own then 21 else 20
                                    end
                                elseif dispatch < 21 then
                                    v46 = u57.follow(v46, v2)
                                    dispatch = 21
                                else
                                    dispatch = if not v46 then 25 else 22
                                end
                            elseif dispatch < 24 then
                                if dispatch < 23 then
                                    dispatch = if not self.climb then 24 else 23
                                else
                                    u47.stop(self)

                                    dispatch = 24
                                end
                            elseif dispatch < 25 then
                                self:setMode("mantle", 0.22)
                                return u57.update(self, v2, v35, v46)
                            else
                                dispatch = if not self.mantle then 27 else 26
                            end
                        elseif dispatch < 30 then
                            if dispatch < 28 then
                                if dispatch < 27 then
                                    u57.stop(self)

                                    dispatch = 27
                                else
                                    dispatch = if not u47 then 45 else 28
                                end
                            elseif dispatch < 29 then
                                humanoid_2 = self.humanoid
                                dispatch = if not self.isLocal then 40 else 29
                            else
                                State = humanoid_2
                                dispatch = if not State then 31 else 30
                            end
                        elseif dispatch < 32 then
                            if dispatch < 31 then
                                State = humanoid_2:GetState()
                                dispatch = 31
                            else
                                dispatch = if State == Enum.HumanoidStateType.Climbing then 33 else 32
                            end
                        elseif dispatch < 33 then
                            v68 = false
                            dispatch = 34
                        elseif dispatch < 34 then
                            v68 = true
                            dispatch = 34
                        else
                            dispatch = if not v68 then 36 else 35
                        end
                    elseif dispatch < 54 then
                        if dispatch < 43 then
                            if dispatch < 39 then
                                if dispatch < 37 then
                                    if dispatch < 36 then
                                        self.climbAt = self.t
                                        dispatch = 41
                                    else
                                        dispatch = if not self.climb then 41 else 37
                                    end
                                else
                                    dispatch = if dispatch < 38 then
                                        if State == Enum.HumanoidStateType.Jumping then 41 else 38
                                    else
                                        if not (self.t - (self.climbAt or (-1 / 0)) < 0.2) then
                                            41
                                        else
                                            39
                                end
                            elseif not (dispatch < 41) then
                                if not (dispatch < 42) then
                                    self:setMode("climb", 0.2)
                                    return u47.update(self, v2, v35)
                                end

                                dispatch = if not v68 then 43 else 42
                            else
                                v68 = if dispatch < 40 then
                                    true
                                else
                                    u47.guess(self, self:groundCheck(v35, (space:v(root.AssemblyLinearVelocity)).Y), v2)
                                dispatch = 41
                            end
                        elseif dispatch < 49 then
                            if dispatch < 45 then
                                if dispatch < 44 then
                                    dispatch = if not self.climb then 45 else 44
                                else
                                    u47.stop(self)

                                    dispatch = 45
                                end
                            elseif dispatch < 46 then
                                self:setMode("walk", 0.25)

                                dispatch = if not self.seated then 49 else 46
                            else
                                self.seated = false
                                self.sitW = 0
                                self.stance.params.FilterDescendantsInstances = {self.model}
                                self.seatFiltered = nil
                                out_2 = self.out
                                v68 = nil
                                v79 = nil
                                local dispatchExit2 = nil

                                for i16, i17 in out_2, v68, v79 do
                                    local dispatch3 = 47

                                    while true do
                                        i17.air = 0
                                        break
                                    end

                                    if dispatchExit2 then
                                        break
                                    end
                                end

                                dispatch = 49
                            end
                        elseif dispatch < 51 then
                            if dispatch < 50 then
                                v57 = space:v(root.AssemblyLinearVelocity)
                                v24 = v35:VectorToObjectSpace(v57)
                                v13 = new(v24.X, 0, v24.Z)
                                Magnitude = v13.Magnitude
                                Y_2 = v57.Y
                                v79 = self:groundCheck(v35, Y_2)
                                v89 = v79
                                dispatch = if not v89 then 54 else 50
                            else
                                v89 = not self.grounded
                                dispatch = if not v89 then 54 else 51
                            end
                        elseif dispatch < 52 then
                            dispatch = if 0.15 < self.airTime then 53 else 52
                        else
                            v89 = not (dispatch < 53)
                            dispatch = 54
                        end
                    elseif dispatch < 62 then
                        if dispatch < 58 then
                            if dispatch < 56 then
                                dispatch = if dispatch < 55 then
                                    if v79 then 65 else 55
                                else
                                    if not self.grounded then 65 else 56
                            elseif dispatch < 57 then
                                self.jumpRun = math.clamp((self.speed - 3) / 10, 0, 1)
                                dispatch = if not (Y_2 > 4) then 58 else 57
                            else
                                v3 = 0
                                dispatch = 59
                            end
                        elseif not (dispatch < 60) then
                            dispatch = if dispatch < 61 then
                                if phase >= 0.6 then 62 else 61
                            else
                                if not (phase < 0.1) then 63 else 62
                        elseif dispatch < 59 then
                            v3 = (1 / 0)
                            dispatch = 59
                        else
                            self.sinceJump = v3
                            phase = self.phase
                            dispatch = if not self.moving then 63 else 60
                        end
                    elseif dispatch < 66 then
                        if dispatch < 64 then
                            v4 = if dispatch < 63 then "L" else "R"
                            dispatch = 64
                        elseif dispatch < 65 then
                            self.lead = v4
                            dispatch = 65
                        else
                            self.sinceJump = self.sinceJump + v2
                            self.landT = (self.landT or (1 / 0)) + v2
                            self.braceT = (self.braceT or (1 / 0)) + v2
                            Attribute = self.model:GetAttribute("IKJumpPrep")
                            dispatch = if not Attribute then 68 else 66
                        end
                    elseif dispatch < 68 then
                        if dispatch < 67 then
                            dispatch = if not v79 then 68 else 67
                        else
                            self.prepT = self.prepT + v2
                            v4 = math.max(Attribute, 0.02)
                            v9 = v4 * 0.55
                            v11 = math.clamp((self.prepT - 0) / (v9 - 0), 0, 1)
                            v6 = 0.85 * (v11 * v11 * (3 - v11 * 2))
                            v10 = v4 * 0.55
                            v12 = math.clamp((self.prepT - v10) / (v4 - v10), 0, 1)
                            self.crouch = math.max(self.crouch, v6 + 0.15 * (v12 * v12 * (3 - v12 * 2)))
                            dispatch = 69
                        end
                    elseif dispatch < 69 then
                        self.prepT = 0
                        crouch_2 = self.crouch
                        self.crouch = crouch_2 + (0 - crouch_2) * (1 - math.exp(-12 * v2))
                        dispatch = 69
                    elseif dispatch < 70 then
                        dispatch = if not v79 then 71 else 70
                    else
                        self.airTime = 0
                        dispatch = 72
                    end
                elseif dispatch < 106 then
                    if dispatch < 87 then
                        if dispatch < 79 then
                            if dispatch < 75 then
                                if dispatch < 73 then
                                    if dispatch < 72 then
                                        self.airTime = self.airTime + v2
                                        self.vy = Y_2
                                        dispatch = 72
                                    else
                                        dispatch = if not v89 then 77 else 73
                                    end
                                elseif dispatch < 74 then
                                    v3 = math.clamp((-self.vy - 10) / 60, 0.15, 1)
                                    v6 = math.clamp((self.speed - 4) / 8, 0, 1)
                                    v4 = v6 * v6 * (3 - v6 * 2)
                                    land = self.land
                                    land.v = land.v - v3 * 20 * (1 - 0.3 * v4)
                                    self.landT = 0
                                    self.landK = math.clamp(v3 + Magnitude / 30, 0.2, 1.2)
                                    dispatch = if not (math.random() < 0.5) then 75 else 74
                                else
                                    v5 = -1
                                    dispatch = 76
                                end
                            elseif dispatch < 77 then
                                if dispatch < 76 then
                                    v5 = 1
                                    dispatch = 76
                                else
                                    self.landSide = v5
                                    lean = self.lean
                                    lean.v = lean.v - (v3 * 55 + 2.2 * Magnitude)
                                    surge = self.surge
                                    surge.v = surge.v - 0.04 * Magnitude
                                    armLag = self.armLag
                                    armLag.v = armLag.v + (v3 * 70 + 1.5 * Magnitude)
                                    dispatch = 77
                                end
                            elseif dispatch < 78 then
                                self.grounded = v79
                                v5 = self.airW
                                dispatch = if v79 then 80 else 78
                            else
                                dispatch = if not (0.06 < self.airTime) then 80 else 79
                            end
                        elseif dispatch < 83 then
                            if dispatch < 81 then
                                v6 = if dispatch < 80 then 1 else 0
                                dispatch = 81
                            elseif dispatch < 82 then
                                dispatch = if not v79 then 83 else 82
                            else
                                v7 = 10
                                dispatch = 84
                            end
                        elseif dispatch < 85 then
                            if dispatch < 84 then
                                v7 = 7
                                dispatch = 84
                            else
                                self.airW = v5 + (v6 - v5) * (1 - math.exp(-v7 * v2))
                                v5 = self.speed
                                self.speed = v5 + (Magnitude - v5) * (1 - math.exp(-12 * v2))
                                dispatch = if not (Magnitude > 0.3) then 87 else 85
                            end
                        elseif dispatch < 86 then
                            v89 = self.dir:Lerp(v13.Unit, 1 - (math.exp(v2 * -14)))
                            dispatch = if not (0.001 < v89.Magnitude) then 87 else 86
                        else
                            self.dir = v89.Unit
                            dispatch = 87
                        end
                    elseif dispatch < 95 then
                        if dispatch < 91 then
                            if dispatch < 89 then
                                if dispatch < 88 then
                                    v4 = v13 - self.lastVel
                                    self.lastVel = v13
                                    dispatch = if not (30 < v4.Magnitude) then 89 else 88
                                else
                                    v4 = Vector3.new(0, 0, 0)
                                    dispatch = 89
                                end
                            elseif dispatch < 90 then
                                v5 = v35.LookVector
                                v6 = math.atan2(-v5.X, -v5.Z)
                                dispatch = if not self.lastYaw then 91 else 90
                            else
                                v5 = (v6 - self.lastYaw + 3.141592653589793) % 6.283185307179586
                                    - 3.141592653589793
                                dispatch = if v5 then 92 else 91
                            end
                        elseif dispatch < 93 then
                            if dispatch < 92 then
                                v5 = 0
                                dispatch = 92
                            else
                                self.lastYaw = v6
                                self.yawU = (self.yawU or v6) + v5
                                v6 = v5 / v2
                                dispatch = if self.yawSpring then 94 else 93
                            end
                        elseif dispatch < 94 then
                            self.yawSpring = {v = 0, x = self.yawU}
                            dispatch = 94
                        else
                            v7 = self.yawSpring
                            v8 = self.yawU
                            v10 = 1.5
                            v12 = 3
                            dispatch = if not self.item then 96 else 95
                        end
                    elseif dispatch < 99 then
                        if dispatch < 97 then
                            if dispatch < 96 then
                                v14 = self.item.aimW
                                dispatch = if v14 then 97 else 96
                            else
                                v14 = 0
                                dispatch = 97
                            end
                        elseif dispatch < 98 then
                            v11 = 6.283185307179586 * (v10 + v12 * v14)
                            v7.v = v7.v
                                + (v11 * v11 * (v8 - v7.x) - 1.4 * v11 * v7.v) * v2
                            v7.x = v7.x + v7.v * v2
                            v5 = v7.x
                            v7 = math.clamp(v5 - self.yawU, -0.8, 0.8)
                            dispatch = if not (0.8 < (math.abs(v5 - self.yawU))) then 99 else 98
                        else
                            self.yawSpring.x = self.yawU + v7
                            dispatch = 99
                        end
                    elseif dispatch < 101 then
                        if dispatch < 100 then
                            v8 = u91.WalkSpeed + 1.5
                            v9 = math.min(u91.RunLookBy, u91.RunSpeed - 2.5)
                            v10 = math.clamp((Magnitude - v8) / (v9 - v8), 0, 1)
                            v5 = v10 * v10 * (3 - v10 * 2)
                            v9 = self.runW
                            dispatch = if not (self.runW < v5) then 101 else 100
                        else
                            v10 = 14
                            dispatch = 102
                        end
                    elseif dispatch < 102 then
                        v10 = 8
                        dispatch = 102
                    elseif dispatch < 105 then
                        self.runW = v9 + (v5 - v9) * (1 - math.exp(-v10 * v2))
                        v5 = self.gait
                        v8 = u127
                        v9 = nil
                        v10 = nil
                        local dispatchExit3 = nil

                        for i18, i19 in v8, v9, v10 do
                            local dispatch4 = 103

                            while true do
                                v15 = u124.walk[i19]
                                v16 = u124.run[i19]
                                v5[i19] = v15 + (v16 - v15) * self.runW
                                break
                            end

                            if dispatchExit3 then
                                break
                            end
                        end

                        dispatch = 105
                    else
                        v8 = self.style
                        v9 = v5.S
                        v12 = v8.Cadence
                        v5.S = v9
                            / math.max(v12 + (v8.RunCadence - v12) * self.runW, 0.2)
                        v5.width = v5.width * v8.Width
                        v5.lift = v5.lift * v8.StepHeight
                        v5.toeOut = v5.toeOut * v8.ToeOut
                        v5.heel = v5.heel * v8.HeelStrike
                        v5.toe = v5.toe * v8.HeelStrike
                        v9 = math.max(math.clamp(self.speed / u91.WalkSpeed, 0, 1), self.driveW or 0)
                        v5.S = v5.S * (v9 * 0.45 + 0.55)
                        v5.lift = v5.lift * (v9 * 0.5 + 0.5)
                        v11 = self.prevSpeed
                        dispatch = if v11 then 107 else 106
                    end
                elseif dispatch < 129 then
                    if dispatch < 120 then
                        if dispatch < 110 then
                            if dispatch < 108 then
                                if dispatch < 107 then
                                    v11 = self.speed
                                    dispatch = 107
                                else
                                    v9 = (v11 - self.speed) / v2
                                    self.prevSpeed = self.speed
                                    v11 = math.clamp((v9 - 4) / 16, 0, 1)
                                    v10 = v11 * v11 * (3 - v11 * 2)
                                    v12 = self.brakeW or 0
                                    dispatch = if not ((self.brakeW or 0) < v10) then 109 else 108
                                end
                            else
                                v14 = if dispatch < 109 then 10 else 4
                                dispatch = 110
                            end
                        elseif dispatch < 112 then
                            if dispatch < 111 then
                                self.brakeW = v12 + (v10 - v12) * (1 - math.exp(-v14 * v2))
                                v5.S = v5.S * (1 - 0.42 * self.brakeW)
                                v12 = self.driveW or 0
                                v10 = math.clamp((-v9 - 18) / 22, 0, 1)
                                v15 = v10 * v10 * (3 - v10 * 2)
                                v19 = math.clamp((self.speed - 14) / 6, 0, 1)
                                v14 = v15 * (1 - v19 * v19 * (3 - v19 * 2))
                                dispatch = if not (18 < -v9) then 112 else 111
                            else
                                v15 = 20
                                dispatch = 113
                            end
                        elseif dispatch < 113 then
                            v15 = 5
                            dispatch = 113
                        else
                            self.driveW = v12 + (v14 - v12) * (1 - math.exp(-v15 * v2))
                            v5.lift = v5.lift * (1 + 0.3 * self.driveW)
                            v12 = self.squat or 0
                            v17 = self.reachSquat
                            v17 = (math.max(self.model:GetAttribute("IKCrouch") or 0, v17 or 0))
                                - v12
                            self.squat = v12 + v17 * (1 - math.exp(-9 * v2))

                            self:duckProbe(v35, v2)

                            v9 = math.max(self.squat, (self.duck or 0) * 0.75 / 1.25)
                            v5.S = v5.S * (1 - v9 * 0.15)
                            v5.lift = v5.lift * (1 - v9 * 0.2)
                            v5.width = v5.width + v9 * 0.06

                            self:cautionProbe(v35, v2, v79)

                            v12 = v5.width
                            v5.width = v12 + (0.1 - v12) * self.beam
                            v5.S = v5.S * (1 - 0.35 * self.caution)
                            v5.lift = v5.lift * (1 - 0.3 * self.caution)
                            v9 = false
                            v11 = self.feet
                            v12 = nil
                            v14 = nil
                            local dispatchExit4 = nil
                            v1 = self

                            for i20, i21 in v11, v12, v14 do
                                local dispatch5 = 114

                                while true do
                                    if dispatch5 < 116 then
                                        if dispatch5 < 115 then
                                            dispatch5 = if i21.rear then 116 else 115
                                        elseif not i21.closing then
                                            break
                                        else
                                            dispatch5 = 116
                                        end
                                    elseif not (dispatch5 < 117) then
                                        if not (dispatch5 < 118) then
                                            v9 = true
                                            break
                                        end

                                        if i21.aimLanded then
                                            break
                                        else
                                            dispatch5 = 118
                                        end
                                    elseif not i21.aimAt then
                                        break
                                    else
                                        dispatch5 = 117
                                    end
                                end

                                if dispatchExit4 then
                                    break
                                end
                            end

                            dispatch = 120
                        end
                    elseif dispatch < 124 then
                        if dispatch < 122 then
                            if dispatch < 121 then
                                dispatch = if not (0.6 < v1.speed) then 122 else 121
                            else
                                v1.moveT = (v1.moveT or 0) + v2
                                dispatch = 123
                            end
                        elseif dispatch < 123 then
                            v1.moveT = 0
                            dispatch = 123
                        else
                            dispatch = if v1.moving then 152 else 124
                        end
                    elseif dispatch < 126 then
                        dispatch = if dispatch < 125 then
                            if not v79 then 178 else 125
                        else
                            if not (0.6 < v1.speed) then 178 else 126
                    elseif dispatch < 127 then
                        dispatch = if 0.06 < v1.moveT then 128 else 127
                    elseif dispatch < 128 then
                        dispatch = if not (1.5 < v1.speed) then 178 else 128
                    else
                        v1.moving = true
                        v11 = v1.out.L.pos
                        v12 = v1.out.R.pos
                        dispatch = if not (0.001 < v13.Magnitude) then 130 else 129
                    end
                elseif dispatch < 137 then
                    if dispatch < 133 then
                        if dispatch < 131 then
                            if dispatch < 130 then
                                v14 = v13.Unit
                                dispatch = if v14 then 131 else 130
                            else
                                v14 = v1.dir
                                dispatch = 131
                            end
                        elseif dispatch < 132 then
                            v15 = v11
                            dispatch = if not v15 then 136 else 132
                        else
                            v15 = v12
                            dispatch = if not v15 then 136 else 133
                        end
                    elseif dispatch < 135 then
                        if dispatch < 134 then
                            dispatch = if (v11:Dot(v14)) < v12:Dot(v14) then 135 else 134
                        else
                            v15 = false
                            dispatch = 136
                        end
                    elseif dispatch < 136 then
                        v15 = true
                        dispatch = 136
                    else
                        v14 = v5.beta + 0.25 * (1 - v5.beta)
                        dispatch = if not v15 then 138 else 137
                    end
                elseif dispatch < 141 then
                    if dispatch < 139 then
                        if dispatch < 138 then
                            v16 = v14
                            dispatch = if v16 then 139 else 138
                        else
                            v16 = (v14 - 0.5) % 1
                            dispatch = 139
                        end
                    elseif dispatch < 140 then
                        v1.phase = v16
                        v1.strideT = 0
                        dispatch = if not v1.isLocal then 148 else 140
                    else
                        dispatch = if workspace:GetAttribute("IKDebug") == true then 142 else 141
                    end
                elseif dispatch < 143 then
                    v16 = not (dispatch < 142)
                    dispatch = 143
                elseif dispatch < 144 then
                    dispatch = if not v16 then 148 else 144
                elseif dispatch < 145 then
                    v16 = dbgPrint
                    v18 = v1.speed
                    dispatch = if not v15 then 146 else 145
                else
                    v19 = "L"
                    dispatch = 147
                end
            elseif dispatch < 567 then
                if dispatch < 197 then
                    if dispatch < 180 then
                        if dispatch < 172 then
                            if dispatch < 152 then
                                if dispatch < 148 then
                                    if dispatch < 147 then
                                        v19 = "R"
                                        dispatch = 147
                                    else
                                        v16("stride starts (speed %.2f), %s foot swings first", v18, v19)

                                        dispatch = 148
                                    end
                                elseif dispatch < 151 then
                                    v16 = v1.feet
                                    v17 = nil
                                    v18 = nil
                                    local dispatchExit5 = nil

                                    for i22, i23 in v16, v17, v18 do
                                        local dispatch6 = 149

                                        while true do
                                            i23.step = nil
                                            i23.cyc = nil
                                            i23.aimAt = nil
                                            i23.aimLanded = nil
                                            i23.brake = nil
                                            i23.rear = nil
                                            i23.landed = nil
                                            i23.landPitch = nil
                                            i23.kickH = nil
                                            i23.closing = nil
                                            i23.rearT = nil
                                            break
                                        end

                                        if dispatchExit5 then
                                            break
                                        end
                                    end

                                    dispatch = 151
                                else
                                    dispatch = 178
                                end
                            elseif dispatch < 154 then
                                dispatch = if dispatch < 153 then
                                    if not (v1.speed < 0.35) then 154 else 153
                                else
                                    if not v9 then 155 else 154
                            elseif dispatch < 155 then
                                dispatch = if v79 then 178 else 155
                            else
                                v1.moving = false
                                v11 = v1.feet
                                v12 = nil
                                v14 = nil
                                local dispatchExit6 = nil

                                for i24, i25 in v11, v12, v14 do
                                    local dispatch7 = 156

                                    while true do
                                        if dispatch7 < 163 then
                                            if dispatch7 < 159 then
                                                if dispatch7 < 157 then
                                                    v17 = v1.out[i24]

                                                    if not v79 then
                                                        break
                                                    else
                                                        dispatch7 = 157
                                                    end
                                                elseif dispatch7 < 158 then
                                                    if not v17.pos then
                                                        break
                                                    else
                                                        dispatch7 = 158
                                                    end
                                                elseif not ((v17.plant or 1) < 0.95) then
                                                    break
                                                else
                                                    dispatch7 = 159
                                                end
                                            elseif dispatch7 < 161 then
                                                if dispatch7 < 160 then
                                                    v18 = new(v17.pos.X, 0, v17.pos.Z)
                                                    v19 = v1:idleSpot(i24)
                                                    v21 = v1.feet
                                                    dispatch7 = if i24 ~= "L" then 161 else 160
                                                else
                                                    v22 = "R"
                                                    dispatch7 = 162
                                                end
                                            elseif dispatch7 < 162 then
                                                v22 = "L"
                                                dispatch7 = 162
                                            else
                                                v20 = v21[v22]
                                                dispatch7 = if not i25.aimAt then 165 else 163
                                            end
                                        elseif dispatch7 < 167 then
                                            if dispatch7 < 165 then
                                                if dispatch7 < 164 then
                                                    dispatch7 = if i25.aimLanded then 165 else 164
                                                else
                                                    v21 = v35:PointToObjectSpace(i25.aimAt)
                                                    v19 = new(v21.X, 0, v21.Z)
                                                    dispatch7 = 167
                                                end
                                            elseif dispatch7 < 166 then
                                                dispatch7 = if not v20.lock then 167 else 166
                                            else
                                                v19 = new(v19.X, 0, v35:PointToObjectSpace(v20.lock).Z)
                                                dispatch7 = 167
                                            end
                                        elseif not (dispatch7 < 169) then
                                            if not (dispatch7 < 170) then
                                                v21.arc = v22
                                                v21.dur = math.clamp(0.45 * (0.4 + v20), 0.15, 0.45)
                                                i25.step = v21
                                                i25.lock = nil
                                                break
                                            end

                                            v22 = 0
                                            dispatch7 = 170
                                        elseif dispatch7 < 168 then
                                            v20 = (v19 - v18).Magnitude
                                            v21 = {
                                                t = 0,
                                                from = v18,
                                                to = v19,
                                                lift0 = v17.lift or 0,
                                            }
                                            dispatch7 = if not (v20 > 0.15) then 169 else 168
                                        else
                                            v22 = 0.12
                                            dispatch7 = 170
                                        end
                                    end

                                    if dispatchExit6 then
                                        break
                                    end
                                end

                                dispatch = 172
                            end
                        elseif dispatch < 176 then
                            if dispatch < 174 then
                                dispatch = if dispatch < 173 then
                                    if not v1.isLocal then 178 else 173
                                else
                                    if workspace:GetAttribute("IKDebug") == true then 175 else 174
                            else
                                v11 = not (dispatch < 175)
                                dispatch = 176
                            end
                        elseif not (dispatch < 178) then
                            dispatch = if dispatch < 179 then
                                if not v1.moving then 181 else 179
                            else
                                if not v79 then 181 else 180
                        elseif dispatch < 177 then
                            dispatch = if not v11 then 178 else 177
                        else
                            dbgPrint("stride ends -> standing (speed %.2f, grounded %s)", v1.speed, (tostring(v79)))

                            dispatch = 178
                        end
                    elseif dispatch < 188 then
                        if dispatch < 184 then
                            if dispatch < 182 then
                                if dispatch < 181 then
                                    v1.phase = (v1.phase + v2 * Magnitude / v5.S) % 1
                                    v1.strideT = (v1.strideT or 0) + v2
                                    dispatch = 181
                                else
                                    v12 = v1.locoW
                                    dispatch = if not v1.moving then 183 else 182
                                end
                            else
                                v14 = if dispatch < 183 then 1 else 0
                                dispatch = 184
                            end
                        elseif dispatch < 186 then
                            if dispatch < 185 then
                                v1.locoW = v12 + (v14 - v12) * (1 - math.exp(-10 * v2))
                                dispatch = if not v1.isLocal then 186 else 185
                            else
                                v9 = v1.model:GetAttribute("IKIntent")
                                dispatch = if v9 then 187 else 186
                            end
                        elseif dispatch < 187 then
                            v9 = nil
                            dispatch = 187
                        else
                            dispatch = if not v1.stopClock then 189 else 188
                        end
                    elseif dispatch < 192 then
                        if not (dispatch < 190) then
                            dispatch = if dispatch < 191 then
                                if not v79 then 201 else 191
                            else
                                if typeof(v9) ~= "Vector3" then 201 else 192
                        elseif dispatch < 189 then
                            v1.stopClock = v1.stopClock + v2
                            dispatch = 189
                        else
                            dispatch = if not v1.moving then 201 else 190
                        end
                    elseif dispatch < 194 then
                        dispatch = if dispatch < 193 then
                            if not (v9.Magnitude < 0.05) then 201 else 193
                        else
                            if Magnitude > 0.35 then 195 else 194
                    elseif dispatch < 195 then
                        dispatch = if not v1.stopAt then 201 else 195
                    elseif dispatch < 196 then
                        dispatch = if v1.stopAt then 202 else 196
                    else
                        v13 = new(v57.X, 0, v57.Z)
                        v1.stopFrom = v13.Magnitude
                        v1.stopClock = 0
                        v1.stopAt = v35.Position
                            + v13.Unit
                                * u91.stopDistance(v13.Magnitude, v13.Magnitude, 0)
                        v1.brakeFrom = nil
                        dispatch = if workspace:GetAttribute("IKDebug") == true then 198 else 197
                    end
                elseif dispatch < 224 then
                    if dispatch < 205 then
                        if dispatch < 201 then
                            if dispatch < 199 then
                                v11 = not (dispatch < 198)
                                dispatch = 199
                            elseif dispatch < 200 then
                                dispatch = if not v11 then 202 else 200
                            else
                                dbgPrint("stopping from %.2f studs/s: will rest %.2f studs ahead", v13.Magnitude, u91.stopDistance(v13.Magnitude, v13.Magnitude))

                                dispatch = 202
                            end
                        elseif dispatch < 203 then
                            if dispatch < 202 then
                                v1.stopAt = nil
                                v1.brakeFrom = nil
                                v1.stopFrom = nil
                                v1.stopClock = nil
                                dispatch = 202
                            else
                                v9 = math.atan2(-v1.dir.X, -v1.dir.Z)
                                dispatch = if not ((math.abs(v9)) <= 1.7453292519943295) then 204 else 203
                            end
                        elseif dispatch < 204 then
                            v11 = math.clamp(v9, -1.1344640137963142, 1.1344640137963142)
                            dispatch = 208
                        else
                            dispatch = if not (v9 > 0) then 206 else 205
                        end
                    elseif dispatch < 209 then
                        if dispatch < 207 then
                            v15 = if dispatch < 206 then 3.141592653589793 else -3.141592653589793
                            dispatch = 207
                        elseif dispatch < 208 then
                            v11 = math.clamp(v9 - v15, -0.6981317007977318, 0.6981317007977318)
                            dispatch = 208
                        else
                            dispatch = if not (0.5 < v1.airW) then 210 else 209
                        end
                    elseif dispatch < 211 then
                        if dispatch < 210 then
                            v14 = v1.legYaw
                            v1.legYaw = v14 + (0 - v14) * (1 - math.exp(-7 * v2))
                            dispatch = 212
                        else
                            dispatch = if not v1.moving then 212 else 211
                        end
                    elseif dispatch < 212 then
                        v1.legYaw = v1.legYaw
                            + (v11 - v1.legYaw) * (1 - math.exp(-0.9 * v1.speed * v2))
                        dispatch = 212
                    elseif dispatch < 223 then
                        v11 = CFrame.Angles(0, v1.legYaw, 0)
                        v9 = v11.LookVector
                        v57 = v1.stance.feet
                        v12 = v1.bal
                        v14 = nil
                        v15 = nil
                        local dispatchExit7 = nil

                        for i26 in v12, v14, v15 do
                            local dispatch8 = 213

                            while true do
                                if dispatch8 < 217 then
                                    if dispatch8 < 215 then
                                        if dispatch8 < 214 then
                                            v18 = v57[i26]
                                            dispatch8 = if not v79 then 220 else 214
                                        else
                                            dispatch8 = if not v18 then 220 else 215
                                        end
                                    elseif dispatch8 < 216 then
                                        dispatch8 = if not v18.unsupported then 217 else 216
                                    else
                                        v19 = 1
                                        dispatch8 = 221
                                    end
                                elseif dispatch8 < 219 then
                                    if dispatch8 < 218 then
                                        dispatch8 = if not v18.over then 219 else 218
                                    else
                                        v19 = 0.3
                                        dispatch8 = 221
                                    end
                                else
                                    if not (dispatch8 < 220) then
                                        if not (dispatch8 < 221) then
                                            v20 = v1.bal
                                            v22 = v1.bal[i26]
                                            v27 = v19 * (0.35 + 0.65 * (1 - v1.locoW)) - v22
                                            v30 = -6 * v2
                                            v20[i26] = v22 + v27 * (1 - math.exp(v30))
                                            break
                                        end
                                    end

                                    v19 = 0
                                    dispatch8 = 221
                                end
                            end

                            if dispatchExit7 then
                                break
                            end
                        end

                        dispatch = 223
                    else
                        v12 = 0
                        dispatch = if v79 then 227 else 224
                    end
                elseif dispatch < 558 then
                    if dispatch < 554 then
                        if dispatch < 226 then
                            if dispatch < 225 then
                                dispatch = if not (Y_2 < -1) then 227 else 225
                            else
                                v14 = v1.space
                                v16 = v35.Position
                                v18 = v1.rayParams
                                v14 = v14:raycast(v16, Vector3.new(0, -40, 0), v18)
                                dispatch = if not v14 then 227 else 226
                            end
                        elseif dispatch < 227 then
                            v18 = math.clamp(((math.max(v35.Position.Y + v1.floorY - v14.Position.Y, 0)) / -Y_2 - 0.06) / 0.18, 0, 1)
                            v12 = 1 - v18 * v18 * (3 - v18 * 2)
                            dispatch = 227
                        else
                            v68 = v1.floorY
                            v14 = v1.out
                            v15 = v1.dir
                            v16 = v5.beta * v5.S * 0.5
                            v19 = math.clamp((v1.vy - -1) / 9, 0, 1)
                            v17 = v19 * v19 * (3 - v19 * 2)
                            v21 = math.clamp((v1.sinceJump - 0.06) / 0.2, 0, 1)
                            v18 = 1 - v21 * v21 * (3 - v21 * 2)
                            v19 = v1.jumpRun
                            v20 = v1.feet
                            v21 = nil
                            v22 = nil
                            local dispatchExit8 = nil

                            for i27, i28 in v20, v21, v22 do
                                local dispatch9 = 228

                                while true do
                                    if dispatch9 < 388 then
                                        if dispatch9 < 308 then
                                            if dispatch9 < 268 then
                                                if dispatch9 < 248 then
                                                    if dispatch9 < 238 then
                                                        if dispatch9 < 233 then
                                                            if dispatch9 < 230 then
                                                                if dispatch9 < 229 then
                                                                    v26 = v14[i27]
                                                                    dispatch9 = if i27 ~= "L" then 230 else 229
                                                                else
                                                                    v27 = -1
                                                                    dispatch9 = 231
                                                                end
                                                            elseif dispatch9 < 231 then
                                                                v27 = 1
                                                                dispatch9 = 231
                                                            elseif dispatch9 < 232 then
                                                                v28 = v11
                                                                    * new(v27 * v5.width, 0, v1.restZ[i27])
                                                                v29 = v1.legYaw
                                                                    - v27 * v5.toeOut
                                                                        * 0.017453292519943295
                                                                v26.yaw = v29
                                                                v26.land = nil
                                                                v26.swing = nil
                                                                v32 = (i28.cool or 0) - v2
                                                                i28.cool = math.max(0, v32)
                                                                dispatch9 = if not v1.moving then 452 else 232
                                                            else
                                                                dispatch9 = if not v79 then 452 else 233
                                                            end
                                                        elseif dispatch9 < 235 then
                                                            if dispatch9 < 234 then
                                                                v30 = footPhase
                                                                v34 = v1.phase
                                                                dispatch9 = if i27 ~= "L" then 235 else 234
                                                            else
                                                                v36 = 0
                                                                dispatch9 = 236
                                                            end
                                                        elseif dispatch9 < 236 then
                                                            v36 = 0.5
                                                            dispatch9 = 236
                                                        elseif dispatch9 < 237 then
                                                            v32 = (v34 + v36) % 1
                                                            v34 = Magnitude / v5.S
                                                            v30 = v30(i28, v32, v5, v34, v2)
                                                            i28.q = v30
                                                            v31, v32, v33, v34, v36 = footCycle(v5, v30)
                                                            dispatch9 = if v36 ~= nil then 239 else 237
                                                        else
                                                            dispatch9 = if v1.stopAt then 239 else 238
                                                        end
                                                    elseif dispatch9 < 243 then
                                                        if dispatch9 < 240 then
                                                            if dispatch9 < 239 then
                                                                i28.aimAt = nil
                                                                i28.aimP = nil
                                                                i28.aimLanded = nil
                                                                i28.aimS0 = nil
                                                                i28.brake = nil
                                                                i28.rear = nil
                                                                i28.closing = nil
                                                                i28.landed = nil
                                                                i28.landPitch = nil
                                                                i28.skidV = nil
                                                                dispatch9 = 239
                                                            else
                                                                dispatch9 = if v36 ~= nil then 242 else 240
                                                            end
                                                        elseif dispatch9 < 241 then
                                                            dispatch9 = if i28.aimAt ~= false then
                                                                242
                                                            else
                                                                241
                                                        elseif dispatch9 < 242 then
                                                            i28.aimAt = nil
                                                            dispatch9 = 242
                                                        else
                                                            v37 = v1.feet
                                                            dispatch9 = if i27 ~= "L" then 244 else 243
                                                        end
                                                    elseif dispatch9 < 245 then
                                                        v38 = if dispatch9 < 244 then "R" else "L"
                                                        dispatch9 = 245
                                                    elseif dispatch9 < 246 then
                                                        v30 = v37[v38]
                                                        dispatch9 = if not v1.stopAt then 260 else 246
                                                    else
                                                        dispatch9 = if dispatch9 < 247 then
                                                            if v36 ~= nil then 260 else 247
                                                        else
                                                            if i28.aimAt then 260 else 248
                                                    end
                                                elseif dispatch9 < 258 then
                                                    if dispatch9 < 253 then
                                                        if dispatch9 < 250 then
                                                            dispatch9 = if dispatch9 < 249 then
                                                                if not v30.aimLanded then 260 else 249
                                                            else
                                                                if v30.brake then 260 else 250
                                                        elseif dispatch9 < 251 then
                                                            dispatch9 = if not v30.lock then 260 else 251
                                                        elseif dispatch9 < 252 then
                                                            v37 = v35:PointToObjectSpace(v30.lock)
                                                            v42 = (v11 * new(v27 * 0.3 * v1.standIn, 0, 0)).X
                                                            v47 = v37.Z
                                                            v49 = v1.restZ
                                                            dispatch9 = if i27 ~= "L" then 253 else 252
                                                        else
                                                            v50 = "R"
                                                            dispatch9 = 254
                                                        end
                                                    elseif dispatch9 < 255 then
                                                        if dispatch9 < 254 then
                                                            v50 = "L"
                                                            dispatch9 = 254
                                                        else
                                                            v41 = new(v42, 0, v47 - v49[v50] + v1.restZ[i27])
                                                            i28.aimAt = v35:PointToWorldSpace(v41)
                                                            i28.aimP = 0
                                                            i28.aimS0 = 0
                                                            i28.closing = true
                                                            i28.aimDur = 0.3825
                                                            i28.aimFrom = i28.prevW
                                                            i28.aimV0 = Vector3.new(0, 0, 0)
                                                            i28.aimClock = 0
                                                            i28.landed = nil
                                                            i28.landPitch = nil
                                                            i28.kickH = nil
                                                            i28.rearT = nil
                                                            dispatch9 = if not v1.isLocal then 260 else 255
                                                        end
                                                    elseif dispatch9 < 256 then
                                                        dispatch9 = if workspace:GetAttribute("IKTrace")
                                                            == true then
                                                            257
                                                        else
                                                            256
                                                    else
                                                        v39 = not (dispatch9 < 257)
                                                        dispatch9 = 258
                                                    end
                                                elseif dispatch9 < 263 then
                                                    if not (dispatch9 < 260) then
                                                        dispatch9 = if dispatch9 < 261 then
                                                            if not v36 then 308 else 261
                                                        else
                                                            if dispatch9 < 262 then
                                                                if not (v34 <= 0.5) then 308 else 262
                                                            else
                                                                if i28.aimAt ~= nil then 308 else 263
                                                    elseif dispatch9 < 259 then
                                                        dispatch9 = if not v39 then 260 else 259
                                                    else
                                                        dbgPrint("%s closes up beside the planted foot", i27)

                                                        dispatch9 = 260
                                                    end
                                                elseif dispatch9 < 265 then
                                                    if dispatch9 < 264 then
                                                        dispatch9 = if not v1.stopAt then 308 else 264
                                                    else
                                                        v30 = v35:PointToObjectSpace(v1.stopAt)
                                                        v37 = v11
                                                            * new(v27 * 0.3 * v1.standIn, 0, 0)
                                                            + new(v30.X, 0, v30.Z + v1.restZ[i27])
                                                        v30 = v28
                                                            + v15
                                                                * (v16 + v5.zOff
                                                                    + (1 - v36) * (1 - v5.beta)
                                                                        * v5.S)
                                                        v38 = math.clamp((u91.stopTime(Magnitude, v1.stopFrom, v1.stopClock)) * 0.9, 0.22, 0.7)
                                                        v39 = false
                                                        v40 = false
                                                        dispatch9 = if not v1.brakeFrom then 272 else 265
                                                    end
                                                elseif dispatch9 < 266 then
                                                    v41 = math.max((1 - v36) * (1 - v5.beta) * v5.S / math.max(Magnitude, 1), 0.08)
                                                    v42 = 0
                                                    dispatch9 = 266
                                                else
                                                    dispatch9 = if dispatch9 < 267 then
                                                        if not (v42 < v41) then 269 else 267
                                                    else
                                                        if not (1.6
                                                            < (u91.remainAfter(Magnitude, v42, v1.stopFrom, v1.stopClock))) then
                                                            269
                                                        else
                                                            268
                                                end
                                            elseif dispatch9 < 288 then
                                                if dispatch9 < 278 then
                                                    if dispatch9 < 273 then
                                                        if dispatch9 < 270 then
                                                            if dispatch9 < 269 then
                                                                v42 = v42 + 0.03333333333333333
                                                                dispatch9 = 266
                                                            else
                                                                v38 = math.min(v41, (math.max(v42, 0.14 + 0.2 * (1 - v36))))
                                                                v42 = u91.remainAfter(Magnitude, v38, v1.stopFrom, v1.stopClock)
                                                                dispatch9 = if not (v42 <= 1.9) then 271 else 270
                                                            end
                                                        elseif dispatch9 < 271 then
                                                            v39 = true
                                                            v37 = v37
                                                                + v15
                                                                    * math.clamp(1.35 - v42, -0.3, 0.6)
                                                            dispatch9 = 272
                                                        elseif dispatch9 < 272 then
                                                            v40 = true
                                                            dispatch9 = 272
                                                        else
                                                            v41 = not v39
                                                            dispatch9 = if not v41 then 279 else 273
                                                        end
                                                    elseif dispatch9 < 275 then
                                                        if dispatch9 < 274 then
                                                            v43 = v1.feet
                                                            dispatch9 = if i27 ~= "L" then 275 else 274
                                                        else
                                                            v44 = "R"
                                                            dispatch9 = 276
                                                        end
                                                    elseif dispatch9 < 276 then
                                                        v44 = "L"
                                                        dispatch9 = 276
                                                    elseif dispatch9 < 277 then
                                                        dispatch9 = if v43[v44].brake ~= nil then
                                                            278
                                                        else
                                                            277
                                                    else
                                                        v41 = false
                                                        dispatch9 = 279
                                                    end
                                                elseif dispatch9 < 283 then
                                                    if dispatch9 < 280 then
                                                        if dispatch9 < 279 then
                                                            v41 = true
                                                            dispatch9 = 279
                                                        else
                                                            v42 = v41
                                                            dispatch9 = if v42 then 281 else 280
                                                        end
                                                    elseif dispatch9 < 281 then
                                                        v42 = nil
                                                        dispatch9 = 281
                                                    elseif dispatch9 < 282 then
                                                        i28.rear = v42
                                                        dispatch9 = if not v41 then 283 else 282
                                                    else
                                                        v37 = v37 - v15 * 0.4
                                                        dispatch9 = 283
                                                    end
                                                elseif dispatch9 < 285 then
                                                    if dispatch9 < 284 then
                                                        v42 = not v40
                                                        dispatch9 = if not v42 then 288 else 284
                                                    else
                                                        v42 = v41
                                                        dispatch9 = if v42 then 288 else 285
                                                    end
                                                elseif dispatch9 < 286 then
                                                    dispatch9 = if (v37 - v30).Magnitude
                                                        < 0.45 * v5.S then
                                                        287
                                                    else
                                                        286
                                                else
                                                    v42 = not (dispatch9 < 287)
                                                    dispatch9 = 288
                                                end
                                            elseif dispatch9 < 298 then
                                                if dispatch9 < 293 then
                                                    if dispatch9 < 290 then
                                                        if dispatch9 < 289 then
                                                            dispatch9 = if not v42 then 290 else 289
                                                        else
                                                            v43 = v35:PointToWorldSpace(v37)
                                                            dispatch9 = if v43 then 291 else 290
                                                        end
                                                    elseif dispatch9 < 291 then
                                                        v43 = false
                                                        dispatch9 = 291
                                                    elseif dispatch9 < 292 then
                                                        i28.aimAt = v43
                                                        i28.aimP = v36
                                                        i28.aimS0 = v36
                                                        v43 = i28.prevW
                                                        v44 = i28.velW or Vector3.new(0, 0, 0)
                                                        i28.aimFrom = v43
                                                        i28.aimV0 = v44
                                                        i28.aimClock = 0
                                                        i28.landed = nil
                                                        i28.landPitch = nil
                                                        i28.kickH = nil
                                                        i28.rearT = nil
                                                        dispatch9 = if not v39 then 294 else 292
                                                    else
                                                        dispatch9 = if not v42 then 294 else 293
                                                    end
                                                elseif dispatch9 < 295 then
                                                    if dispatch9 < 294 then
                                                        v44 = v1.brakeFrom
                                                        v1.brakeFrom = nil
                                                        i28.brake = v44
                                                        dispatch9 = 294
                                                    else
                                                        v38 = math.min(v38, (math.max((1 - v36) * (1 - v5.beta) * v5.S / math.max(Magnitude, 1), 0.12)))
                                                        v45 = 1 - v36
                                                        i28.aimDur = v38 / math.max(v45, 0.1)
                                                        dispatch9 = if not v1.isLocal then 308 else 295
                                                    end
                                                elseif dispatch9 < 296 then
                                                    dispatch9 = if workspace:GetAttribute("IKTrace") == true then
                                                        297
                                                    else
                                                        296
                                                else
                                                    v43 = not (dispatch9 < 297)
                                                    dispatch9 = 298
                                                end
                                            elseif dispatch9 < 303 then
                                                if dispatch9 < 300 then
                                                    if dispatch9 < 299 then
                                                        dispatch9 = if not v43 then 308 else 299
                                                    else
                                                        v43 = dbgPrint
                                                        dispatch9 = if not v40 then 301 else 300
                                                    end
                                                elseif dispatch9 < 301 then
                                                    v47 = "steps short of"
                                                    dispatch9 = 304
                                                elseif dispatch9 < 302 then
                                                    dispatch9 = if not v42 then 303 else 302
                                                else
                                                    v47 = "aims at"
                                                    dispatch9 = 304
                                                end
                                            elseif dispatch9 < 305 then
                                                if dispatch9 < 304 then
                                                    v47 = "can't reach"
                                                    dispatch9 = 304
                                                else
                                                    dispatch9 = if not i28.brake then 306 else 305
                                                end
                                            elseif dispatch9 < 306 then
                                                v48 = "braking"
                                                dispatch9 = 307
                                            elseif dispatch9 < 307 then
                                                v48 = "stop"
                                                dispatch9 = 307
                                            else
                                                v43("%s swing %s the %s spot (%.2f from its normal landing, lands in %.2fs)", i27, v47, v48, (v37 - v30).Magnitude, v38)

                                                dispatch9 = 308
                                            end
                                        elseif dispatch9 < 348 then
                                            if dispatch9 < 328 then
                                                if dispatch9 < 318 then
                                                    if dispatch9 < 313 then
                                                        if dispatch9 < 310 then
                                                            if dispatch9 < 309 then
                                                                v38 = nil
                                                                v39 = nil
                                                                dispatch9 = if not i28.aimAt then 363 else 309
                                                            else
                                                                dispatch9 = if not i28.rear then 328 else 310
                                                            end
                                                        elseif dispatch9 < 311 then
                                                            dispatch9 = if i28.aimLanded then 328 else 311
                                                        elseif dispatch9 < 312 then
                                                            v41 = v1.feet
                                                            dispatch9 = if i27 ~= "L" then 313 else 312
                                                        else
                                                            v42 = "R"
                                                            dispatch9 = 314
                                                        end
                                                    elseif dispatch9 < 315 then
                                                        if dispatch9 < 314 then
                                                            v42 = "L"
                                                            dispatch9 = 314
                                                        else
                                                            v40 = v41[v42]
                                                            v41 = math.min(math.max(v36 or 0, i28.aimP + v2 / i28.aimDur), 0.7)
                                                            i28.aimP = v41
                                                            v42, v43, v44, v45 = footCycle(v5, v5.beta + v41 * (1 - v5.beta))
                                                            v31 = v42
                                                            v32 = v43
                                                            v33 = v44
                                                            v34 = v45
                                                            v36 = v41
                                                            dispatch9 = if not v40.landed then 327 else 315
                                                        end
                                                    elseif dispatch9 < 316 then
                                                        v41 = i28.rearT
                                                        dispatch9 = if v41 then 325 else 316
                                                    elseif dispatch9 < 317 then
                                                        v42 = i28.prevW
                                                        dispatch9 = if v42 then 318 else 317
                                                    else
                                                        v42 = v35:PointToWorldSpace(v26.pos or v28)
                                                        dispatch9 = 318
                                                    end
                                                elseif dispatch9 < 323 then
                                                    if dispatch9 < 320 then
                                                        if dispatch9 < 319 then
                                                            v42 = new(v42.X, 0, v42.Z)
                                                            v43 = new(i28.aimAt.X, 0, i28.aimAt.Z)
                                                            dispatch9 = if not i28.velW then 320 else 319
                                                        else
                                                            v44 = new(i28.velW.X, 0, i28.velW.Z)
                                                            dispatch9 = if v44 then 321 else 320
                                                        end
                                                    elseif dispatch9 < 321 then
                                                        v44 = Vector3.new(0, 0, 0)
                                                        dispatch9 = 321
                                                    elseif dispatch9 < 322 then
                                                        v45 = (v43 - v42).Magnitude
                                                        dispatch9 = if not (0.2 < v44.Magnitude) then
                                                            323
                                                        else
                                                            322
                                                    else
                                                        v48 = 3 * v45 / v44.Magnitude
                                                        dispatch9 = if v48 then 324 else 323
                                                    end
                                                elseif dispatch9 < 325 then
                                                    if dispatch9 < 324 then
                                                        v48 = 0.55
                                                        dispatch9 = 324
                                                    else
                                                        v41 = {
                                                            t = 0,
                                                            from = v42,
                                                            to = v43,
                                                            dur = math.clamp(v48, 0.4, 0.7),
                                                            h0 = v26.lift or v32,
                                                            p0 = (v26.pitch or 0) / 0.017453292519943295,
                                                        }
                                                        i28.rearT = v41
                                                        dispatch9 = 325
                                                    end
                                                elseif dispatch9 < 326 then
                                                    v41.t = v41.t + v2
                                                    v42 = math.min(v41.t / v41.dur, 1)
                                                    v43 = v1.braceK or 1
                                                    v44 = v41.from:Lerp(v41.to, 1 - (1 - v42) ^ 3)
                                                    v45 = v35:PointToObjectSpace((new(v44.X, v35.Position.Y, v44.Z)))
                                                    v38 = new(v45.X, 0, v45.Z)
                                                    v45 = math.sin(3.141592653589793 * v42)
                                                    v32 = v41.h0 * (1 - v42) ^ 2
                                                        + 1.25 * v43 * v45 * v45 * (1 - v42 * 0.4)
                                                    v48 = v41.p0
                                                    v44 = math.clamp((v42 - 0.3) / 0.7, 0, 1)
                                                    v49 = v44 * v44 * (3 - v44 * 2)
                                                    v33 = v48 + (-4 - v48) * v49
                                                        - 38 * v43 * v45 * (1 - v42)
                                                    v34 = 0
                                                    v36 = math.min(v42 * 0.5 + 0.5, 0.999)
                                                    dispatch9 = if not (v42 >= 1) then 327 else 326
                                                elseif dispatch9 < 327 then
                                                    i28.aimLanded = true
                                                    i28.aimAt = new(v41.to.X, i28.aimAt.Y, v41.to.Z)
                                                    dispatch9 = 327
                                                else
                                                    i28.landPitch = v33
                                                    dispatch9 = 345
                                                end
                                            elseif dispatch9 < 338 then
                                                if dispatch9 < 333 then
                                                    if dispatch9 < 330 then
                                                        dispatch9 = if dispatch9 < 329 then
                                                            if v36 then 331 else 329
                                                        else
                                                            if i28.closing then 331 else 330
                                                    elseif dispatch9 < 331 then
                                                        dispatch9 = if not i28.aimClock then 341 else 331
                                                    elseif dispatch9 < 332 then
                                                        dispatch9 = if i28.aimLanded then 341 else 332
                                                    else
                                                        v40 = i28.aimS0 or 0
                                                        v41 = math.max(i28.aimDur * (1 - v40), 0.05)
                                                        i28.aimClock = (i28.aimClock or 0) + v2
                                                        v42 = math.min(i28.aimClock / v41, 1)
                                                        v43 = v40 + v42 * (1 - v40)
                                                        i28.aimP = v43
                                                        dispatch9 = if not (v42 >= 1) then 334 else 333
                                                    end
                                                elseif dispatch9 < 335 then
                                                    if dispatch9 < 334 then
                                                        i28.aimLanded = true
                                                        dispatch9 = 345
                                                    else
                                                        v44, v45, v47, v48, v49 = footCycle(v5, v5.beta + v43 * (1 - v5.beta))
                                                        v31 = v44
                                                        v32 = v45
                                                        v33 = v47
                                                        v34 = v48
                                                        v36 = v49
                                                        i28.landPitch = v33
                                                        dispatch9 = if not i28.aimFrom then 345 else 335
                                                    end
                                                elseif dispatch9 < 336 then
                                                    v40 = new(i28.aimFrom.X, 0, i28.aimFrom.Z)
                                                    v44 = new(i28.aimAt.X, 0, i28.aimAt.Z)
                                                    dispatch9 = if not i28.aimV0 then 337 else 336
                                                elseif dispatch9 < 337 then
                                                    v45 = new(i28.aimV0.X, 0, i28.aimV0.Z)
                                                        * v41
                                                    dispatch9 = if v45 then 338 else 337
                                                else
                                                    v45 = Vector3.new(0, 0, 0)
                                                    dispatch9 = 338
                                                end
                                            elseif dispatch9 < 343 then
                                                if dispatch9 < 340 then
                                                    if dispatch9 < 339 then
                                                        v47 = (v44 - v40).Magnitude
                                                        v48 = v45.Magnitude
                                                        dispatch9 = if not (2.5 * v47 < v48) then 340 else 339
                                                    else
                                                        v45 = v45.Unit * 2.5 * v47
                                                        dispatch9 = 340
                                                    end
                                                elseif dispatch9 < 341 then
                                                    v49 = v42 * v42
                                                    v50 = v42 * v42 * v42
                                                    v47 = (2 * v50 - 3 * v49 + 1) * v40
                                                        + (v50 - 2 * v49 + v42) * v45
                                                        + (-2 * v50 + 3 * v49) * v44
                                                        + (v50 - v49) * Vector3.new(0, 0, 0)
                                                    v45 = v35:PointToObjectSpace((new(v47.X, v35.Position.Y, v47.Z)))
                                                    v39 = new(v45.X, 0, v45.Z)
                                                    dispatch9 = 345
                                                else
                                                    dispatch9 = if dispatch9 < 342 then
                                                        if v36 then 345 else 342
                                                    else
                                                        if i28.rear then 345 else 343
                                                end
                                            elseif not (dispatch9 < 345) then
                                                dispatch9 = if dispatch9 < 346 then
                                                    if not i28.aimLanded then 363 else 346
                                                else
                                                    if dispatch9 < 347 then
                                                        if not i28.landPitch then 355 else 347
                                                    else
                                                        if i28.landed then 355 else 348
                                            elseif dispatch9 < 344 then
                                                dispatch9 = if i28.closing then 345 else 344
                                            else
                                                i28.aimLanded = true
                                                dispatch9 = 345
                                            end
                                        elseif dispatch9 < 368 then
                                            if dispatch9 < 358 then
                                                if dispatch9 < 353 then
                                                    if dispatch9 < 350 then
                                                        if dispatch9 < 349 then
                                                            i28.landed = true
                                                            dispatch9 = if not i28.brake then 355 else 349
                                                        else
                                                            v41 = 0 * Magnitude
                                                            i28.skidV = math.min(v41, 5)
                                                            i28.skidDir = v35:VectorToWorldSpace(v15)
                                                            v42 = DashFrom - 1
                                                            v43 = u91.RunSpeed
                                                            v45 = math.clamp((i28.brake - v42) / (v43 - v42), 0, 1)
                                                            v41 = v45 * v45 * (3 - v45 * 2)
                                                            v1.braceT = 0
                                                            v1.braceK = v41
                                                            dispatch9 = if not v1.isLocal then 355 else 350
                                                        end
                                                    elseif dispatch9 < 351 then
                                                        dispatch9 = if workspace:GetAttribute("IKTrace")
                                                            == true then
                                                            352
                                                        else
                                                            351
                                                    else
                                                        v40 = not (dispatch9 < 352)
                                                        dispatch9 = 353
                                                    end
                                                elseif dispatch9 < 355 then
                                                    if dispatch9 < 354 then
                                                        dispatch9 = if not v40 then 355 else 354
                                                    else
                                                        dbgPrint("%s braking foot down at %.2f studs/s (skid %.2f)", i27, Magnitude, i28.skidV)

                                                        dispatch9 = 355
                                                    end
                                                elseif dispatch9 < 356 then
                                                    v40 = i28.landPitch or 0
                                                    dispatch9 = if not i28.brake then 358 else 356
                                                elseif dispatch9 < 357 then
                                                    dispatch9 = if not (0.8 < (i28.skidV or 0)) then
                                                        358
                                                    else
                                                        357
                                                else
                                                    v40 = math.max(v40, 22)
                                                    dispatch9 = 362
                                                end
                                            elseif dispatch9 < 363 then
                                                if dispatch9 < 360 then
                                                    if dispatch9 < 359 then
                                                        v41 = v40
                                                        dispatch9 = if not i28.brake then 360 else 359
                                                    else
                                                        v42 = 6
                                                        dispatch9 = 361
                                                    end
                                                elseif dispatch9 < 361 then
                                                    v42 = 12
                                                    dispatch9 = 361
                                                elseif dispatch9 < 362 then
                                                    v40 = v41
                                                        + (0 - v41) * (1 - math.exp(-v42 * v2))
                                                    dispatch9 = 362
                                                else
                                                    i28.landPitch = v40
                                                    v31 = 0
                                                    v32 = 0
                                                    v33 = v40
                                                    v34 = 1
                                                    v36 = nil
                                                    dispatch9 = 363
                                                end
                                            elseif dispatch9 < 365 then
                                                if dispatch9 < 364 then
                                                    v40 = math.max(v15:Dot(v9), 0)
                                                    v41 = v28 + v15 * (v31 + v5.zOff)
                                                    dispatch9 = if not v36 then 365 else 364
                                                else
                                                    v41 = v41
                                                        + v11
                                                            * new(v27 * 0.06 * math.sin(3.141592653589793 * v36), 0, 0)
                                                    dispatch9 = 365
                                                end
                                            elseif dispatch9 < 366 then
                                                v44 = math.clamp((v1.speed - 0.5) / 1.7000000000000002, 0, 1)
                                                v31 = 1 - v44 * v44 * (3 - v44 * 2)
                                                v42 = nil
                                                dispatch9 = if not v36 then 368 else 366
                                            elseif dispatch9 < 367 then
                                                dispatch9 = if not i28.aimAt then 368 else 367
                                            else
                                                v43 = v35:PointToObjectSpace(i28.aimAt)
                                                v42 = new(v43.X, 0, v43.Z)
                                                dispatch9 = 368
                                            end
                                        elseif dispatch9 < 378 then
                                            if dispatch9 < 373 then
                                                if dispatch9 < 370 then
                                                    if dispatch9 < 369 then
                                                        dispatch9 = if not v42 then 370 else 369
                                                    else
                                                        i28.aimS0 = i28.aimS0 or v36
                                                        v49 = i28.aimS0
                                                        v51 = math.clamp((v36 - v49) / (1 - v49), 0, 1)
                                                        v41 = v41:Lerp(v42, (math.max(v51 * v51 * (3 - v51 * 2), 0)))
                                                        dispatch9 = 373
                                                    end
                                                elseif dispatch9 < 371 then
                                                    dispatch9 = if not v36 then 373 else 371
                                                elseif dispatch9 < 372 then
                                                    dispatch9 = if not (v31 > 0) then 373 else 372
                                                else
                                                    v41 = v41:Lerp(v1:idleSpot(i27), v31)
                                                    dispatch9 = 373
                                                end
                                            elseif dispatch9 < 375 then
                                                dispatch9 = if dispatch9 < 374 then
                                                    if v38 then 375 else 374
                                                else
                                                    if not v39 then 376 else 375
                                            elseif dispatch9 < 376 then
                                                v41 = v38 or v39
                                                dispatch9 = 376
                                            else
                                                dispatch9 = if dispatch9 < 377 then
                                                    if not (v34 > 0.5) then 414 else 377
                                                else
                                                    if i28.lock then 383 else 378
                                            end
                                        elseif dispatch9 < 383 then
                                            if dispatch9 < 380 then
                                                dispatch9 = if dispatch9 < 379 then
                                                    if not i28.aimAt then 381 else 379
                                                else
                                                    if not i28.aimLanded then 381 else 380
                                            elseif dispatch9 < 381 then
                                                v43 = i28.aimAt
                                                dispatch9 = if v43 then 382 else 381
                                            elseif dispatch9 < 382 then
                                                v43 = v35:PointToWorldSpace(v41)
                                                dispatch9 = 382
                                            else
                                                i28.lock = v43
                                                dispatch9 = 383
                                            end
                                        elseif dispatch9 < 385 then
                                            dispatch9 = if dispatch9 < 384 then
                                                if not i28.skidV then 386 else 384
                                            else
                                                if not (0.05 < i28.skidV) then 386 else 385
                                        elseif dispatch9 < 386 then
                                            i28.lock = i28.lock
                                                + i28.skidDir * i28.skidV * v2
                                            v44 = i28.skidV
                                            v48 = 0 - v44
                                            v51 = -5 * v2
                                            i28.skidV = v44 + v48 * (1 - math.exp(v51))
                                            dispatch9 = 386
                                        elseif dispatch9 < 387 then
                                            v37 = v35:PointToObjectSpace(i28.lock)
                                            v43 = new(v37.X - v41.X, 0, v37.Z - v41.Z)
                                            v44 = v1.feet
                                            dispatch9 = if i27 ~= "L" then 388 else 387
                                        else
                                            v45 = "R"
                                            dispatch9 = 389
                                        end
                                    elseif dispatch9 < 468 then
                                        if dispatch9 < 428 then
                                            if dispatch9 < 408 then
                                                if dispatch9 < 398 then
                                                    if dispatch9 < 393 then
                                                        if not (dispatch9 < 390) then
                                                            dispatch9 = if dispatch9 < 391 then
                                                                if i28.cyc ~= "stance" then 400 else 391
                                                            else
                                                                if dispatch9 < 392 then
                                                                    if v37.cyc ~= "stance" then 400 else 392
                                                                else
                                                                    if not (0.55 < v43.Magnitude) then
                                                                        400
                                                                    else
                                                                        393
                                                        elseif dispatch9 < 389 then
                                                            v45 = "L"
                                                            dispatch9 = 389
                                                        else
                                                            v37 = v44[v45]
                                                            dispatch9 = if i28.aimAt then 400 else 390
                                                        end
                                                    elseif dispatch9 < 395 then
                                                        if dispatch9 < 394 then
                                                            dispatch9 = if not (0.25 < (i28.cs or 0)) then
                                                                400
                                                            else
                                                                394
                                                        else
                                                            i28.cyc = "swing"
                                                            i28.cs = 0
                                                            dispatch9 = if not v1.isLocal then 400 else 395
                                                        end
                                                    elseif dispatch9 < 396 then
                                                        dispatch9 = if workspace:GetAttribute("IKTrace")
                                                            == true then
                                                            397
                                                        else
                                                            396
                                                    else
                                                        v44 = not (dispatch9 < 397)
                                                        dispatch9 = 398
                                                    end
                                                elseif dispatch9 < 403 then
                                                    if dispatch9 < 400 then
                                                        if dispatch9 < 399 then
                                                            dispatch9 = if not v44 then 400 else 399
                                                        else
                                                            dbgPrint("%s lifts early: %.2f out of place", i27, v43.Magnitude)

                                                            dispatch9 = 400
                                                        end
                                                    elseif dispatch9 < 401 then
                                                        dispatch9 = if not i28.aimLanded then 402 else 401
                                                    elseif dispatch9 < 402 then
                                                        v37 = 3
                                                        dispatch9 = 405
                                                    else
                                                        dispatch9 = if not v1.stopAt then 404 else 403
                                                    end
                                                elseif not (dispatch9 < 405) then
                                                    dispatch9 = if dispatch9 < 406 then
                                                        if not (v37 < v43.Magnitude) then 413 else 406
                                                    else
                                                        if dispatch9 < 407 then
                                                            if not v1.isLocal then 412 else 407
                                                        else
                                                            if workspace:GetAttribute("IKDebug") == true then
                                                                409
                                                            else
                                                                408
                                                else
                                                    v37 = if dispatch9 < 404 then 1.6 else 1
                                                    dispatch9 = 405
                                                end
                                            elseif dispatch9 < 418 then
                                                if dispatch9 < 413 then
                                                    if dispatch9 < 410 then
                                                        v44 = not (dispatch9 < 409)
                                                        dispatch9 = 410
                                                    elseif dispatch9 < 411 then
                                                        dispatch9 = if not v44 then 412 else 411
                                                    elseif dispatch9 < 412 then
                                                        dbgPrint("%s planted foot dragged: held %.2f from the stride (limit %.2f)", i27, v43.Magnitude, v37)

                                                        dispatch9 = 412
                                                    else
                                                        v43 = v43.Unit * v37
                                                        v47 = v41 + v43
                                                        i28.lock = v35:PointToWorldSpace(v47)
                                                        dispatch9 = 413
                                                    end
                                                elseif dispatch9 < 415 then
                                                    if dispatch9 < 414 then
                                                        i28.hold = v43
                                                        i28.swingFrom = nil
                                                        dispatch9 = 424
                                                    else
                                                        i28.lock = nil
                                                        dispatch9 = if i28.swingFrom then 419 else 415
                                                    end
                                                elseif dispatch9 < 416 then
                                                    dispatch9 = if not v26.pos then 417 else 416
                                                elseif dispatch9 < 417 then
                                                    v43 = new(v26.pos.X - v41.X, 0, v26.pos.Z - v41.Z)
                                                    dispatch9 = if v43 then 418 else 417
                                                else
                                                    v43 = Vector3.new(0, 0, 0)
                                                    dispatch9 = 418
                                                end
                                            elseif dispatch9 < 423 then
                                                if dispatch9 < 420 then
                                                    if dispatch9 < 419 then
                                                        i28.swingFrom = v43
                                                        i28.swingS0 = math.min(v36 or 0, 0.9)
                                                        dispatch9 = 419
                                                    else
                                                        v44 = i28.swingS0
                                                        v47 = math.clamp(((v36 or 1) - v44) / (1 - v44), 0, 1)
                                                        v43 = v47 * v47 * (3 - v47 * 2)
                                                        dispatch9 = if v38 then 421 else 420
                                                    end
                                                elseif dispatch9 < 421 then
                                                    dispatch9 = if not v39 then 422 else 421
                                                else
                                                    v44 = if dispatch9 < 422 then
                                                        Vector3.new(0, 0, 0)
                                                    else
                                                        i28.swingFrom * (1 - v43)
                                                    dispatch9 = 423
                                                end
                                            elseif not (dispatch9 < 425) then
                                                dispatch9 = if dispatch9 < 426 then
                                                    if not i28.prevW then 430 else 426
                                                else
                                                    if dispatch9 < 427 then
                                                        if v38 then 430 else 427
                                                    else
                                                        if v39 then 430 else 428
                                            elseif dispatch9 < 424 then
                                                i28.hold = v44
                                                dispatch9 = 424
                                            else
                                                v26.pos = v41 + (i28.hold or Vector3.new(0, 0, 0))
                                                dispatch9 = if not (v34 < 0.5) then 430 else 425
                                            end
                                        elseif dispatch9 < 448 then
                                            if dispatch9 < 438 then
                                                if dispatch9 < 433 then
                                                    if dispatch9 < 430 then
                                                        if dispatch9 < 429 then
                                                            v43 = v35:PointToWorldSpace(v26.pos)
                                                            v44 = new(v43.X - i28.prevW.X, 0, v43.Z - i28.prevW.Z)
                                                            v43 = (2.6 * Magnitude + 6) * v2
                                                            dispatch9 = if not (v43 < v44.Magnitude) then
                                                                430
                                                            else
                                                                429
                                                        else
                                                            v45 = i28.prevW + v44.Unit * v43
                                                            v47 = v35:PointToObjectSpace((new(v45.X, v35.Position.Y, v45.Z)))
                                                            v26.pos = new(v47.X, 0, v47.Z)
                                                            dispatch9 = 430
                                                        end
                                                    elseif dispatch9 < 431 then
                                                        v39 = v35:PointToWorldSpace(v26.pos)
                                                        dispatch9 = if not i28.prevW then 432 else 431
                                                    elseif dispatch9 < 432 then
                                                        v44 = i28.velW
                                                        v45 = (v39 - i28.prevW) / v2
                                                        i28.velW = (v44 or Vector3.new(0, 0, 0)):Lerp(v45, 0.5)
                                                        dispatch9 = 432
                                                    else
                                                        i28.prevW = v39
                                                        dispatch9 = if not v36 then 435 else 433
                                                    end
                                                elseif dispatch9 < 435 then
                                                    if dispatch9 < 434 then
                                                        dispatch9 = if not (0.05 < (i28.swingS0 or 0)) then
                                                            435
                                                        else
                                                            434
                                                    else
                                                        v44 = i28.swingS0
                                                        v45 = math.min(i28.swingS0 + 0.3, 1)
                                                        v39 = math.clamp((v36 - v44) / (v45 - v44), 0, 1)
                                                        v32 = v32 * (v39 * v39 * (3 - v39 * 2))
                                                        dispatch9 = 435
                                                    end
                                                elseif dispatch9 < 436 then
                                                    v26.lift = v32
                                                    dispatch9 = if not i28.aimAt then 437 else 436
                                                else
                                                    if dispatch9 < 437 then
                                                        v38 = 1
                                                    else
                                                        v32 = math.clamp((v1.speed - 0.4) / 1.4, 0, 1)
                                                        v38 = v32 * v32 * (3 - v32 * 2)
                                                    end

                                                    dispatch9 = 438
                                                end
                                            elseif dispatch9 < 443 then
                                                if dispatch9 < 440 then
                                                    if dispatch9 < 439 then
                                                        v45 = v33 * 0.017453292519943295
                                                        dispatch9 = if not i28.aimAt then 440 else 439
                                                    else
                                                        v47 = 1
                                                        dispatch9 = 441
                                                    end
                                                elseif dispatch9 < 441 then
                                                    v47 = v40
                                                    dispatch9 = 441
                                                elseif dispatch9 < 442 then
                                                    v43 = v45 * v47 * v38
                                                    dispatch9 = if (v1.strideT or 1) < 0.2 then 443 else 442
                                                else
                                                    dispatch9 = if not i28.aimAt then 447 else 443
                                                end
                                            elseif dispatch9 < 445 then
                                                if dispatch9 < 444 then
                                                    v44 = i28.pitchS or 0
                                                    dispatch9 = if not i28.aimAt then 445 else 444
                                                else
                                                    v47 = 20
                                                    dispatch9 = 446
                                                end
                                            elseif dispatch9 < 446 then
                                                v47 = 16
                                                dispatch9 = 446
                                            elseif dispatch9 < 447 then
                                                v43 = v44
                                                    + (v43 - v44) * (1 - math.exp(-v47 * v2))
                                                dispatch9 = 447
                                            else
                                                i28.pitchS = v43
                                                v26.pitch = v43
                                                v26.plant = v34
                                                i28.mode = "stride"
                                                i28.dbgGait = v41
                                                dispatch9 = if not v36 then 451 else 448
                                            end
                                        elseif dispatch9 < 458 then
                                            if dispatch9 < 453 then
                                                if dispatch9 < 450 then
                                                    if dispatch9 < 449 then
                                                        v26.swing = v36
                                                        v44 = v42
                                                        dispatch9 = if v44 then 450 else 449
                                                    else
                                                        v44 = (v28 + v15 * (v16 + v5.zOff + (1 - v36) * (1 - v5.beta) * v5.S)):Lerp(v1:idleSpot(i27), v31)
                                                        dispatch9 = 450
                                                    end
                                                elseif dispatch9 < 451 then
                                                    v26.land = v44
                                                    dispatch9 = 451
                                                elseif dispatch9 < 452 then
                                                    i28.step = nil
                                                    i28.farT = 0
                                                    dispatch9 = 539
                                                else
                                                    i28.cyc = nil
                                                    i28.skidV = nil
                                                    i28.brake = nil
                                                    i28.rear = nil
                                                    i28.landed = nil
                                                    i28.landPitch = nil
                                                    i28.kickH = nil
                                                    i28.closing = nil
                                                    i28.rearT = nil
                                                    i28.prevW = nil
                                                    i28.velW = nil
                                                    v30 = v1:idleSpot(i27)
                                                    dispatch9 = if i28.lock then 457 else 453
                                                end
                                            elseif dispatch9 < 455 then
                                                if dispatch9 < 454 then
                                                    dispatch9 = if not v26.pos then 455 else 454
                                                else
                                                    v33 = new(v26.pos.X, 0, v26.pos.Z)
                                                    dispatch9 = if v33 then 456 else 455
                                                end
                                            elseif dispatch9 < 456 then
                                                v33 = v30
                                                dispatch9 = 456
                                            elseif dispatch9 < 457 then
                                                i28.lock = v35:PointToWorldSpace(v33)
                                                dispatch9 = 457
                                            else
                                                v31 = v35:PointToObjectSpace(i28.lock)
                                                v31 = new(v31.X, 0, v31.Z)
                                                v32 = 0
                                                dispatch9 = if not i28.step then 462 else 458
                                            end
                                        elseif dispatch9 < 463 then
                                            if dispatch9 < 460 then
                                                if dispatch9 < 459 then
                                                    v33 = i28.step
                                                    v38 = v33.t
                                                    v40 = v33.dur
                                                    dispatch9 = if v40 then 460 else 459
                                                else
                                                    v40 = 0.36
                                                    dispatch9 = 460
                                                end
                                            elseif dispatch9 < 461 then
                                                v33.t = math.min(1, v38 + v2 / v40)
                                                v34 = v33.t * v33.t * (3 - 2 * v33.t)
                                                v31 = v33.from:Lerp(v33.to, v34)
                                                v32 = (v33.lift0 or 0) * (1 - v34)
                                                    + (v33.arc or 0.25)
                                                        * math.sin(3.141592653589793 * v33.t)
                                                i28.lock = v35:PointToWorldSpace(v31)
                                                dispatch9 = if not (1 <= v33.t) then 532 else 461
                                            elseif dispatch9 < 462 then
                                                i28.step = nil
                                                i28.cool = 0.3
                                                dispatch9 = 532
                                            else
                                                dispatch9 = if not v79 then 532 else 463
                                            end
                                        elseif dispatch9 < 465 then
                                            if dispatch9 < 464 then
                                                dispatch9 = if i27 ~= "L" then 465 else 464
                                            else
                                                v33 = "R"
                                                dispatch9 = 466
                                            end
                                        elseif dispatch9 < 466 then
                                            v33 = "L"
                                            dispatch9 = 466
                                        elseif dispatch9 < 467 then
                                            v34 = v1.feet[v33]
                                            v36 = v31 - v30
                                            v37 = (math.abs(v36.X)) + math.abs(v36.Z)
                                            v38 = 0
                                            v39 = nil
                                            dispatch9 = if not v34.lock then 468 else 467
                                        else
                                            v40 = v35:PointToObjectSpace(v34.lock)
                                            v39 = new(v40.X, 0, v40.Z)
                                            v40 = v39 - v1:idleSpot(v33)
                                            v38 = (math.abs(v40.X)) + math.abs(v40.Z)
                                            dispatch9 = 468
                                        end
                                    elseif dispatch9 < 512 then
                                        if dispatch9 < 488 then
                                            if dispatch9 < 478 then
                                                if dispatch9 < 473 then
                                                    if dispatch9 < 470 then
                                                        if dispatch9 < 469 then
                                                            v33 = v57[i27]
                                                            dispatch9 = if not v33 then 470 else 469
                                                        else
                                                            v33 = v57[i27].unsupported
                                                            dispatch9 = 470
                                                        end
                                                    elseif dispatch9 < 471 then
                                                        dispatch9 = if v27 * v31.X < 0.05 then
                                                            472
                                                        else
                                                            471
                                                    else
                                                        v40 = not (dispatch9 < 472)
                                                        dispatch9 = 473
                                                    end
                                                elseif dispatch9 < 475 then
                                                    if dispatch9 < 474 then
                                                        dispatch9 = if not v39 then 475 else 474
                                                    else
                                                        v41 = math.abs(v31.Z - v39.Z)
                                                        dispatch9 = if v41 then 476 else 475
                                                    end
                                                elseif dispatch9 < 476 then
                                                    v41 = 0
                                                    dispatch9 = 476
                                                elseif dispatch9 < 477 then
                                                    dispatch9 = if not v39 then 478 else 477
                                                else
                                                    v42 = (v31.Z + v39.Z) * 0.5 - v30.Z
                                                    dispatch9 = if v42 then 479 else 478
                                                end
                                            elseif dispatch9 < 483 then
                                                if dispatch9 < 480 then
                                                    if dispatch9 < 479 then
                                                        v42 = v36.Z
                                                        dispatch9 = 479
                                                    else
                                                        v43 = true
                                                        dispatch9 = if 0.2 < (math.abs(v36.X)) then
                                                            487
                                                        else
                                                            480
                                                    end
                                                elseif dispatch9 < 481 then
                                                    v43 = true
                                                    dispatch9 = if v41 > 0.55 then 487 else 481
                                                elseif dispatch9 < 482 then
                                                    v43 = true
                                                    dispatch9 = if 0.65 < (math.abs(v42)) then 487 else 482
                                                else
                                                    v43 = v40
                                                    dispatch9 = if v43 then 487 else 483
                                                end
                                            elseif dispatch9 < 485 then
                                                if dispatch9 < 484 then
                                                    v43 = v33
                                                    dispatch9 = if not v43 then 487 else 484
                                                else
                                                    dispatch9 = if v37 > 0.05 then 486 else 485
                                                end
                                            elseif dispatch9 < 486 then
                                                v43 = false
                                                dispatch9 = 487
                                            elseif dispatch9 < 487 then
                                                v43 = true
                                                dispatch9 = 487
                                            else
                                                dispatch9 = if not v43 then 489 else 488
                                            end
                                        elseif dispatch9 < 498 then
                                            if not (dispatch9 < 493) then
                                                dispatch9 = if dispatch9 < 495 then
                                                    if dispatch9 < 494 then
                                                        if v44 then 532 else 494
                                                    else
                                                        if not (0.15 < i28.farT) then 532 else 495
                                                else
                                                    if dispatch9 < 496 then
                                                        if not (i28.cool <= 0) then 532 else 496
                                                    else
                                                        if dispatch9 < 497 then
                                                            if v34.step then 532 else 497
                                                        else
                                                            if not (v38 <= v37) then 532 else 498
                                            elseif dispatch9 < 490 then
                                                if dispatch9 < 489 then
                                                    v44 = (i28.farT or 0) + v2
                                                    dispatch9 = if v44 then 490 else 489
                                                else
                                                    v44 = 0
                                                    dispatch9 = 490
                                                end
                                            elseif dispatch9 < 491 then
                                                i28.farT = v44
                                                v44 = false
                                                dispatch9 = if not ((v1.braceT or (1 / 0)) < 0.9) then
                                                    492
                                                else
                                                    491
                                            elseif dispatch9 < 492 then
                                                v44 = not v33
                                                dispatch9 = 492
                                            else
                                                dispatch9 = if not v43 then 532 else 493
                                            end
                                        elseif dispatch9 < 503 then
                                            if dispatch9 < 500 then
                                                if dispatch9 < 499 then
                                                    v45 = CFrame.Angles(0, v29, 0).LookVector
                                                    v47 = nil
                                                    dispatch9 = if not (v41 > 0.55) then 501 else 499
                                                else
                                                    dispatch9 = if not v39 then 501 else 500
                                                end
                                            elseif dispatch9 < 501 then
                                                v48 = v39.Z
                                                dispatch9 = if v48 then 504 else 501
                                            elseif dispatch9 < 502 then
                                                dispatch9 = if not (0.65 < (math.abs(v42))) then
                                                    503
                                                else
                                                    502
                                            else
                                                v48 = v30.Z
                                                dispatch9 = if v48 then 504 else 503
                                            end
                                        elseif dispatch9 < 505 then
                                            if dispatch9 < 504 then
                                                v48 = v31.Z
                                                dispatch9 = 504
                                            else
                                                v49 = new(v30.X, 0, v48)
                                                v48 = new(-v30.X, 0, 0)
                                                dispatch9 = if not (0.001 < v48.Magnitude) then 506 else 505
                                            end
                                        elseif dispatch9 < 506 then
                                            v50 = v48.Unit
                                            dispatch9 = if v50 then 507 else 506
                                        elseif dispatch9 < 507 then
                                            v50 = Vector3.new(0, 0, 1)
                                            dispatch9 = 507
                                        else
                                            v48 = v50
                                            local dispatchExit9 = nil

                                            for i29 = 0, 6 do
                                                local dispatch10 = 508

                                                while true do
                                                    if dispatch10 < 509 then
                                                        v53 = v49 + v48 * (i29 * 0.1)

                                                        if v27 * v53.X < 0.1 then
                                                            dispatchExit9 = 512
                                                            break
                                                        else
                                                            dispatch10 = 509
                                                        end
                                                    else
                                                        if not (dispatch10 < 510) then
                                                            v47 = v53
                                                            dispatchExit9 = 512
                                                            break
                                                        end

                                                        if not v1.stance:footprint(v35, v53, v45) then
                                                            break
                                                        else
                                                            dispatch10 = 510
                                                        end
                                                    end
                                                end

                                                if dispatchExit9 then
                                                    break
                                                end
                                            end

                                            if not dispatchExit9 then end

                                            dispatch9 = 512
                                        end
                                    elseif dispatch9 < 532 then
                                        if dispatch9 < 522 then
                                            if dispatch9 < 517 then
                                                if dispatch9 < 514 then
                                                    if dispatch9 < 513 then
                                                        v50 = v47
                                                        dispatch9 = if v50 then 516 else 513
                                                    else
                                                        dispatch9 = if not v33 then 515 else 514
                                                    end
                                                elseif dispatch9 < 515 then
                                                    v50 = v49
                                                    dispatch9 = if v50 then 516 else 515
                                                elseif dispatch9 < 516 then
                                                    v50 = nil
                                                    dispatch9 = 516
                                                else
                                                    v47 = v50
                                                    dispatch9 = if not v47 then 531 else 517
                                                end
                                            elseif dispatch9 < 519 then
                                                dispatch9 = if dispatch9 < 518 then
                                                    if not (0.1 < (v47 - v31).Magnitude) then 531 else 518
                                                else
                                                    if not v1.isLocal then 530 else 519
                                            elseif dispatch9 < 520 then
                                                dispatch9 = if workspace:GetAttribute("IKDebug") == true then
                                                    521
                                                else
                                                    520
                                            else
                                                v50 = not (dispatch9 < 521)
                                                dispatch9 = 522
                                            end
                                        elseif dispatch9 < 527 then
                                            if dispatch9 < 524 then
                                                if dispatch9 < 523 then
                                                    dispatch9 = if not v50 then 530 else 523
                                                else
                                                    v50 = dbgPrint
                                                    v53 = (v47 - v31).Magnitude
                                                    v54 = v36.X
                                                    v55 = v36.Z
                                                    dispatch9 = if not v40 then 525 else 524
                                                end
                                            elseif dispatch9 < 525 then
                                                v56 = ", crossed"
                                                dispatch9 = 526
                                            elseif dispatch9 < 526 then
                                                v56 = ""
                                                dispatch9 = 526
                                            else
                                                dispatch9 = if not v33 then 528 else 527
                                            end
                                        elseif dispatch9 < 529 then
                                            v58 = if dispatch9 < 528 then ", hanging" else ""
                                            dispatch9 = 529
                                        elseif dispatch9 < 530 then
                                            v50("%s standing step %.2f studs (off sideways %+.2f, fore/aft %+.2f%s%s)", i27, v53, v54, v55, v56, v58)

                                            dispatch9 = 530
                                        elseif dispatch9 < 531 then
                                            i28.step = {t = 0, from = v31, to = v47}
                                            dispatch9 = 531
                                        else
                                            i28.farT = 0
                                            dispatch9 = 532
                                        end
                                    elseif dispatch9 < 542 then
                                        if dispatch9 < 537 then
                                            if dispatch9 < 534 then
                                                if dispatch9 < 533 then
                                                    v33 = v1.bal[i27]
                                                    v26.pos = v31
                                                    v26.lift = v32 + 0.07 * v33
                                                    v36 = i28.pitchS or 0
                                                    v40 = -0.24434609527920614 * v33 - v36
                                                    v43 = -7 * v2
                                                    i28.pitchS = v36 + v40 * (1 - math.exp(v43))
                                                    v26.pitch = i28.pitchS
                                                    dispatch9 = if not i28.step then 534 else 533
                                                else
                                                    v34 = "step"
                                                    dispatch9 = 535
                                                end
                                            elseif dispatch9 < 535 then
                                                v34 = "stand"
                                                dispatch9 = 535
                                            elseif dispatch9 < 536 then
                                                i28.mode = v34
                                                i28.dbgGait = nil
                                                i28.dbgOff = v31 - v30
                                                dispatch9 = if not i28.step then 537 else 536
                                            else
                                                v34 = 1
                                                    - math.sin(3.141592653589793 * i28.step.t)
                                                dispatch9 = if v34 then 538 else 537
                                            end
                                        elseif dispatch9 < 539 then
                                            if dispatch9 < 538 then
                                                v34 = 1
                                                dispatch9 = 538
                                            else
                                                v26.plant = v34
                                                i28.hold = nil
                                                i28.swingFrom = nil
                                                i28.aimAt = nil
                                                i28.aimS0 = nil
                                                i28.aimP = nil
                                                i28.aimLanded = nil
                                                dispatch9 = 539
                                            end
                                        elseif dispatch9 < 540 then
                                            dispatch9 = if i27 == v1.lead then 541 else 540
                                        else
                                            v29 = not (dispatch9 < 541)
                                            dispatch9 = 542
                                        end
                                    elseif dispatch9 < 547 then
                                        if dispatch9 < 544 then
                                            if dispatch9 < 543 then
                                                v30 = 0.35 + 0.7999999999999999 * v17
                                                v31 = 0.05 + 0.09999999999999999 * v17
                                                dispatch9 = if not v29 then 544 else 543
                                            else
                                                v28 = 0.3 + 0.6499999999999999 * v17
                                                dispatch9 = if v28 then 545 else 544
                                            end
                                        elseif dispatch9 < 545 then
                                            v28 = 0.55 + 0.5 * v17
                                            dispatch9 = 545
                                        elseif dispatch9 < 546 then
                                            dispatch9 = if not v29 then 547 else 546
                                        else
                                            v32 = -0.55 + -0.29999999999999993 * v17
                                            dispatch9 = if v32 then 548 else 547
                                        end
                                    elseif dispatch9 < 550 then
                                        if dispatch9 < 548 then
                                            v32 = 0.35 + 0.5 * v17
                                            dispatch9 = 548
                                        elseif dispatch9 < 549 then
                                            v33 = v30 + (v28 - v30) * v19
                                            v34 = v31 + (v32 - v31) * v19
                                            v36 = v33
                                            v33 = v36 + (-0.05 - v36) * v18
                                            v36 = 5 + -27 * v17
                                            dispatch9 = if not v29 then 550 else 549
                                        else
                                            v37 = -10
                                            dispatch9 = 551
                                        end
                                    elseif dispatch9 < 551 then
                                        v37 = -40
                                        dispatch9 = 551
                                    else
                                        if not (dispatch9 < 552) then
                                            i28.lock = nil
                                            i28.step = nil
                                            break
                                        end

                                        v38 = v19 * v17
                                        v36 = v36 + (v37 - v36) * v38
                                        v32 = v36 + (-45 - v36) * v18
                                        v26.air = v1.airW * (1 - v12)
                                        v26.airAnkle = v11
                                            * new(v27 * 0.27 * v1.feetIn, 0, v1.restZ[i27] + v34)
                                            + new(0, v68 + v1.rig.AnkleHeight + v33, 0)
                                        v26.airPitch = v32 * 0.017453292519943295

                                        if not (0.5 < v1.airW) then
                                            break
                                        else
                                            dispatch9 = 552
                                        end
                                    end
                                end

                                if dispatchExit8 then
                                    break
                                end
                            end

                            dispatch = 554
                        end
                    elseif dispatch < 556 then
                        if dispatch < 555 then
                            rot = v1.rot
                            table.clear(rot)

                            v15 = v1.bones
                            v12 = v1.phase
                            v20 = math.cos(6.283185307179586 * v12)
                            v21 = math.sin(6.283185307179586 * v12)
                            v22 = v1.out.L.pos
                            v23 = v1.out.R.pos
                            dispatch = if not v22 then 557 else 555
                        else
                            dispatch = if not v23 then 557 else 556
                        end
                    elseif dispatch < 557 then
                        v11 = (v22 - v23):Dot(v9)
                        v26 = math.abs(v11)
                        v28 = v1.armSpan or 0.3
                        v1.armSpan = math.max(v26, v28 + ((math.abs(v11)) - v28) * (1 - math.exp(-1.5 * v2)), 0.3)
                        v26 = v1.armC or 0
                        v1.armC = v26
                            + (v11 / v1.armSpan - v26) * (1 - math.exp(-25 * v2))
                        v20 = v1.armC
                        dispatch = 557
                    else
                        v9 = v1.moving
                        dispatch = if not v9 then 559 else 558
                    end
                elseif dispatch < 562 then
                    if dispatch < 560 then
                        if dispatch < 559 then
                            v9 = v1.feet.L.q
                            dispatch = 559
                        else
                            dispatch = if not v9 then 561 else 560
                        end
                    elseif dispatch < 561 then
                        v57 = math.cos(6.283185307179586 * (v9 - (v5.beta - 0.5) * 0.5))
                        v25 = v1.armC or v57
                        v28 = math.clamp((v1.speed - 0.5) / 1.5, 0, 1)
                        v26 = v28 * v28 * (3 - v28 * 2)
                        v20 = v25 + (v57 - v25) * v26
                        dispatch = 561
                    else
                        v9 = v1.locoW * math.clamp(v1.speed / u91.WalkSpeed, 0, 1.3)
                        v5 = v1.runW
                        v25 = 1 - v1.locoW
                        v26 = math.sin(v1.t * 6.283185307179586 / 3.6)
                        v27 = math.sin(v1.t * 6.283185307179586 / 9)
                        v28 = 1 - v1.airW
                        v29 = -v4.Z * v28
                        v30 = v4.X * v28
                        v31 = math.max(v29, 0)
                        v32 = math.min(v29, 0)
                        v33 = v1.lean
                        v33.v = v33.v + -16 * v31
                        v33 = v1.surge
                        v33.v = v33.v + (0.3 * v32 - 0.15 * v31)
                        v33 = v1.armLag
                        v33.v = v33.v - 16 * v29
                        v33 = v1.bank
                        v33.v = v33.v + 10 * v30
                        v32 = 15 * (v1.brakeW or 0) * v28
                        v31 = (v1.squat or 0) * v28
                        v30 = (v1.duck or 0) * v28
                        v29 = v31 * v1.locoW
                        v4 = math.max((1.25 + -0.55 * v1.locoW) * v31, v30 * 0.75)
                        v34 = false
                        dispatch = if not (0.6 < (v1.model:GetAttribute("IKCrouch") or 0)) then 573 else 562
                    end
                elseif dispatch < 564 then
                    if dispatch < 563 then
                        v34 = not v1.moving
                        dispatch = if not v34 then 573 else 563
                    else
                        v34 = v79
                        dispatch = if not v34 then 573 else 564
                    end
                elseif dispatch < 565 then
                    v34 = false
                    dispatch = if not (v1.locoW < 0.5) then 573 else 565
                elseif dispatch < 566 then
                    v34 = not v1.holding
                    dispatch = if not v34 then 573 else 566
                else
                    v34 = not v1.item
                    dispatch = if not v34 then 573 else 567
                end
            elseif dispatch < 607 then
                if dispatch < 583 then
                    if dispatch < 575 then
                        if dispatch < 571 then
                            if dispatch < 569 then
                                if dispatch < 568 then
                                    v34 = not v1.hatch
                                    dispatch = if not v34 then 573 else 568
                                else
                                    v34 = not v1.seated
                                    dispatch = if not v34 then 573 else 569
                                end
                            elseif dispatch < 570 then
                                v34 = false
                                dispatch = if not ((v1.caution or 0) < 0.3) then 573 else 570
                            else
                                dispatch = if (math.max(v1.bal.L, v1.bal.R)) < 0.1 then
                                    572
                                else
                                    571
                            end
                        elseif dispatch < 573 then
                            v34 = not (dispatch < 572)
                            dispatch = 573
                        else
                            dispatch = if dispatch < 574 then
                                if not v34 then 581 else 574
                            else
                                if not ((v1.kneelT or 0) <= 0) then 581 else 575
                        end
                    elseif dispatch < 579 then
                        if dispatch < 577 then
                            if dispatch < 576 then
                                v36 = v1.out.L.pos
                                v37 = v1.out.R.pos
                                dispatch = if not v36 then 579 else 576
                            else
                                dispatch = if not v37 then 579 else 577
                            end
                        elseif dispatch < 578 then
                            v39 = v36.Z
                            dispatch = if not (v37.Z + 0.1 < v39) then 579 else 578
                        else
                            v38 = "L"
                            dispatch = 580
                        end
                    elseif dispatch < 581 then
                        if dispatch < 580 then
                            v38 = "R"
                            dispatch = 580
                        else
                            v1.kneelSide = v38
                            dispatch = 581
                        end
                    elseif dispatch < 582 then
                        v38 = v1.kneelT or 0
                        dispatch = if not v34 then 583 else 582
                    else
                        v39 = v2 / 0.45
                        dispatch = if v39 then 584 else 583
                    end
                elseif dispatch < 594 then
                    if dispatch < 587 then
                        if dispatch < 585 then
                            if dispatch < 584 then
                                v39 = -v2 / 0.3
                                dispatch = 584
                            else
                                v1.kneelT = math.clamp(v38 + v39, 0, 1)
                                v34 = math.clamp((v1.kneelT - 0) / 1, 0, 1)
                                v33 = v34 * v34 * (3 - v34 * 2) * v28
                                v1.kneelW = v33
                                v36 = false
                                dispatch = if not (v33 > 0) then 586 else 585
                            end
                        elseif dispatch < 586 then
                            v36 = v1.stance.legs[v1.kneelSide]
                            dispatch = 586
                        else
                            dispatch = if not v36 then 588 else 587
                        end
                    elseif dispatch < 592 then
                        if dispatch < 588 then
                            v37 = v4
                            v4 = v37
                                + (v36.thigh.P.Y - v1.floorY
                                    - (v1.stance.KNEEL_KNEE + v36.l1 * 0.96)
                                    - v37)
                                    * v33
                            dispatch = 588
                        else
                            v34 = math.max(v30 - v4, 0)
                            v38 = (14 + 20 * v1.locoW) * v31
                            v36 = v38 + (14 - v38) * v33
                                + math.deg((math.acos((math.clamp(1 - v34 / v1.rig.HeadLever, 0.5, 1)))))
                            v34 = 0
                            v37 = v1.stance.feet
                            v38 = nil
                            v39 = nil
                            local dispatchExit10 = nil

                            for i30, i31 in v37, v38, v39 do
                                local dispatch11 = 589

                                while true do
                                    if not (dispatch11 < 590) then
                                        v34 = v34
                                            + math.deg((math.atan2(v42.Z, v42.Y))) / 2
                                        break
                                    end

                                    v42 = i31.n

                                    if not v42 then
                                        break
                                    else
                                        dispatch11 = 590
                                    end
                                end

                                if dispatchExit10 then
                                    break
                                end
                            end

                            dispatch = 592
                        end
                    elseif dispatch < 593 then
                        dispatch = if not (v34 > 0) then 594 else 593
                    else
                        v37 = -0.45 * v34 * (0.4 + 0.6 * v9)
                        dispatch = if v37 then 595 else 594
                    end
                elseif dispatch < 602 then
                    if dispatch < 600 then
                        if dispatch < 595 then
                            v37 = -0.2 * v34 * (0.3 + 0.7 * v9)
                            dispatch = 595
                        else
                            v39 = v1.slopeLean or 0
                            v1.slopeLean = v39
                                + ((math.clamp(v37 * v28, -16, 16)) - v39)
                                    * (1 - math.exp(-4 * v2))
                            v39 = v1.lean
                            v39.v = v39.v
                                + (28.523156719148243
                                    * (-(2 + 14 * v5) * v9 * v28 * v8.Lean
                                        - 14 * (v1.driveW or 0) * v28
                                        + v32
                                        + v1.slopeLean
                                        - v39.x)
                                    - 6.408849013323178 * v39.v)
                                    * v2
                            v39.x = v39.x + v39.v * v2
                            v37 = 42 * math.tanh(v39.x / 42)
                            v39 = v1.bank
                            v39.v = v39.v
                                + (88.82643960980423 * (v6 * v1.speed * 0.35 * v28 - v39.x)
                                    - 14.137166941154069 * v39.v)
                                    * v2
                            v39.x = v39.x + v39.v * v2
                            v34 = 18 * math.tanh(v39.x / 18)
                            v32 = (v1.caution or 0) * v28
                            v38 = v1.edgeSide or 0
                            v39 = ((math.sin(v1.t * 2.3))
                                + math.sin(v1.t * 3.7 + 1) * 0.6)
                                * 2.5
                                * v32
                            v41 = v1.resist or 0
                            v1.resist = v41
                                + (((v1.model:GetAttribute("IKEdgeResist")) or 0) * v28 - v41)
                                    * (1 - math.exp(-8 * v2))
                            v39 = v1.resist
                            v40 = (v1.carryBend or 0) * v28
                            v41 = (v1.carryLean or 0) * v28
                            v42 = v1:headShake(v2, v32, v39)
                            v45 = v1.armLag
                            v45.v = v45.v
                                + (66.71852575136406 * (0 - v45.x) - 7.351326809400116 * v45.v)
                                    * v2
                            v45.x = v45.x + v45.v * v2
                            v43 = 40 * math.tanh(v45.x / 40)
                            v47 = v1.surge
                            v47.v = v47.v
                                + (77.37769850454056 * (0 - v47.x) - 11.435397259066848 * v47.v)
                                    * v2
                            v47.x = v47.x + v47.v * v2
                            v44 = 0.45 * math.tanh(v47.x / 0.45)
                            v45 = (5 + 4 * v5) * v9
                            v47 = (1.5 - 0.5 * v5) * v9 * v8.HipRoll
                            v48 = -v45 * v20 * v8.HipTwist
                            v49 = v1.bal.L
                            v50 = v1.bal.R
                            v51 = v49 - v50
                            v52 = math.max(v49, v50)
                            v50 = false
                            v53 = v1.stance.feet
                            v54 = nil
                            v55 = nil
                            local dispatchExit11 = nil

                            for i32, i33 in v53, v54, v55 do
                                local dispatch12 = 596

                                while true do
                                    if not (dispatch12 < 597) then
                                        if not (dispatch12 < 598) then
                                            v50 = true
                                            break
                                        end

                                        if not (0.3 < (i33.tip or 0)) then
                                            break
                                        else
                                            dispatch12 = 598
                                        end
                                    elseif i33.hang ~= "toe" then
                                        break
                                    else
                                        dispatch12 = 597
                                    end
                                end

                                if dispatchExit11 then
                                    break
                                end
                            end

                            dispatch = 600
                        end
                    elseif dispatch < 601 then
                        v54 = v1.peek or 0
                        dispatch = if not v50 then 602 else 601
                    else
                        v55 = 1
                        dispatch = 603
                    end
                elseif dispatch < 604 then
                    if dispatch < 603 then
                        v55 = 0
                        dispatch = 603
                    else
                        v1.peek = v54 + (v55 - v54) * (1 - math.exp(-2.5 * v2))
                        v50 = v1.peek
                        v49 = math.sin(v1.t * 6.283185307179586 * 0.7) * 1.5 * v52
                        v53 = -v47 * v21 + v27 * 1.2 * v25 + 3 * v51
                        v47 = v45 * v20 * 1.25 * v8.ShoulderTwist * (1 - 0.5 * v5)
                        v45 = v1.legYaw / 0.017453292519943295
                        v54 = v1.airW
                        v55 = 1 - v17
                        v59 = 5 * v18
                        v61 = 1 - v18
                        v63 = 14 + 6 * v19
                        v56 = v54 * (v59 - v61 * (v63 + (8 + 4 * v19 - v63) * v55))
                        v58 = v54 * (3 * v18 - (1 - v18) * (v17 * 8 + v55 * 5))
                        v60 = v54 * (1 - v18) * v19
                        dispatch = if v1.lead ~= "L" then 605 else 604
                    end
                elseif dispatch < 605 then
                    v61 = 9
                    dispatch = 606
                elseif dispatch < 606 then
                    v61 = -9
                    dispatch = 606
                else
                    v59 = v60 * v61
                    v60 = v1.crouch * (1 - v54)
                    v61 = math.clamp((-v37 - 6) / 14, 0, 1)
                    v62 = v1.braceT or (1 / 0)
                    dispatch = if not (v62 < 2) then 608 else 607
                end
            elseif dispatch < 659 then
                if dispatch < 615 then
                    if dispatch < 611 then
                        if dispatch < 609 then
                            if dispatch < 608 then
                                v66 = v1.braceK or 0
                                v69 = math.clamp((v62 - 0) / 0.22, 0, 1)
                                v65 = v66 * (v69 * v69 * (3 - v69 * 2))
                                v69 = math.clamp((v62 - 0.5) / 0.75, 0, 1)
                                v63 = v65 * (1 - v69 * v69 * (3 - v69 * 2)) * v28
                                dispatch = if v63 then 609 else 608
                            else
                                v63 = 0
                                dispatch = 609
                            end
                        elseif dispatch < 610 then
                            v64 = v1.landT or (1 / 0)
                            v65 = (v1.landK or 0) * (1 - v54)
                            v66 = 0
                            v67 = 0
                            dispatch = if not (v64 < 2) then 611 else 610
                        else
                            v62 = math.clamp((v64 - 0) / 0.09, 0, 1)
                            v66 = v65 * (v62 * v62 * (3 - v62 * 2))
                                * math.exp(-v64 / 0.45)
                            v69 = math.max(v64 - 0.1, 0)
                            v70 = v65 * (v1.landSide or 1)
                                * math.sin(11.309733552923255 * v69)
                                * math.exp(-v69 / 0.5)
                            v72 = math.clamp((v64 - 0.05) / 0.09999999999999999, 0, 1)
                            v67 = v70 * (v72 * v72 * (3 - v72 * 2))
                            dispatch = 611
                        end
                    elseif dispatch < 613 then
                        if dispatch < 612 then
                            dispatch = if not v1.rootBone then 613 else 612
                        else
                            rot[v1.rootBone] = (CFrame.fromEulerAnglesYXZ((v37 + v56 - 36 * v60 - v66 * 60 - 34 * v63 - 9 * v50 - v36 - 6 * v32 + 14 * v39 + v41 - 52 * v40) * 0.017453292519943295, v7 * v28, (v34 * 0.6 + v38 * 4 * v32 + v49) * 0.017453292519943295))
                            dispatch = 613
                        end
                    elseif dispatch < 614 then
                        rot[v15.pelvis] = (CFrame.fromEulerAnglesYXZ((-2 * v9 - v66 * 6) * 0.017453292519943295, (v48 + v45) * 0.017453292519943295, (v53 + v67 * 3) * 0.017453292519943295))
                        rot[v15.spine1] = (CFrame.fromEulerAnglesYXZ((v26 * 0.6 * v25 + v58 * 0.3 - 5 * v60 - v66 * 9) * 0.017453292519943295, (v47 * 0.35 - v45 * 0.35) * 0.017453292519943295, (-v53 * 0.4 - 2 * v51 - v67 * 2) * 0.017453292519943295))
                        rot[v15.spine2] = (CFrame.fromEulerAnglesYXZ((v26 * 0.6 * v25 + v58 * 0.3 - 5 * v60 - v66 * 10) * 0.017453292519943295, (v47 * 0.3 - v45 * 0.35) * 0.017453292519943295, (-v53 * 0.3 - 2 * v51 + v49 * 0.5 - v67 * 3) * 0.017453292519943295))
                        rot[v15.chest] = (CFrame.fromEulerAnglesYXZ((v26 * -1 * v25 - 2 * v5 * v9 + v58 * 0.4 - 12 * v60 - 13 * v66) * 0.017453292519943295, (v47 * 0.35 - v45 * 0.3 + v59) * 0.017453292519943295, (-v53 * 0.2 - 1.5 * v51 + v49 - v67 * 4) * 0.017453292519943295))
                        v65 = v48 + v47
                        v64 = math.cos(12.566370614359172 * (v12 - 0.08))
                        dispatch = if not (v64 >= 0) then 615 else 614
                    else
                        v69 = 1
                        dispatch = 616
                    end
                elseif dispatch < 619 then
                    if dispatch < 617 then
                        if dispatch < 616 then
                            v69 = -1
                            dispatch = 616
                        else
                            v64 = v69 * (math.abs(v64)) ^ (1 + -0.4 * v5)
                            v53 = math.cos(12.566370614359172 * (v12 - 0.12)) * 2.2 * v9
                                * v8.Nod
                            v45 = -(v56 + v58) * 0.5 + 27 * v66 + 10.799999999999999 * v60
                            rot[v15.neck] = (CFrame.fromEulerAnglesYXZ((-v37 * 0.45 + v53 * 0.4 + v66 * 9 + v45 * 0.45 + v36 * 0.35 - math.min(v30, 1) * 14) * 0.017453292519943295, -v65 * 0.45 * 0.017453292519943295 - v7 * 0.25 - v59 * 0.4 * 0.017453292519943295, (-v34 * 0.25 + v67 * 4) * 0.017453292519943295))
                            rot[v15.head] = (CFrame.fromEulerAnglesYXZ((-v37 * 0.45 + 2 * v9 + v53 * 0.6 - v52 * 9 - 14 * v50 - 8 * v60 + v66 * 8 + v45 * 0.55 - 16 * v32) * 0.017453292519943295, -v65 * 0.55 * 0.017453292519943295 - v7 * 0.35 - v59 * 0.5 * 0.017453292519943295 - v38 * 18 * v32 * 0.017453292519943295, (-v34 * 0.2 + v67 * 3 - v49 * 0.6) * 0.017453292519943295))
                            v69, v70 = v1:lookTarget(v35, v2, v6)
                            v65 = v1.look
                            dispatch = if v65 then 618 else 617
                        end
                    elseif dispatch < 618 then
                        v65 = {y = 0, p = 0, vy = 0, vp = 0}
                        dispatch = 618
                    else
                        v1.look = v65
                        v59 = 1 - math.exp(-7 * v2)
                        v72 = v65.vy
                        v65.vy = v72 + ((v69 - v65.y) * 7 - v72) * v59
                        v72 = v65.vp
                        v65.vp = v72 + ((v70 - v65.p) * 7 - v72) * v59
                        v65.y = v65.y + v65.vy * v2
                        v65.p = v65.p + v65.vp * v2
                        v70 = (1 - 0.6 * v54) * (1 - math.min(v66, 1) * 0.5)
                        v71 = v65.y * v70
                        v72 = v65.p * v70
                        dispatch = if not (v72 > 0) then 620 else 619
                    end
                elseif dispatch < 621 then
                    v70 = if dispatch < 620 then 0.3 else 0.5
                    dispatch = 621
                elseif dispatch < 657 then
                    rot[v15.chest] = rot[v15.chest]
                        * CFrame.fromEulerAnglesYXZ(v72 * 0.1, v71 * 0.15, 0)
                    rot[v15.neck] = rot[v15.neck]
                        * CFrame.fromEulerAnglesYXZ(v72 * (0.9 - v70), v71 * 0.35, 0)
                    rot[v15.head] = rot[v15.head]
                        * CFrame.fromEulerAnglesYXZ(v72 * v70, v71 * 0.5 + v42, 0)
                    rot[v15.neck] = rot[v15.neck] * CFrame.fromEulerAnglesYXZ(0, v42 * 0.5, 0)
                    v58 = (20 + 26 * v5) * math.min(v9, 1) * (1 - 0.7 * v32)
                        * (1 - 0.35 * v29)
                        * v8.ArmSwing
                    v69 = v1.arms
                    v70 = nil
                    v71 = nil
                    local dispatchExit12 = nil

                    for i34, i35 in v69, v70, v71 do
                        local dispatch13 = 622

                        while true do
                            if dispatch13 < 639 then
                                if dispatch13 < 630 then
                                    if dispatch13 < 626 then
                                        if dispatch13 < 624 then
                                            if dispatch13 < 623 then
                                                dispatch13 = if i34 ~= "L" then 624 else 623
                                            else
                                                v56 = 1
                                                dispatch13 = 625
                                            end
                                        elseif dispatch13 < 625 then
                                            v56 = -1
                                            dispatch13 = 625
                                        else
                                            dispatch13 = if i34 ~= "L" then 627 else 626
                                        end
                                    elseif dispatch13 < 628 then
                                        v53 = if dispatch13 < 627 then -1 else 1
                                        dispatch13 = 628
                                    elseif dispatch13 < 629 then
                                        dispatch13 = if i34 == "L" then 630 else 629
                                    else
                                        v74 = false
                                        dispatch13 = 631
                                    end
                                elseif dispatch13 < 634 then
                                    if dispatch13 < 632 then
                                        if dispatch13 < 631 then
                                            v74 = true
                                            dispatch13 = 631
                                        else
                                            dispatch13 = if v1.lead == "L" then 633 else 632
                                        end
                                    else
                                        v75 = not (dispatch13 < 633)
                                        dispatch13 = 634
                                    end
                                elseif dispatch13 < 636 then
                                    if dispatch13 < 635 then
                                        dispatch13 = if v74 ~= v75 then 636 else 635
                                    else
                                        v50 = false
                                        dispatch13 = 637
                                    end
                                elseif dispatch13 < 637 then
                                    v50 = true
                                    dispatch13 = 637
                                elseif dispatch13 < 638 then
                                    v74 = v18 * 85 + v17 * 15
                                    dispatch13 = if not v50 then 639 else 638
                                else
                                    v76 = 40
                                    dispatch13 = 640
                                end
                            elseif dispatch13 < 647 then
                                if dispatch13 < 643 then
                                    if dispatch13 < 641 then
                                        if dispatch13 < 640 then
                                            v76 = -30
                                            dispatch13 = 640
                                        else
                                            v45 = v74 + v19 * v76
                                            dispatch13 = if i34 ~= "L" then 642 else 641
                                        end
                                    else
                                        v74 = if dispatch13 < 642 then 1 else -1
                                        dispatch13 = 643
                                    end
                                elseif dispatch13 < 645 then
                                    if dispatch13 < 644 then
                                        v50 = v67 * v74
                                        v87 = v53 * v58 * v20
                                        dispatch13 = if not (v53 * v20 < 0) then 645 else 644
                                    else
                                        v88 = 1 + 1 * v5
                                        dispatch13 = if v88 then 646 else 645
                                    end
                                elseif dispatch13 < 646 then
                                    v88 = 1 - 0.15 * v5
                                    dispatch13 = 646
                                else
                                    v74 = v87 * v88 * (1 - v54) - 0.8 * v37 * (1 - v54) + v43
                                        + v54 * v45
                                        + v52 * 8
                                        - 65 * v60
                                        + 15 * v61
                                        + v66 * 22
                                        + 12 * v63
                                        + 14 * (v1.brakeW or 0) * v28
                                        + 12 * v31
                                    v82 = v1.t * 8
                                    dispatch13 = if i34 ~= "L" then 648 else 647
                                end
                            elseif dispatch13 < 651 then
                                if dispatch13 < 649 then
                                    v83 = if dispatch13 < 648 then 0 else 3.141592653589793
                                    dispatch13 = 649
                                elseif dispatch13 < 650 then
                                    v42 = v74 + v39 * (35 * math.sin(v82 + v83) + 20)
                                    v45 = (math.max(0, v42)) / math.max(v58, 0.001)
                                    v75 = v1.rig.ArmDown - v8.ArmsOut - 4 * v25
                                        - 4 * v5 * v9
                                        - v54 * (35 + 15 * v55)
                                        - v52 * 14
                                        - v61 * 22
                                        - 12 * v60
                                        - 38 * v66
                                        - 18 * v50
                                        - 48 * v32
                                    dispatch13 = if i34 ~= "L" then 651 else 650
                                else
                                    v78 = 1
                                    dispatch13 = 652
                                end
                            elseif dispatch13 < 653 then
                                if dispatch13 < 652 then
                                    v78 = -1
                                    dispatch13 = 652
                                else
                                    v41 = v75 - v78 * v49 * 3 - 35 * v39
                                    rot[i35.upper] = (CFrame.fromEulerAnglesYXZ(0, -(v48 + v47) * v5 * v9 * 0.017453292519943295, 0))
                                        * CFrame.fromEulerAnglesYXZ((v42 + 4 * v9) * 0.017453292519943295, 0, 0)
                                        * CFrame.fromEulerAnglesYXZ(0, 0, v56 * v41 * 0.017453292519943295)
                                    v50 = 12
                                        + ((v45 * 14 + 10) * v9 * (1 - v5) * v8.ElbowBend
                                            + (44 + 28 * v53 * v20) * v5 * v9)
                                            * (1 - v54)
                                        + 30 * v54
                                        + 35 * v60
                                        + 28 * v66
                                        + 25 * v31
                                        + 15 * v29
                                        + 20 * v32
                                    dispatch13 = if not i35.shoulder then 654 else 653
                                end
                            elseif dispatch13 < 654 then
                                rot[i35.shoulder] = (CFrame.fromEulerAnglesYXZ(0, -v56 * 7 * v66 * 0.017453292519943295, v56 * 6 * v66 * 0.017453292519943295))
                                dispatch13 = 654
                            else
                                if not (dispatch13 < 655) then
                                    rot[i35.hand] = (CFrame.fromEulerAnglesYXZ(0, 0, v56 * 6 * 0.017453292519943295))
                                    break
                                end

                                rot[i35.fore] = (CFrame.fromEulerAnglesYXZ(0, -v56 * v50 * 0.017453292519943295, 0))

                                if not i35.hand then
                                    break
                                else
                                    dispatch13 = 655
                                end
                            end
                        end

                        if dispatchExit12 then
                            break
                        end
                    end

                    dispatch = 657
                elseif dispatch < 658 then
                    v69 = v1.land
                    v69.v = v69.v
                        + (35.62927188793258 * (0 - v69.x) - 7.162831250184728 * v69.v) * v2
                    v69.x = v69.x + v69.v * v2
                    v67 = v69.x
                    v61 = ((0.03 - 0.07 * v64) * v9 * (1 - v5)
                        + (-0.02 - math.cos(12.566370614359172 * (v12 - 0.1)) * 0.12) * v5 * v9)
                        * v8.Bounce
                        * (1 - 0.6 * v29)
                    v64 = -0.05 * v21 * v9 * (1 - v5) * v8.HipSway + 0.03 * v27 * v25
                        + 0.28 * v51
                    v58 = 0
                    dispatch = if not v22 then 660 else 658
                else
                    dispatch = if not v23 then 660 else 659
                end
            elseif dispatch < 667 then
                if dispatch < 663 then
                    if dispatch < 661 then
                        if dispatch < 660 then
                            v58 = (math.clamp((v22.Z - v1.restZ.L + (v23.Z - v1.restZ.R)) * 0.5, -0.45, 0.45))
                                * (1 - v1.locoW)
                                * v28
                                * (1 - v63)
                            dispatch = 660
                        else
                            v70 = v1.overZ or 0
                            v1.overZ = v70 + (v58 - v70) * (1 - math.exp(-6 * v2))
                            v69 = v1.pose
                            dispatch = if v69 then 662 else 661
                        end
                    elseif dispatch < 662 then
                        v69 = {}
                        dispatch = 662
                    else
                        v1.pose = v69
                        v1.pose.rot = rot
                        v1.pose.moves = v1:eyesUpdate(v2)
                        v1.pose.kneeKeep = 0.975
                            + 0.019000000000000017
                                * (math.clamp(v9, 0, 1) * v28 * (1 - v60) * (1 - v32))
                        v1.pose.hipRise = math.clamp(v9, 0, 1) * 0.15 * v28 * (1 - v5)
                            * (1 - v60)
                            * (1 - v32)
                            * (1 - v31)
                        v69 = v1.pose
                        v72 = v61 + math.clamp(v67, -1.5, 0.3) - 0.85 * v60 * (1 - 0.35 * v5)
                            + 0.12 * v18 * v54
                            - 0.25 * v63
                            - 0.18 * (v1.brakeW or 0) * v28
                            - v4
                            - 0.22 * v32
                            - 0.12 * v39
                            - 1.25 * v40
                        v75 = v44 + 0.3 * v60 + math.min(v66, 1) * 0.6 - 0.32 * v63
                            + v1.overZ
                        v77 = (0.22 + 0.12999999999999998 * v1.locoW) * v31
                        v69.offset = new(v64, v72, v75 + (v77 + (0.3 - v77) * v33) + 0.35 * v40)
                        dispatch = if not v1.idle then 714 else 663
                    end
                elseif dispatch < 665 then
                    if dispatch < 664 then
                        v67 = not v1.moving
                        dispatch = if not v67 then 678 else 664
                    else
                        v67 = v79
                        dispatch = if not v67 then 678 else 665
                    end
                elseif dispatch < 666 then
                    v67 = false
                    dispatch = if not (v1.airW < 0.05) then 678 else 666
                else
                    v67 = false
                    dispatch = if not (v1.locoW < 0.1) then 678 else 667
                end
            elseif dispatch < 671 then
                if dispatch < 669 then
                    if dispatch < 668 then
                        v67 = false
                        dispatch = if not ((math.max(v1.rest.L.w, v1.rest.R.w))
                            < 0.05) then
                            678
                        else
                            668
                    else
                        v67 = false
                        dispatch = if not ((math.max(v1.bal.L, v1.bal.R)) < 0.1) then
                            678
                        else
                            669
                    end
                elseif dispatch < 670 then
                    v67 = false
                    dispatch = if not (1.2 < (v1.landT or (1 / 0))) then 678 else 670
                else
                    v67 = false
                    dispatch = if not (v1.crouch < 0.05) then 678 else 671
                end
            elseif dispatch < 673 then
                if dispatch < 672 then
                    v67 = false
                    dispatch = if not ((v1.peek or 0) < 0.1) then 678 else 672
                else
                    v67 = false
                    dispatch = if not ((v1.squat or 0) < 0.1) then 678 else 673
                end
            elseif dispatch < 674 then
                v67 = false
                dispatch = if not ((v1.duck or 0) < 0.05) then 678 else 674
            elseif dispatch < 675 then
                v67 = not v1.holding
                dispatch = if not v67 then 678 else 675
            else
                v67 = not v1.item
                dispatch = if not v67 then 678 else 676
            end
        elseif dispatch < 893 then
            if dispatch < 814 then
                if dispatch < 709 then
                    if dispatch < 692 then
                        if dispatch < 684 then
                            if dispatch < 680 then
                                if dispatch < 678 then
                                    if dispatch < 677 then
                                        v67 = not v1.hatch
                                        dispatch = if not v67 then 678 else 677
                                    else
                                        v67 = not v1.seated
                                        dispatch = 678
                                    end
                                elseif dispatch < 679 then
                                    v66 = v1.isLocal
                                    dispatch = if not v66 then 680 else 679
                                else
                                    v66 = v1.model:GetAttribute("IKIntent")
                                    dispatch = 680
                                end
                            elseif dispatch < 682 then
                                if dispatch < 681 then
                                    v64 = v1.moving
                                    dispatch = if v64 then 689 else 681
                                else
                                    v64 = not v79
                                    dispatch = if v64 then 689 else 682
                                end
                            elseif dispatch < 683 then
                                v64 = v1.holding
                                dispatch = if v64 then 689 else 683
                            else
                                v64 = v1.item
                                dispatch = if v64 then 689 else 684
                            end
                        elseif dispatch < 688 then
                            if dispatch < 686 then
                                if dispatch < 685 then
                                    v64 = v1.hatch
                                    dispatch = if v64 then 689 else 685
                                else
                                    v64 = false
                                    dispatch = if typeof(v66) ~= "Vector3" then 689 else 686
                                end
                            elseif dispatch < 687 then
                                dispatch = if 0.01 < v66.Magnitude then 688 else 687
                            else
                                v64 = false
                                dispatch = 689
                            end
                        elseif dispatch < 690 then
                            if dispatch < 689 then
                                v64 = true
                                dispatch = 689
                            else
                                v1.idle.isLocal = v1.isLocal
                                dispatch = if not v1.isLocal then 691 else 690
                            end
                        elseif dispatch < 691 then
                            v1:wakeCheck(v1.idle.cur)

                            dispatch = 691
                        else
                            v66 = v1.isLocal
                            dispatch = if not v66 then 693 else 692
                        end
                    elseif dispatch < 700 then
                        if dispatch < 696 then
                            if dispatch < 694 then
                                if dispatch < 693 then
                                    v66 = v1.model:GetAttribute("IKTestIdleAt")
                                    dispatch = 693
                                else
                                    v69 = v1.idle
                                    dispatch = if type(v66) ~= "number" then 695 else 694
                                end
                            elseif dispatch < 695 then
                                v70 = v66
                                dispatch = if v70 then 696 else 695
                            else
                                v70 = nil
                                dispatch = 696
                            end
                        elseif dispatch < 698 then
                            if dispatch < 697 then
                                v69.holdAt = v70
                                v66 = v1.isLocal
                                dispatch = if not v66 then 698 else 697
                            else
                                v66 = v1.model:GetAttribute("IKTestIdle")
                                dispatch = 698
                            end
                        elseif dispatch < 699 then
                            dispatch = if typeof(v66) ~= "string" then 700 else 699
                        else
                            v1.model:SetAttribute("IKTestIdle", nil)

                            v1.idle.force = v66
                            dispatch = 700
                        end
                    elseif dispatch < 704 then
                        if dispatch < 702 then
                            dispatch = if dispatch < 701 then
                                if not v1.isLocal then 703 else 701
                            else
                                if not v1.model:GetAttribute("IKTestFret") then 703 else 702
                        elseif dispatch < 703 then
                            v1.model:SetAttribute("IKTestFret", nil)

                            v1.idle.bored = v1.idle.nextFret
                            dispatch = 703
                        else
                            v66 = v1.model:GetAttribute("IKTired")
                            v69 = v1.idle
                            v71 = v1.idle.tired or 0
                            dispatch = if type(v66) ~= "number" then 705 else 704
                        end
                    elseif dispatch < 706 then
                        if dispatch < 705 then
                            v72 = v66
                            dispatch = if v72 then 706 else 705
                        else
                            v72 = 0
                            dispatch = 706
                        end
                    elseif dispatch < 707 then
                        v69.tired = v71 + (v72 - v71) * (1 - math.exp(-2.5 * v2))
                        v1.idle:step(v2, v67, v64, v1.isLocal)
                        v1.idle:applyBody(v1, rot)

                        dispatch = if not v1.isLocal then 714 else 707
                    elseif dispatch < 708 then
                        v1:fretTurn(v35)

                        v67 = math.floor(v1.idle.meter * 20 + 0.5) / 20
                        dispatch = if v1.model:GetAttribute("IKFrustration") == v67 then 709 else 708
                    else
                        v1.model:SetAttribute("IKFrustration", v67)

                        dispatch = 709
                    end
                elseif dispatch < 797 then
                    if dispatch < 723 then
                        if dispatch < 713 then
                            if dispatch < 711 then
                                if dispatch < 710 then
                                    dispatch = if not v1.idle.cur then 711 else 710
                                else
                                    v67 = v1.idle.cur.name
                                    dispatch = if v67 then 712 else 711
                                end
                            elseif dispatch < 712 then
                                v67 = nil
                                dispatch = 712
                            else
                                dispatch = if v1.model:GetAttribute("IKIdle") == v67 then 714 else 713
                            end
                        elseif dispatch < 721 then
                            if dispatch < 714 then
                                v1.model:SetAttribute("IKIdle", v67)

                                dispatch = 714
                            else
                                v63 = v1.follow
                                v61 = (1 + v5 * v9) * (1 - 0.45 * v1.airW)
                                v69 = rot
                                v70 = nil
                                v71 = nil
                                local dispatchExit13 = nil

                                for i36, i37 in v69, v70, v71 do
                                    local dispatch14 = 715

                                    while true do
                                        if dispatch14 < 717 then
                                            if dispatch14 < 716 then
                                                v60 = v1.rig.followByName[i36.name]

                                                if not v60 then
                                                    break
                                                else
                                                    dispatch14 = 716
                                                end
                                            else
                                                v58 = v63[i36]
                                                dispatch14 = if not v58 then 718 else 717
                                            end
                                        elseif dispatch14 < 718 then
                                            v77 = 1 - (math.exp(-v60 * v61 * v2))
                                            v74 = v58:Lerp(i37, v77)
                                            dispatch14 = if v74 then 719 else 718
                                        else
                                            if not (dispatch14 < 719) then
                                                v58 = v74
                                                v63[i36] = v58
                                                rot[i36] = v58
                                                break
                                            end

                                            v74 = i37
                                            dispatch14 = 719
                                        end
                                    end

                                    if dispatchExit13 then
                                        break
                                    end
                                end

                                dispatch = 721
                            end
                        elseif dispatch < 722 then
                            v63 = v1.armsOut
                            v61 = v79
                            dispatch = if not v61 then 725 else 722
                        else
                            v61 = false
                            dispatch = if not (v1.airW < 0.2) then 725 else 723
                        end
                    elseif dispatch < 727 then
                        if dispatch < 725 then
                            if dispatch < 724 then
                                v61 = false
                                dispatch = if not (v1.speed < u91.WalkSpeed * 1.25) then 725 else 724
                            else
                                v61 = not v1.holding
                                dispatch = 725
                            end
                        elseif dispatch < 726 then
                            v1.restClock = (v1.restClock or 0) - v2
                            dispatch = if not (v1.restClock <= 0) then 743 else 726
                        else
                            v1.restClock = 0.1
                            dispatch = if not v61 then 728 else 727
                        end
                    elseif dispatch < 729 then
                        if dispatch < 728 then
                            v54 = v1:findFrontRest(v35)
                            dispatch = if v54 then 729 else 728
                        else
                            v54 = nil
                            dispatch = 729
                        end
                    elseif dispatch < 743 then
                        v69 = v1.rest
                        v70 = nil
                        v71 = nil
                        local dispatchExit14 = nil

                        for i38, i39 in v69, v70, v71 do
                            local dispatch15 = 730

                            while true do
                                if dispatch15 < 736 then
                                    if dispatch15 < 733 then
                                        if dispatch15 < 731 then
                                            v52 = nil
                                            dispatch15 = if not v54 then 732 else 731
                                        elseif dispatch15 < 732 then
                                            v52 = v54[i38]
                                            dispatch15 = 734
                                        else
                                            dispatch15 = if not v61 then 734 else 733
                                        end
                                    elseif dispatch15 < 734 then
                                        _, v75 = v1:findRest(v35, i38)
                                        v52 = v75
                                        dispatch15 = 734
                                    else
                                        dispatch15 = if dispatch15 < 735 then
                                            if not v52 then 739 else 735
                                        else
                                            if v54 ~= nil then 737 else 736
                                    end
                                elseif dispatch15 < 739 then
                                    if dispatch15 < 737 then
                                        v75 = false
                                    else
                                        if not (dispatch15 < 738) then
                                            i39.miss = 0
                                            i39.goal = v52
                                            i39.front = v75
                                            i39.seen = (i39.seen or 0) + 0.1
                                            break
                                        end

                                        v75 = true
                                    end

                                    dispatch15 = 738
                                elseif dispatch15 < 740 then
                                    i39.miss = (i39.miss or 0) + 0.1
                                    dispatch15 = if 0.3 <= i39.miss then 741 else 740
                                else
                                    if not (dispatch15 < 741) then
                                        i39.goal = nil
                                        i39.seen = 0
                                        break
                                    end

                                    if v61 then
                                        break
                                    else
                                        dispatch15 = 741
                                    end
                                end
                            end

                            if dispatchExit14 then
                                break
                            end
                        end

                        if not dispatchExit14 then end

                        dispatch = 743
                    elseif dispatch < 796 then
                        u6632 = 0
                        u6595 = 0
                        v71 = v1.rest
                        v72 = nil
                        v73 = nil
                        local dispatchExit15 = nil

                        for i40, i41 in v71, v72, v73 do
                            local dispatch16 = 744

                            while true do
                                if dispatch16 < 769 then
                                    if dispatch16 < 756 then
                                        if dispatch16 < 750 then
                                            if dispatch16 < 747 then
                                                if dispatch16 < 745 then
                                                    dispatch16 = if not v61 then 747 else 745
                                                elseif dispatch16 < 746 then
                                                    dispatch16 = if not (2 <= (i41.seen or 0)) then
                                                        747
                                                    else
                                                        746
                                                else
                                                    v51 = i41.goal
                                                    dispatch16 = if v51 then 748 else 747
                                                end
                                            elseif dispatch16 < 748 then
                                                v51 = nil
                                                dispatch16 = 748
                                            elseif dispatch16 < 749 then
                                                v77 = i41.w
                                                dispatch16 = if not v51 then 750 else 749
                                            else
                                                v78 = 1
                                                dispatch16 = 751
                                            end
                                        elseif dispatch16 < 753 then
                                            if dispatch16 < 751 then
                                                v78 = 0
                                                dispatch16 = 751
                                            elseif dispatch16 < 752 then
                                                dispatch16 = if not v51 then 753 else 752
                                            else
                                                v80 = 4.5
                                                dispatch16 = 754
                                            end
                                        elseif dispatch16 < 754 then
                                            v80 = 3.5
                                            dispatch16 = 754
                                        elseif dispatch16 < 755 then
                                            v83 = v78 - v77
                                            v86 = -v80 * v2
                                            i41.w = v77 + v83 * (1 - math.exp(v86))
                                            dispatch16 = if not v51 then 764 else 755
                                        else
                                            dispatch16 = if i41.cur then 757 else 756
                                        end
                                    elseif dispatch16 < 762 then
                                        if dispatch16 < 759 then
                                            if dispatch16 < 757 then
                                                v76 = {
                                                    edge = v51.edge,
                                                    topY = v51.topY,
                                                    out = v51.out,
                                                    along = v51.along,
                                                    len = v51.len,
                                                    hand = v51.hand,
                                                }
                                                i41.cur = v76
                                                dispatch16 = 764
                                            elseif dispatch16 < 758 then
                                                v49 = 1 - math.exp(-6 * v2)
                                                v48 = i41.cur
                                                v48.len = v51.len
                                                dispatch16 = if not v51.hand then 762 else 758
                                            else
                                                dispatch16 = if not v48.hand then 760 else 759
                                            end
                                        elseif dispatch16 < 760 then
                                            v76 = v48.hand:Lerp(v51.hand, v49)
                                            dispatch16 = if v76 then 761 else 760
                                        elseif dispatch16 < 761 then
                                            v76 = v51.hand
                                            dispatch16 = 761
                                        else
                                            v48.hand = v76
                                            dispatch16 = 763
                                        end
                                    elseif dispatch16 < 765 then
                                        if dispatch16 < 763 then
                                            v48.hand = nil
                                            dispatch16 = 763
                                        elseif dispatch16 < 764 then
                                            v48.edge = v48.edge:Lerp(v51.edge, v49)
                                            v48.topY = v48.topY + (v51.topY - v48.topY) * v49
                                            v48.out = v48.out:Lerp(v51.out, v49).Unit
                                            v48.along = v48.along:Lerp(v51.along, v49).Unit
                                            dispatch16 = 764
                                        else
                                            v51 = v1.stance.arms[i40]
                                            dispatch16 = if not (0.01 < i41.w) then 787 else 765
                                        end
                                    elseif dispatch16 < 767 then
                                        dispatch16 = if dispatch16 < 766 then
                                            if not i41.cur then 787 else 766
                                        else
                                            if not v51 then 787 else 767
                                    elseif dispatch16 < 768 then
                                        dispatch16 = if i40 ~= "L" then 769 else 768
                                    else
                                        v47 = -1
                                        dispatch16 = 770
                                    end
                                elseif dispatch16 < 782 then
                                    if dispatch16 < 775 then
                                        if dispatch16 < 772 then
                                            if dispatch16 < 770 then
                                                v47 = 1
                                                dispatch16 = 770
                                            elseif dispatch16 < 771 then
                                                v44 = i41.cur
                                                v43 = v63[i40]
                                                dispatch16 = if v43 then 772 else 771
                                            else
                                                v43 = {}
                                                dispatch16 = 772
                                            end
                                        elseif dispatch16 < 773 then
                                            v63[i40] = v43
                                            v43.weight = i41.w * i41.w * (3 - 2 * i41.w)
                                            v43.onWall = true
                                            v43.pole = new(v47 * 0.8, -0.2, 0.7)
                                            v40 = v35:PointToObjectSpace(v44.edge)
                                            v39 = v35:PointToObjectSpace((new(0, v44.topY, 0)) + v35.Position * Vector3.new(1, 0, 1)).Y
                                            v38 = v35:VectorToObjectSpace(v44.out)
                                            v43.target = (new(v40.X, v39 + 0.08, v40.Z))
                                                - v38 * 0.1
                                            v37 = v51.thigh.P
                                            v36 = v37.Y - (v39 + 0.09)
                                            v34 = new(v40.X - v37.X, 0, v40.Z - v37.Z).Magnitude
                                            v32 = (math.sqrt(v36 * v36 + v34 * v34))
                                                - v51.l1
                                            v31 = 0
                                            dispatch16 = if not v44.hand then 777 else 773
                                        elseif dispatch16 < 774 then
                                            v30 = v35:PointToObjectSpace(v44.hand)
                                            v43.target = v30
                                            v43.pole = new(v47 * 1, -0.35, 0.25)
                                            v43.forearm = nil
                                            v29 = v35:VectorToObjectSpace(v44.along)
                                            dispatch16 = if i40 ~= "R" then 775 else 774
                                        else
                                            v28 = math.atan2(-v29.Z, v29.X)
                                            dispatch16 = if v28 then 776 else 775
                                        end
                                    elseif dispatch16 < 778 then
                                        if dispatch16 < 776 then
                                            v28 = math.atan2(v29.Z, -v29.X)
                                            dispatch16 = 776
                                        elseif dispatch16 < 777 then
                                            v43.rot = CFrame.Angles(0, v28, 0)
                                            v31 = (math.clamp(math.max((v30 - v37).Magnitude - (v51.l1 + v51.l2) * 0.85, 0) / 1.5 + 0.10471975511965978, 0, 0.4188790204786391))
                                                * v43.weight
                                            dispatch16 = 786
                                        else
                                            dispatch16 = if not (v32 < 0.55) then 785 else 778
                                        end
                                    elseif dispatch16 < 780 then
                                        if dispatch16 < 779 then
                                            v27 = v35:VectorToObjectSpace(v44.along)
                                            v43.forearm = {
                                                top = v39,
                                                edge = v40,
                                                out = v38,
                                                along = v27,
                                                len = v44.len,
                                                slide = math.sqrt((math.max(v51.l1 * v51.l1 - v36 * v36 - v34 * v34, 0))),
                                            }
                                            dispatch16 = if i40 ~= "R" then 780 else 779
                                        else
                                            v26 = math.atan2(-v27.Z, v27.X)
                                            dispatch16 = if v26 then 781 else 780
                                        end
                                    elseif dispatch16 < 781 then
                                        v26 = math.atan2(v27.Z, -v27.X)
                                        dispatch16 = 781
                                    else
                                        v43.rot = (CFrame.Angles(0, v26, 0))
                                            * CFrame.Angles(0, 0, v47 * -8 * 0.017453292519943295)
                                        v77 = math.max(v32, 0) / 1.5
                                        dispatch16 = if not i41.front then 783 else 782
                                    end
                                elseif dispatch16 < 788 then
                                    if dispatch16 < 785 then
                                        if dispatch16 < 783 then
                                            v81 = 24
                                            dispatch16 = 784
                                        elseif dispatch16 < 784 then
                                            v81 = 18
                                            dispatch16 = 784
                                        else
                                            v31 = (math.clamp(v77, 0, (math.rad(v81))))
                                                * v43.weight
                                            dispatch16 = 786
                                        end
                                    elseif dispatch16 < 786 then
                                        v43.forearm = nil
                                        v43.rot = identity
                                        dispatch16 = 786
                                    elseif dispatch16 < 787 then
                                        v77 = i41.lean or 0
                                        v82 = v31 - v77
                                        v85 = -8 * v2
                                        i41.lean = v77 + v82 * (1 - math.exp(v85))
                                        dispatch16 = 789
                                    else
                                        v63[i40] = nil
                                        v77 = i41.lean or 0
                                        v81 = 0 - v77
                                        v84 = -5 * v2
                                        i41.lean = v77 + v81 * (1 - math.exp(v84))
                                        dispatch16 = if not (i41.w <= 0.01) then 789 else 788
                                    end
                                elseif dispatch16 < 791 then
                                    if dispatch16 < 789 then
                                        i41.cur = nil
                                        dispatch16 = 789
                                    else
                                        if not (dispatch16 < 790) then
                                            u6595 = math.max(u6595, i41.lean or 0)
                                            break
                                        end

                                        dispatch16 = if not i41.front then 791 else 790
                                    end
                                elseif not (dispatch16 < 793) then
                                    if not (dispatch16 < 794) then
                                        u6632 = u6632 + v77 * (i41.lean or 0)
                                        break
                                    end

                                    v77 = -1
                                    dispatch16 = 794
                                elseif dispatch16 < 792 then
                                    dispatch16 = if i40 ~= "R" then 793 else 792
                                else
                                    v77 = 1
                                    dispatch16 = 794
                                end
                            end

                            if dispatchExit15 then
                                break
                            end
                        end

                        dispatch = 796
                    else
                        v1.pose.arms = v63
                        v61 = v1.model:FindFirstChild("IKHold")
                        v25 = v61
                        dispatch = if not v25 then 798 else 797
                    end
                elseif dispatch < 805 then
                    if dispatch < 801 then
                        if dispatch < 799 then
                            if dispatch < 798 then
                                v25 = v61.Value
                                dispatch = 798
                            else
                                dispatch = if not v25 then 801 else 799
                            end
                        elseif dispatch < 800 then
                            dispatch = if v25:IsDescendantOf(workspace) then 801 else 800
                        else
                            v25 = nil
                            dispatch = 801
                        end
                    elseif dispatch < 803 then
                        if dispatch < 802 then
                            v23 = nil
                            dispatch = if not v25 then 804 else 802
                        else
                            dispatch = if not v61:GetAttribute("HoldStyle") then 804 else 803
                        end
                    elseif dispatch < 804 then
                        v23 = v25
                        v25 = nil
                        dispatch = 804
                    else
                        v71 = v1.item
                        dispatch = if not v71 then 806 else 805
                    end
                elseif dispatch < 809 then
                    if dispatch < 807 then
                        if dispatch < 806 then
                            v71 = v1.item.item
                            dispatch = 806
                        else
                            dispatch = if v23 == v71 then 817 else 807
                        end
                    elseif dispatch < 808 then
                        dispatch = if not v1.item then 809 else 808
                    else
                        v1.item:release(v1)

                        dispatch = 809
                    end
                elseif dispatch < 811 then
                    dispatch = if dispatch < 810 then
                        if not v23 then 812 else 810
                    else
                        if not u79 then 812 else 811
                elseif dispatch < 812 then
                    v71 = u79.new(v1, v23, v61)
                    dispatch = if v71 then 813 else 812
                elseif dispatch < 813 then
                    v71 = nil
                    dispatch = 813
                else
                    v1.item = v71
                    v71 = v1.stance.params
                    dispatch = if not v23 then 815 else 814
                end
            elseif dispatch < 854 then
                if dispatch < 830 then
                    if dispatch < 822 then
                        if dispatch < 818 then
                            if dispatch < 816 then
                                if dispatch < 815 then
                                    v72 = {v1.model, v23}
                                    dispatch = if v72 then 816 else 815
                                else
                                    v72 = {v1.model}
                                    dispatch = 816
                                end
                            elseif dispatch < 817 then
                                v71.FilterDescendantsInstances = v72
                                dispatch = 817
                            else
                                dispatch = if v25 == v1.holding then 831 else 818
                            end
                        elseif dispatch < 820 then
                            if dispatch < 819 then
                                v1.holding = v25
                                dispatch = if v1.item then 823 else 819
                            else
                                v71 = v1.stance.params
                                dispatch = if not v25 then 821 else 820
                            end
                        elseif dispatch < 821 then
                            v72 = {v1.model, v25}
                            dispatch = if v72 then 822 else 821
                        else
                            v72 = {v1.model}
                            dispatch = 822
                        end
                    elseif dispatch < 826 then
                        if dispatch < 824 then
                            if dispatch < 823 then
                                v71.FilterDescendantsInstances = v72
                                dispatch = 823
                            else
                                dispatch = if not v25 then 827 else 824
                            end
                        elseif dispatch < 825 then
                            v71 = {phase = "reach", t = 0, start = v1.space:cf(v25.CFrame)}
                            v72 = v61:GetAttribute("Mass")
                            dispatch = if v72 then 826 else 825
                        else
                            v72 = v25:GetMass()
                            dispatch = 826
                        end
                    elseif dispatch < 828 then
                        if dispatch < 827 then
                            v71.mass = v72
                            dispatch = if v71 then 828 else 827
                        else
                            v71 = nil
                            dispatch = 828
                        end
                    elseif dispatch < 829 then
                        v1.carry = v71
                        dispatch = if not v1.isLocal then 831 else 829
                    else
                        dispatch = if v25 then 831 else 830
                    end
                elseif dispatch < 838 then
                    if dispatch < 834 then
                        if not (dispatch < 832) then
                            dispatch = if dispatch < 833 then
                                if not v1.isLocal then 835 else 833
                            else
                                if not v1.carry then 835 else 834
                        elseif dispatch < 831 then
                            v1.model:SetAttribute("IKBusy", nil)
                            v1.model:SetAttribute("IKPutDown", nil)
                            v1.model:SetAttribute("IKWalkTo", nil)
                            v1.model:SetAttribute("IKFace", nil)

                            dispatch = 831
                        else
                            dispatch = if not v25 then 835 else 832
                        end
                    elseif dispatch < 836 then
                        if dispatch < 835 then
                            v1:driveCarry(v35, v2, v25)

                            dispatch = 835
                        else
                            v72 = v1.holdW or 0
                            dispatch = if not v25 then 837 else 836
                        end
                    else
                        v73 = if dispatch < 837 then 1 else 0
                        dispatch = 838
                    end
                elseif dispatch < 842 then
                    if dispatch < 840 then
                        if dispatch < 839 then
                            dispatch = if not v25 then 840 else 839
                        else
                            v74 = 9
                            dispatch = 841
                        end
                    elseif dispatch < 841 then
                        v74 = 9
                        dispatch = 841
                    else
                        v1.holdW = v72 + (v73 - v72) * (1 - math.exp(-v74 * v2))
                        v71 = 0
                        v72 = 0
                        dispatch = if not (0.01 < v1.holdW) then 883 else 842
                    end
                elseif dispatch < 844 then
                    if dispatch < 843 then
                        v23 = v1.grips
                        dispatch = if v23 then 844 else 843
                    else
                        v23 = {}
                        dispatch = 844
                    end
                elseif dispatch < 845 then
                    v1.grips = v23
                    dispatch = if not v25 then 876 else 845
                elseif dispatch < 853 then
                    v73 = {"Left", "Right"}
                    v74 = nil
                    v75 = nil
                    local dispatchExit16 = nil

                    for i42, i43 in v73, v74, v75 do
                        local dispatch17 = 846

                        while true do
                            if dispatch17 < 849 then
                                if dispatch17 < 847 then
                                    v22 = v25:FindFirstChild(i43)

                                    if not v22 then
                                        break
                                    else
                                        dispatch17 = 847
                                    end
                                elseif not (dispatch17 < 848) then
                                    v21 = v35:PointToObjectSpace((v1.space:p(v22.WorldPosition)))
                                    dispatch17 = if not (v21.X < 0) then 850 else 849
                                elseif not v22:IsA("Attachment") then
                                    break
                                else
                                    dispatch17 = 848
                                end
                            else
                                if dispatch17 < 850 then
                                    v78 = "L"
                                else
                                    if not (dispatch17 < 851) then
                                        v23[v78] = v21
                                        break
                                    end

                                    v78 = "R"
                                end

                                dispatch17 = 851
                            end
                        end

                        if dispatchExit16 then
                            break
                        end
                    end

                    dispatch = 853
                else
                    v20 = v35:PointToObjectSpace((v1.space:p(v25.Position))).Y
                    dispatch = if not v1.carry then 856 else 854
                end
            elseif dispatch < 871 then
                if dispatch < 862 then
                    if dispatch < 858 then
                        if dispatch < 856 then
                            if dispatch < 855 then
                                dispatch = if not v1.carry.bendY then 856 else 855
                            else
                                v20 = math.min(v20, v1.carry.bendY)
                                dispatch = 856
                            end
                        elseif dispatch < 857 then
                            v19 = v1.carry
                            dispatch = if not v19 then 858 else 857
                        else
                            v19 = v1.carry.phase
                            dispatch = 858
                        end
                    elseif dispatch < 860 then
                        dispatch = if dispatch < 859 then
                            if v19 == "lower" then 860 else 859
                        else
                            if v19 ~= "lift" then 861 else 860
                    else
                        v18 = if dispatch < 861 then 1.2 else 0
                        dispatch = 862
                    end
                elseif dispatch < 866 then
                    if dispatch < 864 then
                        if dispatch < 863 then
                            v71 = math.clamp((-0.8 + v18 - v20) / 1.6, 0, 1.25)
                            dispatch = if not v1.carry then 865 else 863
                        else
                            dispatch = if v1.carry.phase ~= "approach" then 865 else 864
                        end
                    elseif dispatch < 865 then
                        v71 = v71 * 0.3
                        dispatch = 865
                    else
                        dispatch = if not v1.carry then 867 else 866
                    end
                elseif dispatch < 868 then
                    if dispatch < 867 then
                        v20 = v1.carry.mass
                        dispatch = if v20 then 870 else 867
                    else
                        dispatch = if not v61 then 869 else 868
                    end
                elseif dispatch < 869 then
                    v20 = v61:GetAttribute("Mass")
                    dispatch = if v20 then 870 else 869
                elseif dispatch < 870 then
                    v20 = 1
                    dispatch = 870
                else
                    dispatch = if not v1.carry then 872 else 871
                end
            elseif dispatch < 884 then
                if dispatch < 875 then
                    if dispatch < 873 then
                        if dispatch < 872 then
                            v18 = v1.carry.swing
                            dispatch = if v18 then 873 else 872
                        else
                            v18 = Vector3.new(0, 0, 0)
                            dispatch = 873
                        end
                    elseif dispatch < 874 then
                        v72 = (math.clamp(3 + 2.5 * v20, 0, 16))
                            + math.clamp(-v18.Z * 25, -6, 8)
                        dispatch = if v19 == "reach" then 875 else 874
                    else
                        dispatch = if v19 ~= "lift" then 876 else 875
                    end
                elseif dispatch < 882 then
                    if dispatch < 876 then
                        v72 = -math.clamp((-v35:PointToObjectSpace((v1.space:p(v25.Position))).Z - (0.55 + (v1.carry.depth or 1) / 2)) * 35, 0, 24)
                        dispatch = 876
                    else
                        v73 = v23
                        v74 = nil
                        v75 = nil
                        local dispatchExit17 = nil

                        for i44, i45 in v73, v74, v75 do
                            local dispatch18 = 877

                            while true do
                                if not (dispatch18 < 879) then
                                    if not (dispatch18 < 880) then
                                        v78 = {
                                            onWall = true,
                                            weight = v1.holdW,
                                            target = i45,
                                            pole = new(v17 * 0.7, -1, 0.35),
                                        }
                                        v63[i44] = v78
                                        break
                                    end

                                    v17 = 1
                                    dispatch18 = 880
                                elseif dispatch18 < 878 then
                                    dispatch18 = if i44 ~= "L" then 879 else 878
                                else
                                    v17 = -1
                                    dispatch18 = 880
                                end
                            end

                            if dispatchExit17 then
                                break
                            end
                        end

                        dispatch = 882
                    end
                else
                    if not (dispatch < 883) then
                        v1.grips = nil
                    end

                    dispatch = 884
                end
            elseif dispatch < 888 then
                if dispatch < 886 then
                    if dispatch < 885 then
                        dispatch = if not v1.item then 886 else 885
                    else
                        v74, v75, v76 = v1.item:update(v1, v35, v2, v63, rot)
                        v71 = v74
                        v72 = v75
                        u6632 = u6632 + v76
                        dispatch = 886
                    end
                elseif dispatch < 887 then
                    v73 = nil
                    dispatch = if not u90 then 889 else 887
                else
                    v75, v76 = u90.arm(v1, v35, v2, v63)
                    v73 = v75
                    v74 = v76
                    dispatch = if not v73 then 889 else 888
                end
            elseif dispatch < 890 then
                if dispatch < 889 then
                    v71 = math.max(v71, v73)
                    v72 = math.min(v72, v74)
                    dispatch = 889
                else
                    v74 = v25
                    dispatch = if v74 then 892 else 890
                end
            elseif dispatch < 891 then
                v74 = v1.item
                dispatch = if v74 then 892 else 891
            elseif dispatch < 892 then
                v74 = v73
                dispatch = 892
            else
                v76 = v1.carryBend or 0
                dispatch = if not v74 then 894 else 893
            end
        elseif dispatch < 976 then
            if dispatch < 926 then
                if dispatch < 909 then
                    if dispatch < 901 then
                        if dispatch < 897 then
                            if dispatch < 895 then
                                v78 = if dispatch < 894 then 14 else 4
                                dispatch = 895
                            elseif dispatch < 896 then
                                v1.carryBend = v76 + (v71 - v76) * (1 - math.exp(-v78 * v2))
                                v76 = v1.carryLean or 0
                                dispatch = if v1.item then 897 else 896
                            else
                                dispatch = if not v73 then 898 else 897
                            end
                        elseif dispatch < 899 then
                            v80 = if dispatch < 898 then 1 else v1.holdW
                            dispatch = 899
                        elseif dispatch < 900 then
                            v1.carryLean = v76
                                + (v72 * v80 * (1 - (v1.carryBend or 0)) - v76)
                                    * (1 - math.exp(-6 * v2))
                            dispatch = if not (0.0001 < (math.abs(u6632))) then 910 else 900
                        else
                            function v74(a1, a2) -- Line: 3012; upvalues: rot (val), u6632 (ref)
                                if a1 and rot[a1] then
                                    rot[a1] = rot[a1] * CFrame.Angles(0, 0, -u6632 * a2)
                                end
                            end

                            v75 = v15.spine1
                            dispatch = if not v75 then 903 else 901
                        end
                    elseif dispatch < 905 then
                        if dispatch < 903 then
                            if dispatch < 902 then
                                dispatch = if not rot[v75] then 903 else 902
                            else
                                rot[v75] = rot[v75] * CFrame.Angles(0, 0, -u6632 * 0.25)
                                dispatch = 903
                            end
                        elseif dispatch < 904 then
                            v75 = v15.spine2
                            dispatch = if not v75 then 906 else 904
                        else
                            dispatch = if not rot[v75] then 906 else 905
                        end
                    elseif dispatch < 907 then
                        if dispatch < 906 then
                            rot[v75] = rot[v75] * CFrame.Angles(0, 0, -u6632 * 0.35)
                            dispatch = 906
                        else
                            v75 = v15.chest
                            dispatch = if not v75 then 909 else 907
                        end
                    elseif dispatch < 908 then
                        dispatch = if not rot[v75] then 909 else 908
                    else
                        rot[v75] = rot[v75] * CFrame.Angles(0, 0, -u6632 * 0.4)
                        dispatch = 909
                    end
                elseif dispatch < 917 then
                    if dispatch < 913 then
                        if dispatch < 911 then
                            if dispatch < 910 then
                                v75 = v1.pose
                                v75.offset = v75.offset
                                    + new(-0.12 * u6632 / 0.3141592653589793, 0, 0)
                                dispatch = 910
                            else
                                dispatch = if not (u6595 > 0.0001) then 924 else 911
                            end
                        elseif dispatch < 912 then
                            function v73(a1, a2) -- Line: 3023; upvalues: rot (val), u6595 (ref)
                                if a1 and rot[a1] then
                                    rot[a1] = rot[a1] * CFrame.Angles(-u6595 * a2, 0, 0)
                                end
                            end

                            v75 = v1.rootBone
                            dispatch = if not v75 then 914 else 912
                        else
                            dispatch = if not rot[v75] then 914 else 913
                        end
                    elseif dispatch < 915 then
                        if dispatch < 914 then
                            rot[v75] = rot[v75] * CFrame.Angles(-u6595 * 0.45, 0, 0)
                            dispatch = 914
                        else
                            v75 = v15.spine2
                            dispatch = if not v75 then 917 else 915
                        end
                    elseif dispatch < 916 then
                        dispatch = if not rot[v75] then 917 else 916
                    else
                        rot[v75] = rot[v75] * CFrame.Angles(-u6595 * 0.25, 0, 0)
                        dispatch = 917
                    end
                elseif dispatch < 921 then
                    if dispatch < 919 then
                        if dispatch < 918 then
                            v75 = v15.chest
                            dispatch = if not v75 then 920 else 918
                        else
                            dispatch = if not rot[v75] then 920 else 919
                        end
                    elseif dispatch < 920 then
                        rot[v75] = rot[v75] * CFrame.Angles(-u6595 * 0.3, 0, 0)
                        dispatch = 920
                    else
                        v75 = v15.head
                        dispatch = if not v75 then 923 else 921
                    end
                elseif dispatch < 923 then
                    if dispatch < 922 then
                        dispatch = if not rot[v75] then 923 else 922
                    else
                        rot[v75] = rot[v75] * CFrame.Angles(-u6595 * -0.4, 0, 0)
                        dispatch = 923
                    end
                elseif dispatch < 924 then
                    v75 = v1.pose
                    v75.offset = v75.offset + new(0, 0, u6595 * 0.15 / 0.4188790204786391)
                    dispatch = 924
                elseif dispatch < 925 then
                    dispatch = if not v63.L then 926 else 925
                else
                    v71 = math.clamp((v1.rest.L.w - 0) / 1, 0, 1)
                    v72 = v71 * v71 * (3 - v71 * 2)
                    dispatch = if v72 then 927 else 926
                end
            elseif dispatch < 954 then
                if dispatch < 934 then
                    if dispatch < 930 then
                        if dispatch < 928 then
                            if dispatch < 927 then
                                v72 = 0
                                dispatch = 927
                            else
                                dispatch = if not v63.R then 929 else 928
                            end
                        elseif dispatch < 929 then
                            v25 = math.clamp((v1.rest.R.w - 0) / 1, 0, 1)
                            v61 = v25 * v25 * (3 - v25 * 2)
                            dispatch = if v61 then 930 else 929
                        else
                            v61 = 0
                            dispatch = 930
                        end
                    elseif dispatch < 932 then
                        dispatch = if dispatch < 931 then
                            if v1.rest.L.front then 932 else 931
                        else
                            if not v1.rest.R.front then 933 else 932
                    elseif dispatch < 933 then
                        v63 = math.max(v72, v61)
                        dispatch = if v63 then 934 else 933
                    else
                        v63 = 0
                        dispatch = 934
                    end
                elseif dispatch < 949 then
                    if dispatch < 947 then
                        if dispatch < 946 then
                            v75 = v1.arms
                            v76 = nil
                            v77 = nil
                            local dispatchExit18 = nil

                            for i46, i47 in v75, v76, v77 do
                                local dispatch19 = 935

                                while true do
                                    if dispatch19 < 940 then
                                        if dispatch19 < 937 then
                                            if dispatch19 < 936 then
                                                dispatch19 = if i46 ~= "L" then 937 else 936
                                            else
                                                v15 = v72
                                                dispatch19 = if v15 then 938 else 937
                                            end
                                        elseif dispatch19 < 938 then
                                            v15 = v61
                                            dispatch19 = 938
                                        elseif dispatch19 < 939 then
                                            if not (v15 > 0.01) then
                                                break
                                            else
                                                dispatch19 = 939
                                            end
                                        elseif not i47.shoulder then
                                            break
                                        else
                                            dispatch19 = 940
                                        end
                                    elseif dispatch19 < 942 then
                                        if not (dispatch19 < 941) then
                                            dispatch19 = if i46 ~= "L" then 943 else 942
                                        elseif not rot[i47.shoulder] then
                                            break
                                        else
                                            dispatch19 = 941
                                        end
                                    else
                                        if dispatch19 < 943 then
                                            v12 = 1
                                        else
                                            if not (dispatch19 < 944) then
                                                rot[i47.shoulder] = rot[i47.shoulder]
                                                    * CFrame.Angles(0, 0, -v12 * 7 * v15 * 0.017453292519943295)
                                                break
                                            end

                                            v12 = -1
                                        end

                                        dispatch19 = 944
                                    end
                                end

                                if dispatchExit18 then
                                    break
                                end
                            end

                            dispatch = 946
                        else
                            dispatch = if v1.moving then 965 else 947
                        end
                    else
                        dispatch = if dispatch < 948 then
                            if not v79 then 965 else 948
                        else
                            if not (0.01 < (math.max(v72, v61))) then 965 else 949
                    end
                elseif dispatch < 951 then
                    if dispatch < 950 then
                        dispatch = if not (v63 > 0.01) then 955 else 950
                    else
                        v77 = v1.relaxSide
                        dispatch = if v77 then 954 else 951
                    end
                elseif dispatch < 952 then
                    dispatch = if not (math.random() < 0.5) then 953 else 952
                else
                    v77 = if dispatch < 953 then "L" else "R"
                    dispatch = 954
                end
            elseif dispatch < 962 then
                if dispatch < 958 then
                    if dispatch < 956 then
                        if dispatch < 955 then
                            v1.relaxSide = v77
                            v75 = v1.relaxSide
                            v76 = v63
                            dispatch = 958
                        else
                            dispatch = if not (v72 <= v61) then 957 else 956
                        end
                    else
                        if dispatch < 957 then
                            v75 = "L"
                            v76 = v61
                        else
                            v75 = "R"
                            v76 = v72
                        end

                        dispatch = 958
                    end
                elseif dispatch < 960 then
                    if dispatch < 959 then
                        v9 = v14[v75]
                        dispatch = if not v9.pos then 964 else 959
                    else
                        dispatch = if v1.feet[v75].step then 964 else 960
                    end
                elseif dispatch < 961 then
                    dispatch = if v75 ~= "L" then 962 else 961
                else
                    v8 = -1
                    dispatch = 963
                end
            elseif dispatch < 966 then
                if dispatch < 964 then
                    if dispatch < 963 then
                        v8 = 1
                        dispatch = 963
                    else
                        v9.pitch = (v9.pitch or 0) - 0.22689280275926285 * v76
                        v9.pos = v9.pos + new(-v8 * 0.07 * v76, 0, -0.12 * v76)
                        v9.lift = (v9.lift or 0) + 0.03 * v76
                        dispatch = 964
                    end
                else
                    if dispatch < 965 then
                        v77 = v1.pose
                        v77.offset = v77.offset + new(0, -0.06 * v63, 0.12 * v63)
                    else
                        v1.relaxSide = nil
                    end

                    dispatch = 966
                end
            elseif dispatch < 973 then
                if dispatch < 972 then
                    v75 = v14
                    v76 = nil
                    v77 = nil
                    local dispatchExit19 = nil

                    for i48, i49 in v75, v76, v77 do
                        local dispatch20 = 967

                        while true do
                            if not (dispatch20 < 969) then
                                if not (dispatch20 < 970) then
                                    i49.still = v81
                                    break
                                end

                                v81 = not v1.feet[i48].step
                                dispatch20 = 970
                            elseif dispatch20 < 968 then
                                v81 = not v1.moving
                                dispatch20 = if not v81 then 970 else 968
                            else
                                v81 = v79
                                dispatch20 = if not v81 then 970 else 969
                            end
                        end

                        if dispatchExit19 then
                            break
                        end
                    end

                    dispatch = 972
                else
                    v72 = math.clamp(((v1.duck or 0) - 0.15) / 0.45, 0, 1)
                    v76 = v1.duckHandW or 0
                    dispatch = if not (v72 > 0) then 976 else 973
                end
            elseif dispatch < 974 then
                dispatch = if not v1.ceil then 976 else 974
            elseif dispatch < 975 then
                dispatch = if v1.holding then 976 else 975
            else
                v77 = v72
                dispatch = if v77 then 977 else 976
            end
        elseif dispatch < 1011 then
            if dispatch < 992 then
                if dispatch < 984 then
                    if dispatch < 980 then
                        if dispatch < 978 then
                            if dispatch < 977 then
                                v77 = 0
                                dispatch = 977
                            else
                                v1.duckHandW = v76 + (v77 - v76) * (1 - math.exp(-7 * v2))
                                dispatch = if not (0.01 < v1.duckHandW) then 998 else 978
                            end
                        elseif dispatch < 979 then
                            dispatch = if not v1.ceil then 998 else 979
                        else
                            v72 = v1.pose.arms
                            dispatch = if v72 then 981 else 980
                        end
                    elseif dispatch < 982 then
                        if dispatch < 981 then
                            v72 = {}
                            dispatch = 981
                        else
                            v1.pose.arms = v72
                            dispatch = if not ((v1.ceil.x or 0) < -0.1) then 983 else 982
                        end
                    else
                        v63 = if dispatch < 983 then "L" else "R"
                        dispatch = 984
                    end
                elseif dispatch < 988 then
                    if dispatch < 986 then
                        dispatch = if dispatch < 985 then
                            if not v72[v63] then 986 else 985
                        else
                            if 0.05 < v72[v63].weight then 998 else 986
                    elseif dispatch < 987 then
                        dispatch = if v63 ~= "L" then 988 else 987
                    else
                        v61 = -1
                        dispatch = 989
                    end
                elseif dispatch < 990 then
                    if dispatch < 989 then
                        v61 = 1
                        dispatch = 989
                    else
                        v7 = v1.stance.arms[v63]
                        dispatch = if not v7 then 991 else 990
                    end
                elseif dispatch < 991 then
                    v6 = v7.thigh.P
                    dispatch = if v6 then 992 else 991
                else
                    v6 = new(v61 * 0.5, 1.3, 0)
                    dispatch = 992
                end
            elseif dispatch < 1002 then
                if dispatch < 996 then
                    if dispatch < 994 then
                        if dispatch < 993 then
                            v5 = v1.pose.offset or Vector3.new(0, 0, 0)
                            dispatch = if not v7 then 994 else 993
                        else
                            v4 = (v7.l1 + v7.l2) * 0.95
                            dispatch = if v4 then 995 else 994
                        end
                    elseif dispatch < 995 then
                        v4 = 2
                        dispatch = 995
                    else
                        v7 = new(v61 * 0.42, v1.ceil.y - 0.1, -0.3)
                        v75 = v7 - (v6 + v5)
                        dispatch = if not (v4 < v75.Magnitude) then 997 else 996
                    end
                elseif dispatch < 998 then
                    if dispatch < 997 then
                        v7 = v6 + v5 + v75.Unit * v4
                        dispatch = 997
                    else
                        v72[v63] = {
                            onWall = true,
                            weight = v1.duckHandW,
                            target = v7,
                            pole = new(v61 * 0.9, -0.2, 0.3),
                        }
                        dispatch = 998
                    end
                elseif dispatch < 1001 then
                    v75 = v14
                    v76 = nil
                    v77 = nil
                    local dispatchExit20 = nil

                    for i50, i51 in v75, v76, v77 do
                        local dispatch21 = 999

                        while true do
                            i51.kneel = nil
                            break
                        end

                        if dispatchExit20 then
                            break
                        end
                    end

                    dispatch = 1001
                else
                    v75 = v1.kneelSide
                    dispatch = if v1.kneelSide ~= "L" then 1003 else 1002
                end
            elseif dispatch < 1006 then
                if dispatch < 1004 then
                    v76 = if dispatch < 1003 then "R" else "L"
                    dispatch = 1004
                elseif dispatch < 1005 then
                    v77 = v1.stance.legs[v75 or "R"]
                    v78 = v1.stance.legs[v76]
                    v80 = v14[v75 or "R"]
                    v81 = v14[v76]
                    dispatch = if not (v33 > 0.001) then 1017 else 1005
                else
                    dispatch = if not v77 then 1017 else 1006
                end
            elseif dispatch < 1008 then
                dispatch = if dispatch < 1007 then
                    if not v78 then 1017 else 1007
                else
                    if not v80.pos then 1017 else 1008
            elseif dispatch < 1009 then
                dispatch = if not v81.pos then 1017 else 1009
            elseif dispatch < 1010 then
                v75 = v1.pose.offset
                v82 = v77.thigh.P + v75
                v83 = v78.thigh.P + v75
                dispatch = if v76 ~= "L" then 1011 else 1010
            else
                v75 = -1
                dispatch = 1012
            end
        elseif dispatch < 1036 then
            if dispatch < 1019 then
                if dispatch < 1015 then
                    if dispatch < 1013 then
                        if dispatch < 1012 then
                            v75 = 1
                            dispatch = 1012
                        else
                            v84 = v1.rig.AnkleHeight
                            v85 = v84 + v78.l2
                                - (v1.stance.KNEEL_KNEE + v77.l1 * 0.96)
                            v86 = new(v83.X + v75 * 0.06, 0, v83.Z - math.sqrt((math.max(v78.l1 * v78.l1 - v85 * v85, 0.04))))
                            v85 = math.sin(3.141592653589793 * v33)
                            v81.pos = v81.pos:Lerp(v86, v33)
                            v81.lift = (v81.lift or 0) * (1 - v33) + v85 * 0.3
                            v81.pitch = (v81.pitch or 0) * (1 - v33) + 0.13962634015954636 * v85
                            v80.pos = v80.pos:Lerp(new(v82.X, 0, v82.Z + v77.l2 * 0.9), v33)
                            v80.kneel = v33
                            v85 = v1.pose.arms
                            dispatch = if v85 then 1014 else 1013
                        end
                    elseif dispatch < 1014 then
                        v85 = {}
                        dispatch = 1014
                    else
                        v1.pose.arms = v85
                        dispatch = if not v85[v76] then 1016 else 1015
                    end
                elseif dispatch < 1017 then
                    if dispatch < 1016 then
                        dispatch = if 0.05 < v85[v76].weight then 1017 else 1016
                    else
                        v85[v76] = {
                            weight = v33,
                            target = (new(v86.X, v68 + v84 + v78.l2, v86.Z))
                                + new(v75 * 0.04, 0.16, -0.08),
                            pole = new(v75 * 0.8, -0.2, 0.6),
                        }
                        dispatch = 1017
                    end
                elseif dispatch < 1018 then
                    v68 = (math.max((v1.squat or 0) * (0.7 + -0.35 * v1.locoW), (math.clamp(((v1.duck or 0) - 0.2) / 0.7, 0, 1))))
                        * (1 - v33)
                    dispatch = if not (v68 > 0.01) then 1023 else 1018
                else
                    dispatch = if not v79 then 1023 else 1019
                end
            elseif dispatch < 1026 then
                if dispatch < 1024 then
                    if dispatch < 1023 then
                        v75 = v14
                        v76 = nil
                        v77 = nil
                        local dispatchExit21 = nil

                        for i52, i53 in v75, v76, v77 do
                            local dispatch22 = 1020

                            while true do
                                if not (dispatch22 < 1021) then
                                    i53.pitch = (i53.pitch or 0) - 0.4537856055185257 * v68
                                    break
                                end

                                if not (0.5 < (i53.plant or 0)) then
                                    break
                                else
                                    dispatch22 = 1021
                                end
                            end

                            if dispatchExit21 then
                                break
                            end
                        end

                        if not dispatchExit21 then end

                        dispatch = 1023
                    else
                        dispatch = if not v1.idle then 1027 else 1024
                    end
                elseif dispatch < 1025 then
                    v75 = v1.pose
                    v76 = v1.pose.arms
                    dispatch = if v76 then 1026 else 1025
                else
                    v76 = {}
                    dispatch = 1026
                end
            elseif dispatch < 1028 then
                if dispatch < 1027 then
                    v75.arms = v76
                    v1.idle:applyLimbs(v1, v14, v1.pose.arms, v2)

                    dispatch = 1027
                else
                    v1.stance:update(v2, v14, v1.pose)

                    v33 = v1.stance._targets
                    dispatch = if not v33 then 1035 else 1028
                end
            elseif dispatch < 1029 then
                dispatch = if not v1.steps then 1035 else 1029
            elseif dispatch < 1035 then
                v75 = v33
                v76 = nil
                v77 = nil
                local dispatchExit22 = nil

                for i54, i55 in v75, v76, v77 do
                    local dispatch23 = 1030

                    while true do
                        if not (dispatch23 < 1032) then
                            if not (dispatch23 < 1033) then
                                v81 = v1.steps
                                v84 = v1.root.CFrame:PointToWorldSpace(i55.ankle * v1.k)
                                v85 = v1.speed * v1.k
                                v86 = (v1.rig.AnkleHeight + 0.6) * v1.k

                                v81:plant(i54, v84, v85, v86)
                                break
                            end

                            if not (v1.airW < 0.5) then
                                break
                            else
                                dispatch23 = 1033
                            end
                        elseif dispatch23 < 1031 then
                            v14 = v1.stepPlant[i54] or 1
                            v1.stepPlant[i54] = i55.plant

                            if not (v14 < 0.5) then
                                break
                            else
                                dispatch23 = 1031
                            end
                        elseif not (0.5 <= i55.plant) then
                            break
                        else
                            dispatch23 = 1032
                        end
                    end

                    if dispatchExit22 then
                        break
                    end
                end

                if not dispatchExit22 then end

                dispatch = 1035
            else
                dispatch = if not v1.item then 1037 else 1036
            end
        elseif dispatch < 1044 then
            if dispatch < 1040 then
                if dispatch < 1038 then
                    if dispatch < 1037 then
                        v1.item:place(v1)

                        dispatch = 1037
                    else
                        dispatch = if not v1.isLocal then 1043 else 1038
                    end
                elseif dispatch < 1039 then
                    dispatch = if workspace:GetAttribute("IKTrace") == true then 1040 else 1039
                else
                    v75 = false
                    dispatch = 1041
                end
            elseif dispatch < 1042 then
                if dispatch < 1041 then
                    v75 = true
                    dispatch = 1041
                else
                    dispatch = if not v75 then 1043 else 1042
                end
            elseif dispatch < 1043 then
                v1:traceFrame(v35, v2, Magnitude)

                dispatch = 1043
            else
                dispatch = if not v1.isLocal then 1049 else 1044
            end
        elseif dispatch < 1048 then
            if dispatch < 1046 then
                if dispatch < 1045 then
                    dispatch = if workspace:GetAttribute("IKDebug") == true then 1046 else 1045
                else
                    v75 = false
                    dispatch = 1047
                end
            elseif dispatch < 1047 then
                v75 = true
                dispatch = 1047
            else
                dispatch = if not v75 then 1049 else 1048
            end
        elseif dispatch < 1050 then
            if dispatch < 1049 then
                v1:debugFrame(v35, v2)

                dispatch = 1054
            else
                dispatch = if not v1.dbg then 1054 else 1050
            end
        elseif dispatch < 1053 then
            v1.dbg.folder:Destroy()

            v75 = v1.dbg.feet
            v76 = nil
            v77 = nil
            local dispatchExit23 = nil

            for i56, i57 in v75, v76, v77 do
                local dispatch24 = 1051

                while true do
                    i57.att:Destroy()
                    break
                end

                if dispatchExit23 then
                    break
                end
            end

            dispatch = 1053
        else
            if not (dispatch < 1054) then
                return
            end

            v1.dbg = nil
            dispatch = 1054
        end
    end
end

function u91:traceFrame(a2, a3, a4)
    -- Line: 3171
    -- upvalues: new (val)
    -- types: self: table, a2: userdata, a3: number, a4: number
    local Magnitude, Magnitude_2, format_2, format_3, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local _targets = self.stance._targets

    if not _targets then
        return
    end

    self.traceT = (self.traceT or 0) + a3
    local v10 = {
        (string.format("T %7.3f dt %.3f v %5.2f %s ph %.3f air %.2f stopAt %s brk %.2f run %.2f", self.traceT, a3, a4, if not self.moving then "stand " else "STRIDE", self.phase, self.airW, if not self.stopAt then "n" else "y", self.braceT and self.braceT < 1.2 and self.braceK or 0, self.runW)),
    }
    local v11 = {"L", "R"}
    local v12 = nil
    local v13 = nil
    local v14, v15 = self, a2

    for i, j in v11, v12, v13 do
        v1 = v14.feet[j]
        v2 = v14.out[j]
        v3 = _targets[j]
        v4 = v2.pos or Vector3.new(0, 0, 0)
        Magnitude = -1

        if v1.lock then
            v5 = v15:PointToObjectSpace(v1.lock)
            Magnitude = ((new(v5.X, 0, v5.Z)) - new(v4.X, 0, v4.Z)).Magnitude
        end

        v5 = v14:idleSpot(j)
        Magnitude_2 = v1.trPrev and (v3.ankle - v1.trPrev).Magnitude or 0
        v1.trPrev = v3.ankle
        format_2 = string.format
        v7 = v1.mode or "?"

        if not v1.cyc then
            v8 = "-"
        else
            format_3 = string.format
            v8 = format_3("%s%.2f", if v1.cyc ~= "stance" then "sw" else "st", v1.cs) or "-"
        end

        table.insert(v10, (format_2("| %s %-6s %s pl %.2f sw %s pos %+.2f %+.2f ank %+.2f %+.2f %+.2f lift %.2f roll %+4.0f lock %.2f spot %.2f d %.3f%s", j, v7, v8, v2.plant or 0, v2.swing and string.format("%.2f", v2.swing) or " -  ", v4.X, v4.Z, v3.ankle.X, v3.ankle.Y, v3.ankle.Z, v2.lift or 0, math.deg(v2.pitch or 0), Magnitude, (new(v4.X, 0, v4.Z) - v5).Magnitude, Magnitude_2, if not (v9 * 3 * v6 + 0.2 < Magnitude_2) then "" else "  <<SNAP")))
    end

    print("[CharacterIK trace]", table.concat(v10, " "))
end

function u91:debugFrame(a2, a3)
    -- Line: 3201
    -- upvalues: new (val), dbgPrint (val)
    -- types: self: table, a2: userdata, a3: number
    local Magnitude, dbgPrev, format, label, lift, pitch_2, plant, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12,
        v13
    local _targets = self.stance._targets

    if not _targets then
        return
    end

    if not self.dbg then
        local Attachment, BillboardGui, Code, TextLabel, feet, v14, v15, v16
        local Folder = Instance.new("Folder")
        Folder.Name = "IKDebug"
        Folder.Parent = workspace.CurrentCamera

        local function ball(a1, a2) -- Line: 3210; upvalues: Folder (val)
            local SphereHandleAdornment = Instance.new("SphereHandleAdornment")
            SphereHandleAdornment.Radius = a2
            SphereHandleAdornment.Color3 = a1
            SphereHandleAdornment.AlwaysOnTop = true
            SphereHandleAdornment.ZIndex = 5
            SphereHandleAdornment.Transparency = 0.15
            SphereHandleAdornment.Adornee = workspace.Terrain
            SphereHandleAdornment.Parent = Folder

            return SphereHandleAdornment
        end

        v13 = {folder = Folder, feet = {}}

        for i, j in {"L", "R"} do
            Attachment = Instance.new("Attachment")
            Attachment.Parent = workspace.Terrain
            BillboardGui = Instance.new("BillboardGui")
            BillboardGui.Size = (UDim2.fromOffset(250, 44))
            BillboardGui.AlwaysOnTop = true
            BillboardGui.StudsOffset = Vector3.new(0, 1.399999976158142, 0)
            BillboardGui.Adornee = Attachment
            BillboardGui.Parent = Folder
            TextLabel = Instance.new("TextLabel")
            v14 = UDim2.fromScale(1, 1)
            v15 = Color3.new(0, 0, 0)
            TextLabel.Size = v14
            TextLabel.BackgroundColor3 = v15
            TextLabel.BackgroundTransparency = 0.35
            v14 = Color3.new(1, 1, 1)
            Code = Enum.Font.Code
            TextLabel.TextColor3 = v14
            TextLabel.Font = Code
            TextLabel.TextSize = 13
            TextLabel.TextWrapped = true
            TextLabel.Parent = BillboardGui
            feet = v13.feet
            v15 = {}
            v5 = Color3.fromRGB(70, 255, 90)
            v16 = Instance.new("SphereHandleAdornment")
            v16.Radius = 0.12
            v16.Color3 = v5
            v16.AlwaysOnTop = true
            v16.ZIndex = 5
            v16.Transparency = 0.15
            v16.Adornee = workspace.Terrain
            v16.Parent = Folder
            v15.ankle = v16
            v5 = Color3.fromRGB(70, 150, 255)
            v16 = Instance.new("SphereHandleAdornment")
            v16.Radius = 0.09
            v16.Color3 = v5
            v16.AlwaysOnTop = true
            v16.ZIndex = 5
            v16.Transparency = 0.15
            v16.Adornee = workspace.Terrain
            v16.Parent = Folder
            v15.gait = v16
            v5 = Color3.fromRGB(255, 215, 50)
            v16 = Instance.new("SphereHandleAdornment")
            v16.Radius = 0.1
            v16.Color3 = v5
            v16.AlwaysOnTop = true
            v16.ZIndex = 5
            v16.Transparency = 0.15
            v16.Adornee = workspace.Terrain
            v16.Parent = Folder
            v15.lock = v16
            v5 = Color3.fromRGB(255, 255, 255)
            v16 = Instance.new("SphereHandleAdornment")
            v16.Radius = 0.07
            v16.Color3 = v5
            v16.AlwaysOnTop = true
            v16.ZIndex = 5
            v16.Transparency = 0.15
            v16.Adornee = workspace.Terrain
            v16.Parent = Folder
            v15.spot = v16
            v15.att = Attachment
            v15.label = TextLabel
            feet[j] = v15
        end

        self.dbg = v13
    end

    local v17 = new(0, self.floorY, 0)
    v13 = nil
    local v18 = nil

    for k, n in self.dbg.feet, v13, v18 do
        v1 = self.feet[k]
        v2 = self.out[k]
        v3 = _targets[k]
        v4 = self.space:out((a2:PointToWorldSpace(v3.ankle)))
        n.ankle.CFrame = CFrame.new(v4)
        n.att.WorldPosition = v4
        n.gait.Visible = v1.dbgGait ~= nil

        if v1.dbgGait then
            n.gait.CFrame = CFrame.new(self.space:out((a2:PointToWorldSpace(v1.dbgGait + v17))))
        end

        n.lock.Visible = v1.lock ~= nil

        if v1.lock then
            n.lock.CFrame = CFrame.new(self.space:out((a2:PointToWorldSpace((a2:PointToObjectSpace(v1.lock)) * Vector3.new(1, 0, 1) + v17))))
        end

        n.spot.CFrame = CFrame.new(self.space:out((a2:PointToWorldSpace((self:idleSpot(k)) + v17))))
        v4 = v1.dbgOff or Vector3.new(0, 0, 0)
        label = n.label
        format = string.format
        v5 = v1.mode or "?"
        v6 = v2.plant or 0
        v7 = math.deg(v2.pitch or 0)
        label.Text = format("%s %-6s plant %.2f roll %+4.0f lift %.2f\nfrom spot side %+.2f fore %+.2f  air %.2f", k, v5, v6, v7, v2.lift or 0, v4.X, v4.Z, v2.air or 0)
        dbgPrev = v1.dbgPrev

        if dbgPrev then
            Magnitude = (v3.ankle - dbgPrev.ankle).Magnitude

            if 0.25 + 3 * self.speed * a3 < Magnitude then
                v7 = dbgPrev.mode or "?"
                v8 = v1.mode or "?"
                plant = dbgPrev.plant
                v9 = v2.plant or 0
                pitch_2 = dbgPrev.pitch
                v10 = math.deg(v2.pitch or 0)
                lift = dbgPrev.lift
                v11 = v2.lift or 0
                v12 = v2.air or 0

                dbgPrint("SNAP %s %.2f studs in one frame: %s -> %s, plant %.2f -> %.2f, roll %+.0f -> %+.0f, lift %.2f -> %.2f, air %.2f, speed %.2f", k, Magnitude, v7, v8, plant, v9, pitch_2, v10, lift, v11, v12, self.speed)
            end
        end

        v1.dbgPrev = {
            ankle = v3.ankle,
            mode = v1.mode,
            plant = v2.plant or 0,
            pitch = math.deg(v2.pitch or 0),
            lift = v2.lift or 0,
        }
    end
end

function u91:destroy() -- Line: 3272
    if self.styleConn then
        self.styleConn:Disconnect()
    end

    if self.steps then
        self.steps:destroy()
    end

    self.stance:destroy()
end

return u91