-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.FlingGuard
-- Decompile time: 110.18 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local PhysicsService = game:GetService("PhysicsService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local u26 = workspace:WaitForChild("Vehicles")

local function groupOr(a1, a2) -- Line: 56; upvalues: PhysicsService (val)
    local success, err = pcall(PhysicsService.IsCollisionGroupRegistered, PhysicsService, a1)
    return success and err and a1 or a2
end

local success, err = pcall(PhysicsService.IsCollisionGroupRegistered, PhysicsService, "9MYBODY")
local u35 = if not success then "Default" else if not err then "Default" else "9MYBODY"
local u38 = OverlapParams.new()
u38.FilterType = Enum.RaycastFilterType.Exclude
u38.RespectCanCollide = true
u38.CollisionGroup = u35
local u43 = OverlapParams.new()
u43.FilterType = Enum.RaycastFilterType.Include
u43.RespectCanCollide = false
u43.MaxParts = 1

local function setLooseFilter() -- Line: 76; upvalues: u26 (val), u38 (val)
    local v1 = {u26}
    local Projectiles = workspace:FindFirstChild("Projectiles")

    if Projectiles then
        table.insert(v1, Projectiles)
    end

    u38.FilterDescendantsInstances = v1
end

local v1 = {u26}
local Projectiles = workspace:FindFirstChild("Projectiles")

if Projectiles then
    table.insert(v1, Projectiles)
end

u38.FilterDescendantsInstances = v1
workspace.ChildAdded:Connect(function(a1) -- Line: 87; upvalues: u26 (val), u38 (val)
    if a1.Name == "Projectiles" then
        local v1 = {u26}
        local Projectiles = workspace:FindFirstChild("Projectiles")

        if Projectiles then
            table.insert(v1, Projectiles)
        end

        u38.FilterDescendantsInstances = v1
    end
end)

local u70 = {}
local u71 = {}
local u72 = {}
local u73 = {}
local u74 = {}
local u75 = {}

local function chassisOf(a1) -- Line: 99; upvalues: u26 (val)
    local Parent = a1

    while Parent do
        if Parent.Parent == u26 then
            break
        end

        Parent = Parent.Parent
    end

    return Parent
end

task.spawn(function() -- Line: 107; upvalues: ReplicatedStorage (val), u26 (val), u74 (val)
    local ReplicatorGunFX = ReplicatedStorage:WaitForChild("ReplicatorGunFX", 30)

    if not ReplicatorGunFX then
        return
    end

    ReplicatorGunFX.OnClientEvent:Connect(function(a1) -- Line: 112; upvalues: u26 (upval), u74 (upval)
        local v1 = false

        if type(a1) == "table" then
            v1 = a1[1]
        end

        if typeof(v1) == "Instance" and v1:IsA("BasePart") then
            local Parent = v1

            while Parent do
                if Parent.Parent == u26 then
                    break
                end

                Parent = Parent.Parent
            end

            local PrimaryPart = Parent and Parent.PrimaryPart
            local Parent_2 = v1.Parent
            local Parent_3 = Parent_2
                and (Parent_2:FindFirstChild("Config")
                    or Parent_2.Parent and Parent_2.Parent:FindFirstChild("Config"))
            local RecoilForce = Parent_3 and Parent_3:FindFirstChild("RecoilForce")

            if PrimaryPart and RecoilForce and type(RecoilForce.Value) == "number" then
                v1 = u74[Parent] or {}
                u74[Parent] = v1

                table.insert(
                    v1,
                    {
                        at = os.clock(),
                        dv = math.abs(RecoilForce.Value) / 15
                            / math.max(PrimaryPart.AssemblyMass, 1),
                    }
                )
            end
        end
    end)
end)

local function recoilOf(a1, a2) -- Line: 132; upvalues: u74 (val)
    local v1 = u74[a1]

    if not v1 then
        return 0
    end

    while v1[1] do
        if not (10 < a2 - v1[1].at) then
            break
        end

        table.remove(v1, 1)
    end

    local v2 = 0

    for i, v in ipairs(v1) do
        v2 = v2 + v.dv
    end

    return v2
end

local function solid(a1) -- Line: 147; upvalues: u73 (val), u75 (val), PhysicsService (val), u35 (val)
    if not a1.CanCollide and not u73[a1] then
        return false
    end

    local CollisionGroup = a1.CollisionGroup
    local v1 = u75[CollisionGroup]

    if v1 == nil then
        local success, err = pcall(PhysicsService.CollisionGroupsAreCollidable, PhysicsService, CollisionGroup, u35)
        u75[CollisionGroup] = success and err == true
    end

    return v1
end

local function isAir(a1) -- Line: 163
    if not a1:GetAttribute("heli") and not a1:GetAttribute("plane") and not a1:GetAttribute("hover") then
        local Hull = a1:FindFirstChild("Hull")
        local Model = Hull and Hull:FindFirstChildWhichIsA("Model")
        local v1 = false

        if Model ~= nil then
            v1 = true

            if Model:GetAttribute("Hover") ~= true then
                v1 = Model:FindFirstChild("Flight", true) ~= nil
            end
        end

        return v1
    end

    return true
end

local function newRep(a1) -- Line: 172
    return {
        head = 0,
        n = 0,
        part = a1,
        ts = table.create(64, 0),
        ps = table.create(64, (Vector3.new(0, 0, 0))),
        vs = table.create(64, (Vector3.new(0, 0, 0))),
    }
end

local function repsOf(a1, a2)
    -- Line: 185
    -- upvalues: u70 (val), u73 (val), u75 (val), PhysicsService (val), u35 (val), isAir (val)
    local AssemblyRootPart, CollisionGroup, err, success, v1, v2, v3, v4, v5, v6, v7
    local v8 = u70[a1]

    if v8 then
        v5 = a2 - v8.at

        if v5 < 5 then
            if v8.dirty then
                v5 = a2 - v8.at

                if not (v5 < 1) then
                    v5 = {}

                    if v8 then
                        for i, v in ipairs(v8.list) do
                            v5[v.part] = v
                        end
                    end

                    v6 = {}
                    v7 = {}
                    v2, v1 = a2, a1

                    for i2, i3 in ipairs(a1:GetDescendants()) do
                        if i3:IsA("BasePart") and not i3.Anchored then
                            if i3.CanCollide or u73[i3] then
                                CollisionGroup = i3.CollisionGroup
                                v4 = u75[CollisionGroup]

                                if v4 == nil then
                                    success, err = pcall(PhysicsService.CollisionGroupsAreCollidable, PhysicsService, CollisionGroup, u35)
                                    u75[CollisionGroup] = success and err == true
                                end

                                v3 = v4
                            else
                                v3 = false
                            end

                            if v3 then
                                AssemblyRootPart = i3.AssemblyRootPart

                                if AssemblyRootPart and not v6[AssemblyRootPart] then
                                    v6[AssemblyRootPart] = true

                                    if 2 <= AssemblyRootPart.AssemblyMass then
                                        table.insert(
                                            v7,
                                            v5[AssemblyRootPart]
                                                or {
                                                    head = 0,
                                                    n = 0,
                                                    part = AssemblyRootPart,
                                                    ts = table.create(64, 0),
                                                    ps = table.create(64, (Vector3.new(0, 0, 0))),
                                                    vs = table.create(64, (Vector3.new(0, 0, 0))),
                                                }
                                        )
                                    end
                                end
                            end
                        end
                    end

                    v8 = {list = v7, at = v2, air = isAir(v1)}
                    u70[v1] = v8

                    return v8
                end
            end

            return v8
        end
    end

    v5 = {}

    if v8 then
        for i4, j in ipairs(v8.list) do
            v5[j.part] = j
        end
    end

    v6 = {}
    v7 = {}
    v2, v1 = a2, a1

    for i5, k in ipairs(a1:GetDescendants()) do
        if k:IsA("BasePart") and not k.Anchored then
            if k.CanCollide or u73[k] then
                CollisionGroup = k.CollisionGroup
                v4 = u75[CollisionGroup]

                if v4 == nil then
                    success, err = pcall(PhysicsService.CollisionGroupsAreCollidable, PhysicsService, CollisionGroup, u35)
                    u75[CollisionGroup] = success and err == true
                end

                v3 = v4
            else
                v3 = false
            end

            if v3 then
                AssemblyRootPart = k.AssemblyRootPart

                if AssemblyRootPart and not v6[AssemblyRootPart] then
                    v6[AssemblyRootPart] = true

                    if 2 <= AssemblyRootPart.AssemblyMass then
                        table.insert(
                            v7,
                            v5[AssemblyRootPart]
                                or {
                                    head = 0,
                                    n = 0,
                                    part = AssemblyRootPart,
                                    ts = table.create(64, 0),
                                    ps = table.create(64, (Vector3.new(0, 0, 0))),
                                    vs = table.create(64, (Vector3.new(0, 0, 0))),
                                }
                        )
                    end
                end
            end
        end
    end

    v8 = {list = v7, at = v2, air = isAir(v1)}
    u70[v1] = v8

    return v8
end

local function judge(a1, a2, a3, a4, a5) -- Line: 217
    local part = a1.part
    local AssemblyLinearVelocity = part.AssemblyLinearVelocity
    local AssemblyCenterOfMass = part.AssemblyCenterOfMass
    local v1 = a1.head % 64 + 1
    local v2 = math.min(a1.n + 1, 64)
    a1.head = v1
    a1.n = v2
    local ts = a1.ts
    local ps = a1.ps
    local vs = a1.vs
    ts[v1] = a2
    ps[v1] = AssemblyCenterOfMass
    vs[v1] = AssemblyLinearVelocity

    if not (a3 < part.AssemblyAngularVelocity.Magnitude)
        and not (a4 < AssemblyLinearVelocity.Magnitude) then
        if a5 and not (150 < (AssemblyCenterOfMass - a5).Magnitude) then
            local Magnitude_2, v3, v4
            v2 = Vector3.new(0, 0, 0)
            local v5 = 0
            local v6 = v1
            local n = a1.n

            for i = 1, n do
                v2 = v2 + a1.vs[v6]
                v5 = v5 + 1
                v4 = a2 - a1.ts[v6]

                if v4 >= 0.2 then
                    v3 = v2 / v5
                    Magnitude_2 = (v3 - (a1.ps[v1] - a1.ps[v6]) / v4).Magnitude

                    return math.max(100, v3.Magnitude * 0.3) < Magnitude_2
                end

                v6 = (v6 - 2) % 64 + 1
            end

            return false
        end

        return false
    end

    return true
end

local function wildLoose(a1) -- Line: 251
    local v1 = true

    if not (200 < a1.AssemblyAngularVelocity.Magnitude) then
        v1 = 1000 < a1.AssemblyLinearVelocity.Magnitude
    end

    return v1
end

local function ghost(a1, a2) -- Line: 255; upvalues: u73 (val), u72 (val)
    local v1 = {}

    for i, v in ipairs(a2) do
        if v:IsA("BasePart") and v.CanCollide then
            v.CanCollide = false
            u73[v] = true

            table.insert(v1, v)
        end
    end

    u72[a1] = {parts = v1}
end

local function unghost(a1) -- Line: 269; upvalues: u72 (val), u73 (val)
    local v1 = u72[a1]

    if not v1 then
        return
    end

    u72[a1] = nil

    for i, v in ipairs(v1.parts) do
        u73[v] = nil

        if not v.CanCollide then
            v.CanCollide = true
        end
    end
end

local function overlapsMe(a1, a2, a3) -- Line: 283; upvalues: u43 (val)
    u43.FilterDescendantsInstances = {a1}
    return #workspace:GetPartBoundsInBox(a2, a3 + Vector3.new(4, 4, 4), u43) > 0
end

local function settle(a1, a2, a3, a4, a5, a6) -- Line: 290; upvalues: u43 (val), u72 (val), u73 (val)
    if a3 then
        a2.calmAt = nil
        return
    end

    if not a2.calmAt then
        a2.calmAt = a4
    end

    if a4 - a2.calmAt < 3 then
        return
    end

    if a5 then
        u43.FilterDescendantsInstances = {a1}

        if #workspace:GetPartBoundsInBox(a5, a6 + Vector3.new(4, 4, 4), u43) > 0 then
            return
        end
    end

    local v1 = u72[a1]

    if not v1 then
        return
    end

    u72[a1] = nil

    for i, v in ipairs(v1.parts) do
        u73[v] = nil

        if not v.CanCollide then
            v.CanCollide = true
        end
    end
end

local function track(a1) -- Line: 306; upvalues: u71 (val), u70 (val)
    if not u71[a1] and a1:IsA("Model") then
        local function mark(a1_2) -- Line: 309; upvalues: u70 (upval), a1 (val)
            local v1 = u70[a1]

            if v1 then
                if not a1_2 or a1_2:IsA("BasePart") then
                    v1.dirty = true
                end
            end
        end

        u71[a1] = {
            a1.DescendantAdded:Connect(mark),
            a1.DescendantRemoving:Connect(mark),
            ((a1:GetAttributeChangedSignal("SpawnReleased")):Connect(mark)),
        }
    end
end

for i, v in ipairs(u26:GetChildren()) do
    track(v)
end

u26.ChildAdded:Connect(track)

u26.ChildRemoved:Connect(function(a1) -- Line: 322; upvalues: u71 (val), u70 (val), u74 (val), u72 (val), u73 (val)
    local v1 = u71[a1]

    if v1 then
        for i, v in ipairs(v1) do
            v:Disconnect()
        end
    end

    u71[a1] = nil
    u70[a1] = nil
    u74[a1] = nil
    v1 = u72[a1]

    if not v1 then
        return
    end

    u72[a1] = nil

    for i2, i3 in ipairs(v1.parts) do
        u73[i3] = nil

        if not i3.CanCollide then
            i3.CanCollide = true
        end
    end
end)

local u128 = nil
local u129 = nil

local function hullBox(a1, a2) -- Line: 340; upvalues: u128 (ref), u129 (ref)
    if u128 ~= a1 or u129 and not u129.Parent then
        local Hull = a1:FindFirstChild("Hull")
        local v1 = Hull and Hull:FindFirstChild("Bounding Box", true)
        local v2 = v1 and v1:IsA("BasePart") and v1 or nil
        u128 = a1
        u129 = v2
    end

    if u129 then
        return u129.CFrame, u129.Size
    end

    return a2.CFrame, (Vector3.new(24, 14, 30))
end

local u131 = 0

RunService.PreSimulation:Connect(function()
    -- Line: 355
    -- upvalues: u26 (val), LocalPlayer (val), hullBox (val), u71 (val), repsOf (val), recoilOf (val), judge (val)
    -- upvalues: u72 (val), ghost (val), u43 (val), u73 (val), u131 (ref), u38 (val)
    local Position, v1, v2, v3, v4, v5
    local v6 = os.clock()
    local v7 = u26:FindFirstChild("Chassis" .. LocalPlayer.Name)
    local PrimaryPart = v7 and v7.PrimaryPart
    local v8 = nil
    local v9 = nil

    if PrimaryPart then
        local v10, v11 = hullBox(v7, PrimaryPart)
        v8 = v10
        v9 = v11
    end

    for i, v in ipairs(u26:GetChildren()) do
        if v ~= v7 and u71[v] then
            v1 = repsOf(v, v6)
            v2 = recoilOf(v, v6)
            v3 = 25 + v2 * 0.2
            v4 = (if not v1.air then 300 else 1000) + v2
            v2 = false

            for i2, i3 in ipairs(v1.list) do
                Position = PrimaryPart and PrimaryPart.Position

                if judge(i3, v6, v3, v4, Position) then
                    v2 = true
                end
            end

            if v2 and not u72[v] then
                ghost(v, v:GetDescendants())
            end

            v4 = u72[v]

            if v4 then
                if not v2 then
                    if not v4.calmAt then
                        v4.calmAt = v6
                    end

                    if not (v6 - v4.calmAt < 3) then
                        if not v8 then
                            v3 = u72[v]

                            if v3 then
                                u72[v] = nil

                                for i4, j in ipairs(v3.parts) do
                                    u73[j] = nil

                                    if not j.CanCollide then
                                        j.CanCollide = true
                                    end
                                end
                            end
                        else
                            u43.FilterDescendantsInstances = {v}

                            if not (#workspace:GetPartBoundsInBox(v8, v9 + Vector3.new(4, 4, 4), u43)
                                > 0) then
                                v3 = u72[v]

                                if v3 then
                                    u72[v] = nil

                                    for i5, k in ipairs(v3.parts) do
                                        u73[k] = nil

                                        if not k.CanCollide then
                                            k.CanCollide = true
                                        end
                                    end
                                end
                            end
                        end
                    end
                else
                    v4.calmAt = nil
                end
            end
        end
    end

    u131 = u131 + 1

    if PrimaryPart and u131 % 2 == 0 then
        local ConnectedParts

        for i6, n in ipairs(workspace:GetPartBoundsInBox(v8, v9 + Vector3.new(32, 32, 32), u38)) do
            if not n.Anchored and not (n.AssemblyMass < 2) then
                v1 = true

                if not (200 < n.AssemblyAngularVelocity.Magnitude) then
                    v1 = 1000 < n.AssemblyLinearVelocity.Magnitude
                end

                if v1 then
                    v7 = n.AssemblyRootPart or n

                    if not u72[v7] then
                        ConnectedParts = v7:GetConnectedParts(true)
                        table.insert(ConnectedParts, v7)
                        table.insert(ConnectedParts, n)
                        ghost(v7, ConnectedParts)
                    end
                end
            end
        end
    end

    for k2, m in pairs(u72) do
        if k2:IsA("BasePart") then
            if k2.Parent then
                v1 = true

                if not (200 < k2.AssemblyAngularVelocity.Magnitude) then
                    v1 = 1000 < k2.AssemblyLinearVelocity.Magnitude
                end

                if not v1 then
                    if not m.calmAt then
                        m.calmAt = v6
                    end

                    v4 = v6 - m.calmAt

                    if not (v4 < 3) then
                        if not v8 then
                            v4 = u72[k2]

                            if v4 then
                                u72[k2] = nil

                                for i7, i52 in ipairs(v4.parts) do
                                    u73[i52] = nil

                                    if not i52.CanCollide then
                                        i52.CanCollide = true
                                    end
                                end
                            end
                        else
                            u43.FilterDescendantsInstances = {k2}
                            v4 = #workspace:GetPartBoundsInBox(v8, v9 + Vector3.new(4, 4, 4), u43)
                                > 0

                            if not v4 then
                                v4 = u72[k2]

                                if v4 then
                                    u72[k2] = nil

                                    for i8, i62 in ipairs(v4.parts) do
                                        u73[i62] = nil

                                        if not i62.CanCollide then
                                            i62.CanCollide = true
                                        end
                                    end
                                end
                            end
                        end
                    end
                else
                    m.calmAt = nil
                end
            else
                v5 = u72[k2]

                if v5 then
                    u72[k2] = nil

                    for i9, i72 in ipairs(v5.parts) do
                        u73[i72] = nil

                        if not i72.CanCollide then
                            i72.CanCollide = true
                        end
                    end
                end
            end
        end
    end
end)