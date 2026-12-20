-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Launcher
-- Decompile time: 206.91 ms

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local Net = require(script.Parent.Net)
local Space = require(script.Parent.Space)
local Gun = script.Parent:FindFirstChild("Gun")
local u44 = Gun

if u44 then
    u44 = require(Gun)
end

local u45 = {}
local u46 = {
    mass = 25,
    eject = 6,
    spread = 0.003490658503988659,
    life = 30,
    arm = 1,
    kinetic = 2,
    length = 1.6,
    radius = 0.07,
    burst = 1.5,
    motor = {thrust = 1504, isp = 230, fuel = 1},
    rcs = {thrust = 1000, isp = 220, fuel = 3},
}
u45.SPEC = u46
local u49 = {
    range = 3000,
    fov = 0.06981317007977318,
    gimbal = 0.6981317007977318,
    track = 0.6108652381980153,
    sensitivity = 2500,
    every = 0.25,
    gain = 3,
}
u45.SEEKER = u49

function u45.spm() -- Line: 82; upvalues: Workspace (val)
    local Attribute = Workspace:GetAttribute("StudsPerMetre")
    return not (typeof(Attribute) ~= "number") and Attribute > 0 and Attribute or 3.5714
end

local function now() -- Line: 88; upvalues: Workspace (val)
    return Workspace:GetServerTimeNow()
end

u45.strike = nil

function u45.held(a1) -- Line: 98; types: a1: userdata?
    local IKHold = a1 and a1:FindFirstChild("IKHold")
    local Value = IKHold and IKHold:IsA("ObjectValue") and IKHold.Value

    if Value
        and Value:GetAttribute("Weapon") == "Launcher"
        and Value:GetAttribute("ExternalFire") ~= true then
        return Value
    end

    return nil
end

local function findAttachment(a1, a2) -- Line: 107; types: a1: userdata, a2: string
    for i, j in a1:GetDescendants() do
        if j.Name == a2 and j:IsA("Attachment") then
            return j
        end
    end

    return nil
end

local function pivotOf(a1) -- Line: 116; types: a1: userdata
    return a1:IsA("Model") and a1:GetPivot() or a1.CFrame
end

function u45.mouth(a1) -- Line: 121; upvalues: findAttachment (val); types: a1: userdata
    local Pivot = a1:IsA("Model") and a1:GetPivot() or a1.CFrame
    local v1 = findAttachment(a1, "Muzzle")
    local WorldPosition = v1 and v1.WorldPosition
        or Pivot * Vector3.new(0, 0, -2.700000047683716)

    return WorldPosition, Pivot.LookVector
end

local function reloadTime(a1) -- Line: 127; types: a1: userdata
    local Attribute = a1:GetAttribute("ReloadTime")
    return not (typeof(Attribute) ~= "number") and Attribute or 3.5
end

local function flow(a1) -- Line: 149
    return a1.thrust / (a1.isp * 9.80665)
end

local function massAt(a1, a2) -- Line: 155; types: a2: number
    return a1.m0 - a1.mainFlow * math.clamp(a2, 0, a1.mainFor)
        - a1.sideFlow * math.clamp(a2, 0, a1.sideFor)
end

function u45.path(a1) -- Line: 161; upvalues: u46 (val); types: a1: table
    local u27, u33, u61, u77, u91, v1, v2, v3, v4
    local born = a1.born or a1.t
    local fuel = a1.fuel or u46.motor.fuel
    local rcs = a1.rcs or u46.rcs.fuel
    local mass = a1.mass or u46.mass

    if not (fuel > 0) then
        u27 = 0
    else
        local motor = u46.motor
        u27 = motor.thrust / (motor.isp * 9.80665)

        if not u27 then
            u27 = 0
        end
    end

    if not (u27 > 0) then
        u33 = 0
    else
        u33 = fuel / u27

        if not u33 then
            u33 = 0
        end
    end

    local side = a1.side
    local v5 = side and rcs > 0 and math.min(side.Magnitude, u46.rcs.thrust)
        or 0

    if not (v5 > 0) then
        u61 = 0
    else
        u61 = v5 / (u46.rcs.isp * 9.80665)

        if not u61 then
            u61 = 0
        end
    end

    if not (u61 > 0) then
        u77 = 0
    else
        u77 = math.min(a1.sideFor or 0, rcs / u61)

        if not u77 then
            u77 = 0
        end
    end

    if not (v5 > 0) or not side then
        u91 = Vector3.new(0, 0, 0)
    else
        u91 = side.Unit * v5

        if not u91 then
            u91 = Vector3.new(0, 0, 0)
        end
    end

    local u100 = a1.dir * u46.motor.thrust
    local u101 = {launch = a1}
    u101.ends = born + u46.life
    u101.m0 = mass
    u101.fuel0 = fuel
    u101.rcs0 = rcs
    u101.mainFor = u33
    u101.mainFlow = u27
    u101.sideFor = u77
    u101.sideFlow = u61

    local function kick(a1, a2)
        -- Line: 178
        -- upvalues: u33 (val), u77 (val), u27 (val), u61 (val), u101 (val), u100 (val), u91 (val)
        -- types: a1: number, a2: number
        local m0_2, mainFlow_2, mainFor_2, sideFlow_2, sideFor_2, v1, v2, v3, v4, v5, v6, v7
        local v8 = Vector3.new(0, 0, 0)
        local v9 = math.min(u33, u77)
        local v10 = math.max(u33, u77)
        local v11 = a1
        local v12 = {
            a1 < v9 and v9 < a2 and v9 or a2,
            a1 < v10 and v10 < a2 and v10 or a2,
        }
        v12[3] = a2
        local v13 = nil
        local v14 = nil

        for i, j in v12, v13, v14 do
            if v11 < j then
                v1 = v11 < u33
                v2 = v11 < u77
                v4 = v1 and u27 or 0
                v5 = v2 and u61 or 0
                v3 = v4 + v5

                if v1 or v2 then
                    v4 = u101.m0 - u101.mainFlow * math.clamp(v11, 0, u101.mainFor)
                        - u101.sideFlow * math.clamp(v11, 0, u101.sideFor)
                    m0_2 = u101.m0
                    mainFlow_2 = u101.mainFlow
                    mainFor_2 = u101.mainFor
                    v7 = m0_2 - mainFlow_2 * math.clamp(j, 0, mainFor_2)
                    sideFlow_2 = u101.sideFlow
                    sideFor_2 = u101.sideFor
                    v5 = v7 - sideFlow_2 * math.clamp(j, 0, sideFor_2)
                    v6 = v3 > 1e-12 and math.log(v4 / v5) / v3 or (j - v11) / v4
                    v8 = v8
                        + ((v1 and u100 or Vector3.new(0, 0, 0))
                            + (v2 and u91 or Vector3.new(0, 0, 0)))
                            * v6
                end

                v11 = j
            end
        end

        return v8
    end

    local v6 = math.max(u33, u77)
    local v7 = v6 > 1e-06 and math.ceil(v6 / 0.008333333333333333 - 1e-09) or 0
    local v8 = v7 > 0 and v6 / v7 or 0
    v6 = v8 / 2
    local p = a1.p
    local v = a1.v
    local v9 = table.create(v7 + 1)
    local v10 = table.create(v7 + 1)
    v9[1] = p
    v10[1] = v

    for i = 1, v7 do
        v2 = (i - 1) * v8
        v1 = v + (Vector3.new(0, -9.806650161743164, 0) * v6 + kick(v2, v2 + v6))
        p = p + v1 * v8
        v = v1 + (Vector3.new(0, -9.806650161743164, 0) * v6 + kick(v2 + v6, v2 + v8))
        v3 = i + 1
        v4 = i + 1
        v9[v3] = p
        v10[v4] = v
    end

    u101.h = v8
    u101.n = v7
    u101.sp = v9
    u101.sv = v10
    u101.ep = p
    u101.ev = v

    return u101
end

function u45.at(a1, a2) -- Line: 215; types: a2: number
    local v1
    local launch = a1.launch
    local v2 = a2 - launch.t
    local v3 = a1.n * a1.h

    if v3 <= v2 then
        v1 = v2 - v3
        return a1.ep + a1.ev * v1
            + Vector3.new(0, -9.806650161743164, 0) * (0.5 * v1 * v1),
            a1.ev + Vector3.new(0, -9.806650161743164, 0) * v1
    end

    if v2 <= 0 then
        return launch.p, launch.v
    end

    local h = a1.h
    local v4 = v2 / h
    v2 = math.min(math.floor(v4), a1.n - 1)
    v1 = v4 - v2
    local v5 = a1.sp[v2 + 1]
    local v6 = a1.sv[v2 + 1]
    local v7 = a1.sp[v2 + 2]
    local v8 = a1.sv[v2 + 2]
    local v9 = v1 * v1
    local v10 = v1 * v1 * v1
    local v11 = 2 * v10 - 3 * v9 + 1
    local v12 = (v10 - 2 * v9 + v1) * h
    local v13 = -2 * v10 + 3 * v9
    local v14 = (v10 - v9) * h
    local v15 = (6 * v9 - 6 * v1) / h
    local v16 = 3 * v9 - 4 * v1 + 1
    local v17 = (-6 * v9 + 6 * v1) / h
    local v18 = 3 * v9 - 2 * v1

    return v5 * v11 + v6 * v12 + v7 * v13 + v8 * v14,
        v5 * v15 + v6 * v16 + v7 * v17 + v8 * v18
end

function u45.mass(a1, a2) -- Line: 236; types: a2: number
    local v1 = a2 - a1.launch.t
    return a1.m0 - a1.mainFlow * math.clamp(v1, 0, a1.mainFor)
        - a1.sideFlow * math.clamp(v1, 0, a1.sideFor),
        a1.fuel0 - a1.mainFlow * math.clamp(v1, 0, a1.mainFor),
        a1.rcs0 - a1.sideFlow * math.clamp(v1, 0, a1.sideFor)
end

function u45.burning(a1, a2) -- Line: 242; types: a2: number
    local v1 = a2 - a1.launch.t
    local v2 = false

    if v1 >= 0 then
        v2 = v1 < a1.mainFor
    end

    return v2
end

function u45.steer(a1, a2, a3, a4, a5)
    -- Line: 247
    -- upvalues: u45 (val)
    -- types: a2: number, a3: vector, a4: number, a5: vector
    local launch = a1.launch
    local v1, v2 = u45.at(a1, a2)
    local v3, v4, v5 = u45.mass(a1, a2)
    local v6 = {
        id = launch.id,
        owner = launch.owner,
        t = a2,
        p = v1,
        v = v2,
        dir = a5,
    }
    local born = launch.born or launch.t
    v6.born = born
    v6.mass = v3
    v6.fuel = v4
    v6.rcs = v5
    v6.side = a3
    v6.sideFor = a4

    return v6
end

local function within(a1, a2, a3) -- Line: 258; types: a1: vector, a2: vector, a3: number
    if math.acos((math.clamp(a1:Dot(a2), -1, 1))) <= a3 then
        return a2
    end

    local v1 = a1:Cross(a2)

    if v1.Magnitude < 1e-06 then
        return a1
    end

    return (CFrame.fromAxisAngle(v1.Unit, a3)):VectorToWorldSpace(a1).Unit
end

u45.within = within

function u45.aim(a1, a2, a3, a4)
    -- Line: 272
    -- upvalues: within (val), u49 (val)
    -- types: a1: vector, a2: vector, a3: vector, a4: number
    local v1 = within(a1, a2, u49.gimbal)
    local v2 = math.acos((math.clamp(a3:Dot(v1), -1, 1)))
    local v3 = u49.track * a4

    if v2 <= v3 then
        return v1
    end

    v2 = a3:Cross(v1)

    if v2.Magnitude < 1e-06 then
        return v1
    end

    return (within(a1, (CFrame.fromAxisAngle(v2.Unit, v3)):VectorToWorldSpace(a3).Unit, u49.gimbal))
end

function u45.sun(a1) -- Line: 287; upvalues: Lighting (val); types: a1: vector
    local SunDirection = Lighting:GetSunDirection()
    local v1 = false

    if 0 < SunDirection.Y then
        v1 = 0.9824503977255098 <= (a1:Dot(SunDirection))
    end

    return v1
end

local function bodyOf(a1) -- Line: 294; upvalues: Workspace (val); types: a1: userdata
    local v1 = a1
    local Parent = a1.Parent

    while Parent do
        if Parent == Workspace then
            break
        end

        if Parent:IsA("Model") then
            v1 = Parent
        end

        Parent = Parent.Parent
    end

    return v1
end

local function heatTags() -- Line: 307; upvalues: Workspace (val)
    local v1 = {"IRTarget"}
    local Attribute = Workspace:GetAttribute("IKHeatTags")

    if typeof(Attribute) == "string" then
        for i in Attribute:gmatch("[^,%s]+") do
            table.insert(v1, i)
        end
    end

    return v1
end

local u75 = setmetatable(
    {},
    {__mode = "k"}
)

function u45.sources(a1)
    -- Line: 320
    -- upvalues: Workspace (val), u75 (val), heatTags (val), CollectionService (val), bodyOf (val)
    -- types: a1: userdata?
    local Attribute_2, Humanoid, HumanoidRootPart, Position, Position_2, u244, v1, v2
    local Attribute = Workspace:GetAttribute("StudsPerMetre")

    if typeof(Attribute) ~= "number" or not (Attribute > 0) then
        u244 = 3.5714
    else
        u244 = Attribute

        if not u244 then
            u244 = 3.5714
        end
    end

    local u247 = {}

    local function add(a1, a2, a3, a4, a5)
        -- Line: 323
        -- upvalues: u244 (val), u75 (upval), u247 (val)
        -- types: a1: userdata, a2: vector, a3: number, a4: vector?, a5: userdata?
        local v1 = a2 / u244

        if not a4 then
            local v2 = u75[a1]
            local v3 = os.clock()

            if not v2 then
                if not v2 then
                    a4 = Vector3.new(0, 0, 0)
                    u75[a1] = {p = v1, v = a4, t = v3}
                else
                    a4 = v2.v
                end
            elseif 0.05 < v3 - v2.t then
                a4 = v2.v:Lerp((v1 - v2.p) / (v3 - v2.t), 0.5)
                u75[a1] = {p = v1, v = a4, t = v3}
            elseif not v2 then
                a4 = Vector3.new(0, 0, 0)
                u75[a1] = {p = v1, v = a4, t = v3}
            else
                a4 = v2.v
            end
        end

        table.insert(
            u247,
            {
                key = a1,
                body = a5 or a1,
                point = v1,
                temp = a3,
                velocity = a4,
            }
        )
    end

    for i, j in Workspace:GetChildren() do
        if j:IsA("Model") and j ~= a1 then
            Humanoid = j:FindFirstChildOfClass("Humanoid")
            HumanoidRootPart = Humanoid

            if HumanoidRootPart then
                HumanoidRootPart = false

                if 0 < Humanoid.Health then
                    HumanoidRootPart = j:FindFirstChild("HumanoidRootPart") or j.PrimaryPart
                end
            end

            if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
                Position_2 = HumanoidRootPart.Position
                v1 = not HumanoidRootPart.Anchored
                    and HumanoidRootPart.AssemblyLinearVelocity / u244
                    or nil

                add(j, Position_2, 40, v1)
            end
        end
    end

    local v3 = {}

    for k, n in heatTags() do
        for m, i5 in CollectionService:GetTagged(n) do
            if not v3[i5] and i5:IsDescendantOf(Workspace) then
                if not a1 or not i5:IsDescendantOf(a1) then
                    v3[i5] = true
                    v1 = bodyOf(i5)
                    Attribute_2 = i5:GetAttribute("Heat")
                    Position = i5:IsA("BasePart") and i5.Position
                        or i5:IsA("Model") and i5:GetPivot().Position or nil

                    if Position and v1:GetAttribute("Dead") ~= true then
                        v2 = not (typeof(Attribute_2) ~= "number") and Attribute_2 or 3000
                        add(i5, Position, v2, nil, v1)
                    end
                end
            end
        end
    end

    return u247
end

function u45.where(a1) -- Line: 367; types: a1: userdata
    if a1:IsA("Model") then
        local HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart")
        return HumanoidRootPart and HumanoidRootPart:IsA("BasePart") and HumanoidRootPart.Position
            or a1:GetPivot().Position
    end

    if a1:IsA("BasePart") then
        return a1.Position
    end

    return nil
end

local u80 = RaycastParams.new()
u80.FilterType = Enum.RaycastFilterType.Exclude

function u45.strength(a1, a2, a3, a4)
    -- Line: 381
    -- upvalues: u49 (val), Workspace (val), u80 (val), Space (val)
    -- types: a1: vector, a2: vector, a4: table
    local v1 = a3.point - a1
    local Magnitude = v1.Magnitude

    if not (Magnitude < 0.5) and not (u49.range < Magnitude) then
        local v2 = a2:Dot(v1 / Magnitude)

        if not (v2 < math.cos(u49.fov)) then
            local Attribute = Workspace:GetAttribute("StudsPerMetre")
            v2 = not (typeof(Attribute) ~= "number") and Attribute > 0 and Attribute or 3.5714
            local v3 = table.clone(a4)

            table.insert(v3, a3.body or a3.key)

            u80.FilterDescendantsInstances = v3

            if Space.cast(a1 * v2, v1 * v2, u80) then
                return 0
            end

            return u49.sensitivity * a3.temp / (Magnitude * Magnitude)
        end
    end

    return 0
end

function u45.scan(a1, a2, a3, a4) -- Line: 399; upvalues: u45 (val); types: a1: vector, a2: vector, a4: table
    local v1
    local v2 = nil
    local v3 = 1

    for i, j in a3 do
        v1 = u45.strength(a1, a2, j, a4)

        if v3 <= v1 then
            v2 = j
            v3 = v1
        end
    end

    return v2, v2 and v3 or 0
end

function u45.command(a1, a2, a3, a4, a5)
    -- Line: 412
    -- upvalues: u49 (val), u46 (val)
    -- types: a1: number, a2: vector, a3: vector, a4: vector, a5: vector
    local v1 = a4 - a2
    local v2 = a5 - a3
    local v3 = v2:Dot(v2)

    if v3 < 1e-06 then
        return Vector3.new(0, 0, 0), true
    end

    local v4 = -v1:Dot(v2) / v3

    if v4 <= 0 then
        return Vector3.new(0, 0, 0), false
    end

    v2 = (v1 + v2 * v4 - Vector3.new(0, -9.806650161743164, 0) * (0.5 * v4 * v4))
        * (u49.gain * a1 / (v4 * v4))

    if u46.rcs.thrust < v2.Magnitude then
        v2 = v2.Unit * u46.rcs.thrust
    end

    return v2, true
end

local function victimOf(a1) -- Line: 434; types: a1: userdata?
    local Humanoid
    local v1 = a1 and a1:FindFirstAncestorOfClass("Model")

    if a1 and a1:IsA("Model") then
        v1 = a1
    end

    while v1 do
        Humanoid = v1:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            return v1, Humanoid
        end

        v1 = v1:FindFirstAncestorOfClass("Model")
    end

    return nil, nil
end

local function irTargetOf(a1) -- Line: 449; upvalues: Workspace (val), CollectionService (val); types: a1: userdata?
    local Parent = a1

    while Parent do
        if Parent == Workspace then
            break
        end

        if CollectionService:HasTag(Parent, "IRTarget") then
            return Parent
        end

        Parent = Parent.Parent
    end

    return nil
end

function u45.server(a1, a2)
    -- Line: 460
    -- upvalues: Workspace (val), u45 (val), u46 (val), within (val), u49 (val), RunService (val), Space (val)
    -- upvalues: victimOf (val), irTargetOf (val), Players (val)
    -- types: a2: function
    local IKLaunch = a1.IKLaunch
    local IKMissile = a1.IKMissile
    local u4 = {}
    local u5 = 0
    local u6 = {}

    local function boom(a1, a2, a3)
        -- Line: 466
        -- upvalues: u4 (val), IKMissile (val)
        -- types: a2: vector, a3: boolean
        u4[a1] = nil
        IKMissile:FireAllClients("boom", a1, a2, a3)
    end

    local function ammoOf(a1) -- Line: 471
        local Attribute = a1:GetAttribute("Ammo")

        if typeof(Attribute) ~= "number" then
            a1:SetAttribute("Ammo", 1)
        end

        return Attribute
    end

    local function reload(a1, a2) -- Line: 480; upvalues: Workspace (upval), u45 (upval)
        local Attribute = a2:GetAttribute("ReloadTime")
        local v1 = not (typeof(Attribute) ~= "number") and Attribute or 3.5
        local u16 = Workspace:GetServerTimeNow() + v1

        a2:SetAttribute("ReloadEnd", u16)

        task.delay(
            v1,
            function() -- Line: 484; upvalues: a2 (val), u16 (val), u45 (upval), a1 (val), Workspace (upval)
                if (a2:GetAttribute("ReloadEnd")) ~= u16 then
                    return
                end

                a2:SetAttribute("ReloadEnd", nil)

                if (u45.held(a1.Character)) == a2 or not a2:IsDescendantOf(Workspace) then
                    a2:SetAttribute("Ammo", 1)
                end
            end
        )
    end

    IKLaunch.OnServerEvent:Connect(function(a1, a2_2, a3, a4, a5)
        -- Line: 496
        -- upvalues: u45 (upval), a2 (val), Workspace (upval), u6 (val), reload (val), u46 (upval), u5 (ref)
        -- upvalues: within (upval), u49 (upval), u4 (val), IKMissile (val)
        if a2_2 == "fire"
            and typeof(a3) == "Vector3"
            and typeof(a4) == "Vector3"
            and typeof(a5) == "Vector3" then
            local Character = a1.Character
            local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
            local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
            local v1 = u45.held(Character)

            if HumanoidRootPart and Humanoid and 0 < Humanoid.Health and v1 then
                if 0.5 <= a4.Magnitude
                    and a4.Magnitude <= 1.5
                    and 0.5 <= a5.Magnitude
                    and a5.Magnitude <= 1.5
                    and a3 == a3 then
                    local Magnitude = (a3 - HumanoidRootPart.Position).Magnitude

                    if 8 * a2(Character) < Magnitude then
                        return
                    end

                    local v2 = Workspace:GetServerTimeNow()
                    local Attribute = v1:GetAttribute("ReloadEnd")

                    if typeof(Attribute) == "number" and v2 < Attribute then
                        return
                    end

                    local Attribute_2 = v1:GetAttribute("Ammo")

                    if typeof(Attribute_2) ~= "number" then
                        v1:SetAttribute("Ammo", 1)
                    end

                    if not (Attribute_2 <= 0) then
                        local v3 = v2 - (u6[a1] or (-1 / 0))

                        if not (v3 < 0.5) then
                            u6[a1] = v2
                            v1:SetAttribute("Ammo", 0)
                            reload(a1, v1)

                            local Attribute_3 = Workspace:GetAttribute("StudsPerMetre")
                            local v4 = not (typeof(Attribute_3) ~= "number")
                                and Attribute_3 > 0 and Attribute_3
                                or 3.5714
                            local Unit = a4.Unit
                            v3 = Random.new()
                            local v5 = u46.spread * math.sqrt((v3:NextNumber()))
                            local v6 = v3:NextNumber() * 2 * 3.141592653589793
                            local Unit_2 = Unit:Cross(if not ((math.abs(Unit.Y)) < 0.9) then Vector3.new(1, 0, 0) else Vector3.new(0, 1, 0)).Unit
                            local v7 = Unit:Cross(Unit_2)
                            local Unit_3 = (Unit * math.cos(v5) + (Unit_2 * math.cos(v6) + v7 * math.sin(v6)) * math.sin(v5)).Unit
                            u5 = u5 + 1
                            v7 = {
                                id = a1.UserId .. ":" .. u5,
                                owner = a1.UserId,
                                t = v2,
                                p = a3 / v4,
                                v = HumanoidRootPart.AssemblyLinearVelocity / v4
                                    + Unit_3 * u46.eject,
                                dir = Unit_3,
                            }
                            v6 = nil
                            v5 = within(Unit_3, a5.Unit, u49.gimbal)

                            if not u45.sun(v5) then
                                local v8 = u45.scan(
                                    v7.p,
                                    v5,
                                    u45.sources(Character),
                                    {Character, v1}
                                )

                                if v8 then
                                    v6 = {
                                        target = v8.key,
                                        point = v8.point,
                                        velocity = v8.velocity,
                                        next = v2 + u49.every,
                                    }
                                end
                            end

                            u4[v7.id] = {
                                path = u45.path(v7),
                                guide = v6,
                                last = v2,
                                shooter = Character,
                                player = a1,
                                item = v1,
                            }
                            IKMissile:FireAllClients("launch", v7, Character)
                        end
                    end
                end
            end
        end
    end)

    local u17 = RaycastParams.new()
    u17.FilterType = Enum.RaycastFilterType.Exclude

    RunService.Heartbeat:Connect(function()
        -- Line: 550
        -- upvalues: u4 (val), Workspace (upval), u49 (upval), u45 (upval), within (upval), IKMissile (val), u46 (upval)
        -- upvalues: u17 (val), Space (upval), victimOf (upval), irTargetOf (upval)
        local Instance_2, Magnitude, born, dir, err, every, guide, guide_2, key, last, next_2, path, point, success,
            v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, velocity

        if next(u4) == nil then
            return
        end

        local ServerTimeNow = Workspace:GetServerTimeNow()
        local Attribute = Workspace:GetAttribute("StudsPerMetre")
        local v12 = not (typeof(Attribute) ~= "number") and Attribute > 0 and Attribute or 3.5714
        local v13 = {}
        local v14 = nil
        local v15 = nil

        for i, j in u4, v14, v15 do
            path = j.path
            guide = j.guide

            if guide and guide.next <= ServerTimeNow then
                every = u49.every
                next_2 = every < ServerTimeNow - guide.next and ServerTimeNow or guide.next
                v2 = next_2 - (guide.next - every)
                guide.next = next_2 + every
                v3, v4 = u45.at(path, next_2)
                v5 = u45.burning(path, next_2)
                v6 = v4 - guide.velocity
                dir = if v5 then
                    path.launch.dir or v6.Unit
                else
                    v6.Magnitude < 0.001 and path.launch.dir or v6.Unit
                v6 = guide.point + guide.velocity * v2
                v5 = v6 - v3
                v7 = within
                v8 = dir
                v2 = v7(v8, 0.001 < v5.Magnitude and v5.Unit or dir, u49.gimbal)

                if not u45.sun(v2) then
                    v5 = v13[j.shooter]

                    if not v5 then
                        v5 = u45.sources(j.shooter)
                        v13[j.shooter] = v5
                    end

                    v7 = u45.scan(
                        v3,
                        v2,
                        v5,
                        {j.shooter, j.item}
                    )

                    if not v7 then
                        guide.lost = guide.lost or next_2

                        if 0.35 <= next_2 - guide.lost then
                            j.guide = nil
                        end

                        guide.point = v6
                    else
                        key = v7.key
                        point = v7.point
                        velocity = v7.velocity
                        guide.target = key
                        guide.point = point
                        guide.velocity = velocity
                        guide.lost = nil
                    end

                    if j.guide then
                        v8, v9 = u45.command(u45.mass(path, next_2), v3, v4, guide.point, guide.velocity)

                        if not v9 then
                            j.guide = nil
                        else
                            j.path = u45.path(u45.steer(path, next_2, v8, every, dir))
                            IKMissile:FireAllClients("launch", j.path.launch, j.shooter)
                        end
                    end
                else
                    j.guide = nil
                end
            end

            last = j.last
            v1 = math.min(ServerTimeNow, path.ends)
            v11 = false

            if last < v1 then
                v2 = u45.at(path, last)
                v3, v4 = u45.at(path, v1)
                j.last = v1
                born = path.launch.born or path.launch.t
                v6 = {j.item}

                if v1 - born < u46.arm and j.shooter then
                    table.insert(v6, j.shooter)
                end

                u17.FilterDescendantsInstances = v6
                v6 = (v3 - v2) * v12
                v5 = nil

                if 0.0001 < v6.Magnitude then
                    v5 = Space.sphere(v2 * v12, u46.radius * 2 * v12, v6, u17)
                end

                Instance_2 = nil
                v7 = nil

                if v5 then
                    Instance_2 = v5.Instance
                    v7 = v5.Position / v12
                end

                guide_2 = j.guide

                if not v7 and guide_2 then
                    v5 = v3 - v2
                    v8 = v5:Dot(v5)
                    v9 = v8 > 1e-09
                        and math.clamp((guide_2.point - v2):Dot(v5) / v8, 0, 1)
                        or 0
                    v8 = v2 + v5 * v9

                    if (v8 - guide_2.point).Magnitude <= 1 then
                        Instance_2 = guide_2.target
                        v7 = v8
                    end
                end

                if v7 then
                    v6 = false
                    v8, v9 = victimOf(Instance_2)

                    if v9 and v8 and 0 < v9.Health then
                        v3 = v8:FindFirstChild("HumanoidRootPart")
                        Magnitude = (v4 - (v3 and v3:IsA("BasePart") and v3.AssemblyLinearVelocity / v12 or Vector3.new(0, 0, 0))).Magnitude
                        v10 = u45.mass(path, v1)

                        v9:TakeDamage(u46.kinetic * 0.5 * v10 * Magnitude * Magnitude / 1000)

                        v6 = true
                    end

                    v8 = irTargetOf(Instance_2)

                    if v8 then
                        v8:SetAttribute("Hit", ServerTimeNow)

                        v6 = true
                    end

                    if not v9 and Instance_2 and u45.strike and j.player.Parent then
                        success, err = pcall(u45.strike, j.player, Instance_2, v7 * v12, v4 * v12, j.item)

                        if not success then
                            warn("[CharacterIK] Launcher.strike: " .. tostring(err))
                        elseif err == true then
                            v6 = true
                        end
                    end

                    v10 = v7 * v12
                    u4[i] = nil

                    IKMissile:FireAllClients("boom", i, v10, v6)

                    v11 = true
                end
            end

            if not v11 and path.ends <= ServerTimeNow then
                v2 = u45.at(path, path.ends) * v12
                u4[i] = nil

                IKMissile:FireAllClients("boom", i, v2, false)
            end
        end
    end)

    Players.PlayerRemoving:Connect(function(a1) -- Line: 670; upvalues: u6 (val)
        u6[a1] = nil
    end)
end

local u91 = nil

local function folder() -- Line: 678; upvalues: u91 (ref), Workspace (val)
    if not u91 or not u91.Parent then
        u91 = Instance.new("Folder")
        u91.Name = "IKMissiles"
        u91.Parent = Workspace
    end

    return u91
end

local function fxPart(a1, a2, a3) -- Line: 687; types: a1: vector, a2: userdata, a3: boolean?
    local Part = Instance.new("Part")
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanTouch = false
    Part.CanQuery = false
    Part.CastShadow = false
    Part.Material = a3 and Enum.Material.Neon or Enum.Material.SmoothPlastic
    Part.Color = a2
    Part.Size = a1

    return Part
end

local function missileModel() -- Line: 697; upvalues: Workspace (val), u46 (val), u91 (ref)
    local v1, v2, v3, v4
    local Attribute = Workspace:GetAttribute("StudsPerMetre")
    local v5 = not (typeof(Attribute) ~= "number") and Attribute > 0 and Attribute or 3.5714
    local v6 = u46.length * v5
    local v7 = u46.radius * v5
    local Model = Instance.new("Model")
    Model.Name = "Missile"
    local v8 = Vector3.new(v6, v7 * 2, v7 * 2)
    local v9, v10 = Color3.fromRGB(214, 214, 206)
    local v11 = Instance.new("Part")
    v11.Anchored = true
    v11.CanCollide = false
    v11.CanTouch = false
    v11.CanQuery = false
    v11.CastShadow = false
    v11.Material = v10 and Enum.Material.Neon or Enum.Material.SmoothPlastic
    v11.Color = v9
    v11.Size = v8
    v11.Shape = Enum.PartType.Cylinder
    v11.Parent = Model
    v8 = Vector3.new(v7 * 2, v7 * 2, v7 * 2)
    v9, v10 = Color3.fromRGB(60, 60, 64)
    v6 = Instance.new("Part")
    v6.Anchored = true
    v6.CanCollide = false
    v6.CanTouch = false
    v6.CanQuery = false
    v6.CastShadow = false
    v6.Material = v10 and Enum.Material.Neon or Enum.Material.SmoothPlastic
    v6.Color = v9
    v6.Size = v8
    v6.Shape = Enum.PartType.Ball
    v6.Parent = Model
    v8 = {}

    for i = 0, 3 do
        v1 = Vector3.new(v7 * 0.15, v7 * 3.2, v7 * 2.2)
        v2, v3 = Color3.fromRGB(190, 190, 184)
        v4 = Instance.new("Part")
        v4.Anchored = true
        v4.CanCollide = false
        v4.CanTouch = false
        v4.CanQuery = false
        v4.CastShadow = false
        v4.Material = v3 and Enum.Material.Neon or Enum.Material.SmoothPlastic
        v4.Color = v2
        v4.Size = v1
        v4.Parent = Model
        v1 = i + 1
        v8[v1] = {part = v4, a = i * 3.141592653589793 / 2}
    end

    v10 = Vector3.new(v7 * 1.6, v7 * 1.6, v7 * 6)
    local v12 = Color3.fromRGB(240, 244, 255)
    v9 = Instance.new("Part")
    v9.Anchored = true
    v9.CanCollide = false
    v9.CanTouch = false
    v9.CanQuery = false
    v9.CastShadow = false
    v9.Material = Enum.Material.Neon or Enum.Material.SmoothPlastic
    v9.Color = v12
    v9.Size = v10
    v9.Parent = Model
    local PointLight = Instance.new("PointLight")
    PointLight.Color = Color3.fromRGB(255, 220, 170)
    PointLight.Brightness = 3
    PointLight.Range = 16
    PointLight.Parent = v9
    local Attachment = Instance.new("Attachment")
    Attachment.Position = Vector3.new(0, 0, v7 * 3)
    Attachment.Parent = v9
    v7 = Instance.new("ParticleEmitter")
    v7.Color = ColorSequence.new(Color3.fromRGB(225, 225, 222))
    v7.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35), (NumberSequenceKeypoint.new(1, 1))})
    v7.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, v5 * 0.4 / 3.57),
        (NumberSequenceKeypoint.new(1, v5 * 3.2 / 3.57)),
    })
    v7.Lifetime = NumberRange.new(2.5, 4)
    v7.Rate = 140
    v7.Speed = NumberRange.new(0.5, 1.5)
    v7.SpreadAngle = Vector2.new(10, 10)
    v7.Drag = 1.5
    v7.LockedToPart = false
    v7.Parent = Attachment

    if not u91 or not u91.Parent then
        u91 = Instance.new("Folder")
        u91.Name = "IKMissiles"
        u91.Parent = Workspace
    end

    Model.Parent = u91

    return {
        model = Model,
        body = v11,
        nose = v6,
        fins = v8,
        flame = v9,
        light = PointLight,
        smoke = v7,
    }
end

local function placeMissile(a1, a2, a3, a4)
    -- Line: 739
    -- upvalues: Workspace (val), u46 (val)
    -- types: a2: vector, a3: vector, a4: boolean
    local Attribute = Workspace:GetAttribute("StudsPerMetre")
    local v1 = not (typeof(Attribute) ~= "number") and Attribute > 0 and Attribute or 3.5714
    local v2 = u46.length * v1
    local v3 = u46.radius * v1
    v1 = CFrame.lookAt(a2, a2 + a3)
    a1.body.CFrame = v1 * CFrame.Angles(0, 1.5707963267948966, 0)
    a1.nose.CFrame = v1 * CFrame.new(0, 0, -v2 / 2)

    for i, j in a1.fins do
        j.part.CFrame = v1 * CFrame.Angles(0, 0, j.a)
            * CFrame.new(0, v3 * 1.4, v2 / 2 - v3 * 1.3)
    end

    a1.flame.CFrame = v1 * CFrame.new(0, 0, v2 / 2 + v3 * 3.2)
    local v4 = if not a4 then 1 else 0.05
    a1.flame.Transparency = v4
    a1.light.Enabled = a4
    a1.smoke.Enabled = a4
end

local function explosion(a1)
    -- Line: 754
    -- upvalues: Workspace (val), u46 (val), u91 (ref), RunService (val)
    -- types: a1: vector
    local u11
    local Attribute = Workspace:GetAttribute("StudsPerMetre")

    if typeof(Attribute) ~= "number" or not (Attribute > 0) then
        u11 = 3.5714
    else
        u11 = Attribute

        if not u11 then
            u11 = 3.5714
        end
    end

    local v1 = Vector3.new(1, 1, 1) * u46.burst * u11 * 0.4
    local v2 = Color3.fromRGB(255, 196, 110)
    local u27 = Instance.new("Part")
    u27.Anchored = true
    u27.CanCollide = false
    u27.CanTouch = false
    u27.CanQuery = false
    u27.CastShadow = false
    u27.Material = Enum.Material.Neon or Enum.Material.SmoothPlastic
    u27.Color = v2
    u27.Size = v1
    u27.Shape = Enum.PartType.Ball
    u27.CFrame = CFrame.new(a1)
    local PointLight = Instance.new("PointLight")
    PointLight.Color = Color3.fromRGB(255, 190, 120)
    PointLight.Brightness = 6
    PointLight.Range = 30
    PointLight.Parent = u27
    local Attachment = Instance.new("Attachment")
    Attachment.Parent = u27
    local ParticleEmitter = Instance.new("ParticleEmitter")
    ParticleEmitter.Enabled = false
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(70, 66, 62))
    ParticleEmitter.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2), (NumberSequenceKeypoint.new(1, 1))})
    ParticleEmitter.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5), (NumberSequenceKeypoint.new(1, 7))})
    ParticleEmitter.Lifetime = NumberRange.new(1.5, 2.5)
    ParticleEmitter.Speed = NumberRange.new(4, 10)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.Drag = 3
    ParticleEmitter.Parent = Attachment
    local ParticleEmitter_2 = Instance.new("ParticleEmitter")
    ParticleEmitter_2.Enabled = false
    ParticleEmitter_2.Color = ColorSequence.new(Color3.fromRGB(255, 214, 140), Color3.fromRGB(255, 120, 40))
    ParticleEmitter_2.LightEmission = 1
    ParticleEmitter_2.Size = NumberSequence.new(0.15, 0)
    ParticleEmitter_2.Lifetime = NumberRange.new(0.3, 0.7)
    ParticleEmitter_2.Speed = NumberRange.new(25, 50)
    ParticleEmitter_2.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter_2.Acceleration = Vector3.new(0, -40, 0)
    ParticleEmitter_2.Drag = 2
    ParticleEmitter_2.Parent = Attachment

    if not u91 or not u91.Parent then
        u91 = Instance.new("Folder")
        u91.Name = "IKMissiles"
        u91.Parent = Workspace
    end

    u27.Parent = u91
    ParticleEmitter:Emit(14)
    ParticleEmitter_2:Emit(24)

    local u166 = os.clock()
    local u167 = nil
    u167 = (RunService.RenderStepped:Connect(function()
        -- Line: 792
        -- upvalues: u166 (val), u27 (val), PointLight (val), u167 (ref), u46 (upval), u11 (val)
        local v1 = (os.clock() - u166) / 0.35

        if not (v1 >= 1) then
            u27.Size = Vector3.new(1, 1, 1) * u46.burst * u11 * (0.4 + 1.6 * v1)
            u27.Transparency = v1
            PointLight.Brightness = 6 * (1 - v1)

            return
        end

        u27.Transparency = 1
        PointLight.Enabled = false

        u167:Disconnect()

        task.delay(
            3,
            function() -- Line: 798; upvalues: u27 (upval)
                u27:Destroy()
            end
        )
    end))
end

local function backblast(a1) -- Line: 810; upvalues: u45 (val), Workspace (val), u91 (ref); types: a1: userdata
    local Attachment, ParticleEmitter, v1, v2
    local v3, v4 = u45.mouth(a1)
    local Attribute = Workspace:GetAttribute("StudsPerMetre")
    local v5 = not (typeof(Attribute) ~= "number") and Attribute > 0 and Attribute or 3.5714
    local Pivot = a1:IsA("Model") and a1:GetPivot() or a1.CFrame
    local v6 = {{v3, v4, 8}, {Pivot * Vector3.new(0, 0, 2.700000047683716), -v4, 18}}
    local v7 = nil
    local v8 = nil

    for i, j in v6, v7, v8 do
        v1 = Vector3.new(0.5, 0.5, 0.5) * v5 / 3.57
        v2 = Color3.fromRGB(255, 210, 150)
        local u69 = Instance.new("Part")
        u69.Anchored = true
        u69.CanCollide = false
        u69.CanTouch = false
        u69.CanQuery = false
        u69.CastShadow = false
        u69.Material = Enum.Material.Neon or Enum.Material.SmoothPlastic
        u69.Color = v2
        u69.Size = v1
        u69.Shape = Enum.PartType.Ball
        u69.CFrame = CFrame.new(j[1] + j[2] * 0.3)
        Attachment = Instance.new("Attachment")
        Attachment.Parent = u69
        ParticleEmitter = Instance.new("ParticleEmitter")
        ParticleEmitter.Enabled = false
        ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(200, 198, 194))
        ParticleEmitter.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3), (NumberSequenceKeypoint.new(1, 1))})
        ParticleEmitter.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6), (NumberSequenceKeypoint.new(1, 3.5))})
        ParticleEmitter.Lifetime = NumberRange.new(0.8, 1.6)
        ParticleEmitter.Speed = NumberRange.new(6, 16)
        ParticleEmitter.SpreadAngle = Vector2.new(18, 18)
        ParticleEmitter.Drag = 4
        ParticleEmitter.EmissionDirection = Enum.NormalId.Front
        ParticleEmitter.Parent = Attachment

        if not u91 or not u91.Parent then
            u91 = Instance.new("Folder")
            u91.Name = "IKMissiles"
            u91.Parent = Workspace
        end

        u69.Parent = u91
        Attachment.WorldCFrame = CFrame.lookAt(u69.Position, u69.Position + j[2])

        ParticleEmitter:Emit(j[3])

        task.delay(
            0.06,
            function() -- Line: 834; upvalues: u69 (val)
                u69.Transparency = 1
            end
        )

        task.delay(
            2,
            function() -- Line: 837; upvalues: u69 (val)
                u69:Destroy()
            end
        )
    end
end

local function hud(a1) -- Line: 845
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "IKLauncher"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.DisplayOrder = 5
    ScreenGui.Enabled = false
    local v1 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold)
    local v2 = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.SemiBold)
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
    TextLabel.Size = UDim2.fromOffset(40, 40)
    TextLabel.FontFace = v1
    TextLabel.TextSize = 34
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Text = "1"
    TextLabel.Parent = Frame
    v1 = Instance.new("TextLabel")
    v1.BackgroundTransparency = 1
    v1.Position = UDim2.fromOffset(44, 18)
    v1.Size = UDim2.fromOffset(40, 24)
    v1.FontFace = v2
    v1.TextSize = 20
    v1.TextColor3 = Color3.fromRGB(170, 170, 175)
    v1.TextXAlignment = Enum.TextXAlignment.Left
    v1.Text = "/ 1"
    v1.Parent = Frame
    v1 = Instance.new("TextLabel")
    v1.Name = "Note"
    v1.BackgroundTransparency = 1
    v1.Position = UDim2.fromOffset(14, 42)
    v1.Size = UDim2.fromOffset(142, 16)
    v1.FontFace = v2
    v1.TextSize = 15
    v1.TextColor3 = Color3.fromRGB(170, 170, 175)
    v1.TextXAlignment = Enum.TextXAlignment.Left
    v1.Text = "IR"
    v1.Parent = Frame
    v2 = Instance.new("Frame")
    v2.BorderSizePixel = 0
    v2.BackgroundColor3 = Color3.fromRGB(255, 196, 64)
    v2.Position = UDim2.new(0, 0, 1, -3)
    v2.Size = UDim2.new(0, 0, 0, 3)
    v2.Parent = Frame
    local v3 = Instance.new("Frame")
    v3.Name = "Seeker"
    v3.AnchorPoint = Vector2.new(0.5, 0.5)
    v3.BackgroundTransparency = 1
    v3.Visible = false
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0.5, 0)
    UICorner.Parent = v3
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.new(1, 1, 1)
    UIStroke.Thickness = 1.5
    UIStroke.Transparency = 0.15
    UIStroke.Parent = v3
    v3.Parent = ScreenGui
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "Lock"
    Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_2.BackgroundTransparency = 1
    Frame_2.Size = UDim2.fromOffset(34, 34)
    Frame_2.Visible = false
    local UIStroke_2 = Instance.new("UIStroke")
    UIStroke_2.Color = Color3.fromRGB(255, 196, 64)
    UIStroke_2.Thickness = 2
    UIStroke_2.Parent = Frame_2
    Frame_2.Parent = ScreenGui
    local Frame_3 = Instance.new("Frame")
    Frame_3.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_3.Position = UDim2.fromScale(0.5, 0.5)
    Frame_3.Size = UDim2.fromOffset(3, 3)
    Frame_3.BorderSizePixel = 0
    Frame_3.BackgroundColor3 = Color3.new(1, 1, 1)
    Frame_3.Visible = false
    Frame_3.Parent = ScreenGui
    ScreenGui.Parent = a1:WaitForChild("PlayerGui")

    return {
        gui = ScreenGui,
        count = TextLabel,
        note = v1,
        bar = v2,
        circle = v3,
        ring = UIStroke,
        lock = Frame_2,
        dot = Frame_3,
    }
end

function u45.client()
    -- Line: 939
    -- upvalues: Players (val), hud (val), Net (val), missileModel (val), u45 (val), backblast (val), u44 (val)
    -- upvalues: explosion (val), RunService (val), Workspace (val), placeMissile (val), u91 (ref), Space (val)
    -- upvalues: u49 (val), within (val)
    local LocalPlayer = Players.LocalPlayer
    local UserInputService = game:GetService("UserInputService")
    local u9 = hud(LocalPlayer)
    local u10 = {}
    local u11 = false
    local u12 = false
    local u13 = nil
    local u14 = nil
    local u15 = 0
    local u16 = nil
    local u17 = nil
    local u19 = RaycastParams.new()
    u19.FilterType = Enum.RaycastFilterType.Exclude

    local function isFire(a1) -- Line: 951
        local v1 = true

        if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
            v1 = a1.KeyCode == Enum.KeyCode.ButtonR2
        end

        return v1
    end

    UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 954; upvalues: u11 (ref), u12 (ref)
        if not a2 then
            local v1 = true

            if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                v1 = a1.KeyCode == Enum.KeyCode.ButtonR2
            end

            if v1 then
                u11 = true
                u12 = false
            end
        end
    end)

    UserInputService.InputEnded:Connect(function(a1) -- Line: 959; upvalues: u11 (ref)
        local v1 = true

        if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
            v1 = a1.KeyCode == Enum.KeyCode.ButtonR2
        end

        if v1 then
            u11 = false
        end
    end)

    task.spawn(function()
        -- Line: 965
        -- upvalues: Net (upval), u10 (val), missileModel (upval), u45 (upval), backblast (upval), u44 (upval)
        -- upvalues: explosion (upval)
        local v1

        repeat
            if not (Net.get("IKMissile")) then
                task.wait(0.5)
            end
        until v1

        v1.OnClientEvent:Connect(function(a1, a2, a3, a4)
            -- Line: 973
            -- upvalues: u10 (upval), missileModel (upval), u45 (upval), backblast (upval), u44 (upval)
            -- upvalues: explosion (upval)
            local v1

            if a1 == "launch" and type(a2) == "table" and type(a2.id) == "string" then
                v1 = u10[a2.id]

                if not v1 then
                    v1 = {draw = missileModel(), shooter = a3}
                    u10[a2.id] = v1
                    local v2 = false

                    if typeof(a3) == "Instance" then
                        v2 = u45.held(a3)
                    end

                    if v2 and not a2.born then
                        backblast(v2)

                        if u44 then
                            u44.kick(v2)
                        end
                    end
                end

                v1.path = u45.path(a2)

                return
            end

            if a1 == "boom" and typeof(a3) == "Vector3" then
                v1 = u10[a2]

                if v1 then
                    u10[a2] = nil
                    v1.draw.model:Destroy()
                end

                explosion(a3)
            end
        end)
    end)

    RunService:BindToRenderStep(
        "IKLauncher",
        Enum.RenderPriority.Camera.Value - 9,
        function(a1)
            -- Line: 1000
            -- upvalues: Workspace (upval), u10 (val), u45 (upval), placeMissile (upval), LocalPlayer (val), u9 (val)
            -- upvalues: u13 (ref), u16 (ref), u14 (ref), u19 (val), u91 (upval), Space (upval), u49 (upval), u17 (ref)
            -- upvalues: within (upval), u15 (ref), u11 (ref), u12 (ref), u44 (upval), Net (upval)
            local Unit_2, Unit_3, Unit_4, path, side, v1, v2, v3, v4, v5, v6, v7, v8
            local ServerTimeNow = Workspace:GetServerTimeNow()
            local Attribute = Workspace:GetAttribute("StudsPerMetre")
            local v9 = not (typeof(Attribute) ~= "number") and Attribute > 0 and Attribute or 3.5714
            local v10 = nil
            local v11 = nil

            for i, j in u10, v10, v11 do
                path = j.path

                if not (path.ends + 1 < ServerTimeNow) then
                    v8, v1 = u45.at(path, ServerTimeNow)
                    v2 = u45.burning(path, ServerTimeNow)
                    Unit_2 = 1 < v1.Magnitude and v1.Unit or path.launch.dir
                    v1 = ServerTimeNow - path.launch.t
                    side = path.launch.side
                    Unit_3 = Unit_2

                    if side and v1 >= 0 and v1 < path.sideFor then
                        v4 = side - Unit_2 * side:Dot(Unit_2)
                        v5 = v4.Magnitude / u45.mass(path, ServerTimeNow)

                        if v5 > 0.001 then
                            v6 = math.min(v5 * 0.010471975511965976, 0.3490658503988659)
                            Unit_3 = (Unit_2 * math.cos(v6) + v4.Unit * math.sin(v6)).Unit
                        end
                    end

                    Unit_4 = j.nose
                        and j.nose:Lerp(Unit_3, 1 - (math.exp(-10 * a1))).Unit
                        or Unit_3
                    j.nose = Unit_4

                    placeMissile(j.draw, v8 * v9, j.nose, v2)
                else
                    j.draw.model:Destroy()

                    u10[i] = nil
                end
            end

            local Character = LocalPlayer.Character
            v10 = u45.held(Character)
            u9.gui.Enabled = v10 ~= nil

            if not v10 then
                u13 = nil
                u16 = nil
                u14 = nil

                return
            end

            local CurrentCamera = Workspace.CurrentCamera
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")
            local v12 = false

            if Character:GetAttribute("IKAiming") == true then
                v12 = false

                if Humanoid ~= nil then
                    v12 = 0 < Humanoid.Health
                end
            end

            local v13 = v10:GetAttribute("Ammo")
            v13 = not (typeof(v13) ~= "number") and v13 or 1
            local Attribute_2 = v10:GetAttribute("ReloadEnd")
            v8 = false

            if typeof(Attribute_2) == "number" then
                v8 = ServerTimeNow < Attribute_2
            end

            local Round = v10:FindFirstChild("Round", true)

            if Round and Round:IsA("BasePart") then
                Round.LocalTransparencyModifier = if not (v13 > 0) then 1 else 0
            end

            v2, v3 = u45.mouth(v10)
            v1 = v2 / v9
            local LookVector = CurrentCamera.CFrame.LookVector
            v4 = {}

            if not u91 or not u91.Parent then
                u91 = Instance.new("Folder")
                u91.Name = "IKMissiles"
                u91.Parent = Workspace
            end

            v4[1] = Character
            v4[2] = v10
            v4[3] = u91
            u19.FilterDescendantsInstances = v4
            local v14 = Space.cast(CurrentCamera.CFrame.Position, LookVector * u49.range * v9, u19)
            local Position_2 = v14 and v14.Position
                or CurrentCamera.CFrame.Position + LookVector * u49.range * v9
            v14 = Position_2 - v2

            if 1 < v14.Magnitude and 0.5 < (v14.Unit:Dot(LookVector)) then
                LookVector = v14.Unit
            end

            if not v12 or not (v13 > 0) or v8 or v2 ~= v2 then
                u13 = nil
                u16 = nil
                u14 = nil
            else
                v4 = {}
                v5 = Character

                if not u91 or not u91.Parent then
                    u91 = Instance.new("Folder")
                    u91.Name = "IKMissiles"
                    u91.Parent = Workspace
                end

                v4[1] = v5
                v4[2] = v10
                v4[3] = u91
                v14 = u45.sources(Character)

                if not u16 then
                    u13 = within(v3, LookVector, u49.gimbal)
                    v5 = nil

                    if not u45.sun(u13) then
                        v5 = u45.scan(v1, u13, v14, v4)
                    end

                    if not v5 or v5.key ~= u14 then
                        u14 = v5 and v5.key or nil
                        u15 = ServerTimeNow
                    elseif 0.2 <= ServerTimeNow - u15 then
                        u16 = v5.key
                        u17 = nil
                    end
                else
                    v9 = nil

                    for k, n in v14 do
                        if n.key == u16 then
                            v9 = n
                        end
                    end

                    v5 = v9 and v9.point - v1 or nil
                    local v15 = u13 or LookVector
                    u13 = u45.aim(v3, v5 and 0.001 < v5.Magnitude and v5.Unit or v3, v15, a1)

                    if not v9
                        or u45.sun(u13)
                        or not (1 <= (u45.strength(v1, u13, v9, v4))) then
                        u17 = u17 or ServerTimeNow

                        if 0.35 <= ServerTimeNow - u17 then
                            u16 = nil
                            u17 = nil
                        end
                    else
                        u17 = nil
                    end
                end
            end

            v1 = u11 or Character:GetAttribute("IKTestFire") == true

            if v1 and not u12 and v12 and v13 > 0 and not v8 then
                if not u44 or not u44.offAim[v10] then
                    u12 = true
                    local IKLaunch = Net.get("IKLaunch")

                    if IKLaunch then
                        IKLaunch:FireServer("fire", v2, v3, u13 or LookVector)
                    end
                end
            end

            if not v1 then
                u12 = false
            end

            u9.count.Text = tostring(v13)
            v6 = if not v8 then
                if not u16 then if not v12 then "IR" else "SEEK" else "LOCK"
            else
                "RELOADING"
            u9.note.Text = v6
            local note_2 = u9.note
            v6 = u16 and Color3.fromRGB(255, 196, 64) or Color3.fromRGB(170, 170, 175)
            note_2.TextColor3 = v6
            local bar = u9.bar
            local new = UDim2.new

            if not v8 then
                v7 = 0
            else
                local v16 = Attribute_2 - ServerTimeNow
                local v17 = v10:GetAttribute("ReloadTime")
                v7 = math.clamp(1 - v16 / (not (typeof(v17) ~= "number") and v17 or 3.5), 0, 1)
                    or 0
            end

            bar.Size = new(v7, 0, 0, 3)
            u9.dot.Visible = v12

            if not u13 or not v12 then
                u9.circle.Visible = false
            else
                v3 = CurrentCamera:WorldToViewportPoint(v2 + u13 * 200)
                v1 = (math.tan(u49.fov))
                    / math.tan((math.rad(CurrentCamera.FieldOfView)) / 2)
                    * CurrentCamera.ViewportSize.Y
                    / 2
                u9.circle.Visible = 0 < v3.Z
                u9.circle.Position = UDim2.fromOffset(v3.X, v3.Y)
                u9.circle.Size = UDim2.fromOffset(v1 * 2, v1 * 2)
                local ring = u9.ring
                v6 = u16 and Color3.fromRGB(255, 196, 64) or Color3.new(1, 1, 1)
                ring.Color = v6
            end

            v2 = u16 and v12 and u45.where(u16)

            if not v2 then
                u9.lock.Visible = false
            else
                v8 = CurrentCamera:WorldToViewportPoint(v2)
                u9.lock.Visible = 0 < v8.Z
                u9.lock.Position = UDim2.fromOffset(v8.X, v8.Y)
            end

            Character:SetAttribute("IKLock", if not u16 then nil else true)
        end
    )
end

return u45