-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.Smoke
-- Decompile time: 34.30 ms

local u0 = {}
game:GetService("PhysicsService")

local RunService = game:GetService("RunService")
local SmokeRemote = game.ReplicatedStorage.SmokeRemote
local Debris = game:GetService("Debris")
local LocalPlayer = game.Players.LocalPlayer

local function playSound(a1, a2) -- Line: 16; upvalues: Debris (val)
    local v1 = game.ReplicatedStorage[a2]:Clone()
    local v2 = math.random(900, 1100) / 1000
    v1.SoundGroup = game.SoundService.Sounds
    v1.Parent = a1
    v1.PlaybackSpeed = v2
    v1.Playing = true

    Debris:AddItem(v1, v1.TimeLength / v1.PlaybackSpeed + 1)
end

local function calculateSpreadVector(a1, a2, a3) -- Line: 27
    local Unit_2

    if not (a3 > 0) then
        return (Vector3.new(0, 0, 0))
    end

    local v1 = a1.Unit * math.min(a3 / 8, 5)
    local v2 = a1.Unit:Cross(if not ((math.abs(a1.Y)) < 0.99) then Vector3.new(1, 0, 0) else Vector3.new(0, 1, 0):Cross(a1).Unit)
    local Magnitude = v1.Magnitude

    return v1 + (Unit_2 * math.cos(a2) + v2 * math.sin(a2)) * Magnitude
end

local function getFlattenedRandomDirection() -- Line: 51
    local v1 = math.random() * 2 - 0.5
    local v2 = (math.random() * 2 - 1) * 0.1
    local v3 = math.random() * 2 - 0.5
    local v4 = (v1 * v1 + v2 * v2 + v3 * v3) ^ 0.5

    if not (v4 > 1) and v4 ~= 0 then
        return (Vector3.new(v1 / v4, v2 / v4, v3 / v4))
    end

    return Vector3.new((math.random() - 0.5) * 0.5, (math.random() - 0.5) * 0.1, ((math.random()) - 0.5) * 0.5).Unit
end

function visualiseRay(a1, a2) -- Line: 69; types: a1: userdata, a2: number
    local ConeHandleAdornment = Instance.new("ConeHandleAdornment")
    ConeHandleAdornment.Adornee = workspace.Terrain
    ConeHandleAdornment.CFrame = a1
    ConeHandleAdornment.Height = a2
    ConeHandleAdornment.Color3 = Color3.new()
    ConeHandleAdornment.Radius = 0.5
    ConeHandleAdornment.Transparency = 0.5

    ConeHandleAdornment:AddTag("QSmoke")

    ConeHandleAdornment.Parent = workspace.Projectiles

    return ConeHandleAdornment
end

local v1 = OverlapParams.new()
v1.ExcludeInstances = {workspace.Vehicles, workspace.Projectiles}
local u34 = RaycastParams.new()
u34.ExcludeInstances = {workspace.Vehicles, workspace.Projectiles}

local function createSmokeEmitter(a1, a2, a3) -- Line: 89
    local ParticleEmitter = Instance.new("ParticleEmitter")
    local SmokeFlipbook = game.ReplicatedStorage:FindFirstChild("SmokeFlipbook")

    if SmokeFlipbook and SmokeFlipbook:IsA("ImageLabel") then
        ParticleEmitter.Texture = SmokeFlipbook.Image
        ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid8x8
        ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.Loop
        ParticleEmitter.FlipbookFramerate = NumberRange.new(10, 16)
    end

    ParticleEmitter.Shape = Enum.ParticleEmitterShape.Sphere
    ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    ParticleEmitter.ShapeInOut = Enum.ParticleEmitterShapeInOut.InAndOut
    ParticleEmitter.Orientation = Enum.ParticleOrientation.FacingCamera
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(a3, a3, a3))
    ParticleEmitter.LightEmission = 0
    ParticleEmitter.LightInfluence = 1
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.15, 0),
        NumberSequenceKeypoint.new(0.8, 0.1),
        (NumberSequenceKeypoint.new(1, 1)),
    })
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, a2 * 0.55),
        (NumberSequenceKeypoint.new(1, a2 * 0.95)),
    })
    ParticleEmitter.Lifetime = NumberRange.new(2.2, 3.4)
    ParticleEmitter.Rotation = NumberRange.new(-180, 180)
    ParticleEmitter.RotSpeed = NumberRange.new(-22, 22)
    ParticleEmitter.Speed = NumberRange.new(0.4, 1.6)
    ParticleEmitter.SpreadAngle = Vector2.new(35, 35)
    ParticleEmitter.Acceleration = Vector3.new(0, 1.5, 0)
    ParticleEmitter.Drag = 2.5
    ParticleEmitter.Rate = 6
    ParticleEmitter.ZOffset = 0
    ParticleEmitter.Parent = a1

    return ParticleEmitter
end

local u41 = {}
local u42 = nil

local function stepSmokeSphere(a1, a2) -- Line: 162
    local v1, v2, v3
    local v4 = a2 - a1.start

    if not (v4 < a1.life) then
        return true
    end

    if a1.expanding then
        v1 = (a2 - a1.expandStart) / 1

        if not (v1 < 1) then
            a1.expanding = false
        else
            v2 = a1.startPos:Lerp(a1.targetPos, v1)
            v3 = v2 - a1.startPos

            if a1.baseSize < v3.Magnitude then
                v2 = a1.startPos + v3.Unit * a1.baseSize
            end

            a1.sphere.Position = v2
        end
    end

    v1 = math.floor((v4 + a1.flipStart) * 8) % 8 * 128
    v2 = math.floor((v4 + a1.flipStart) * 8 / 8) % 8 * 128

    if v1 == a1.offsetX and v2 == a1.offsetY then
        v3 = math.floor((if v4 <= 3 then 1 - v4 / 3 else if not (a1.life - 3 < v4) then 0 else math.min(1, (v4 - (a1.life - 3)) / 3)) * 64 + 0.5)
            / 64

        if v3 ~= a1.transparency then
            a1.transparency = v3
            a1.img.ImageTransparency = v3
        end

        return false
    end

    if not a1.sphere.Parent then
        return true
    end

    a1.offsetX = v1
    a1.offsetY = v2
    a1.img.ImageRectOffset = Vector2.new(v1 + 12, v2 + 12)
    v3 = math.floor((if v4 <= 3 then 1 - v4 / 3 else if not (a1.life - 3 < v4) then 0 else math.min(1, (v4 - (a1.life - 3)) / 3)) * 64 + 0.5)
        / 64

    if v3 ~= a1.transparency then
        a1.transparency = v3
        a1.img.ImageTransparency = v3
    end

    return false
end

local function finishSmokeSphere(a1) -- Line: 211
    a1.conn:Disconnect()
    a1.sphere:Destroy()
end

local function stepSmoke() -- Line: 216; upvalues: u41 (val), stepSmokeSphere (val), u42 (ref)
    local v1
    debug.profilebegin("SmokeDriver")

    local v2 = os.clock()
    local v3 = #u41
    local v4 = 1

    while v4 <= v3 do
        v1 = u41[v4]

        if not stepSmokeSphere(v1, v2) then
            v4 = v4 + 1
        else
            u41[v4] = u41[v3]
            u41[v3] = nil
            v3 = v3 - 1

            v1.conn:Disconnect()
            v1.sphere:Destroy()
        end
    end

    if v3 == 0 and u42 then
        u42:Disconnect()

        u42 = nil
    end

    debug.profileend()
end

local function addSmokeSphere(a1)
    -- Line: 239
    -- upvalues: stepSmokeSphere (val), u41 (val), u42 (ref), RunService (val), stepSmoke (val)
    if stepSmokeSphere(a1, a1.start) then
        a1.conn:Disconnect()
        a1.sphere:Destroy()

        return
    end

    table.insert(u41, a1)

    if not u42 then
        u42 = RunService.Heartbeat:Connect(stepSmoke)
    end
end

function u0.shellExplode(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 251
    -- upvalues: Debris (val), playSound (val), getFlattenedRandomDirection (val), u34 (val), LocalPlayer (val)
    -- upvalues: stepSmokeSphere (val), u41 (val), u42 (ref), RunService (val), stepSmoke (val)
    if a8 then
        math.randomseed(a8)
    end

    local u12 = a4 / 4
    local u13 = a4 / 1.5
    local v1 = Instance.new("Attachment", workspace.Terrain)
    v1.WorldPosition = a2

    Debris:AddItem(v1, 10)

    local v2 = game.ReplicatedStorage.VehicleModuleScripts.Particles.PreSmoke:Clone()
    v2.Parent = v1

    v2:Emit(1)
    Debris:AddItem(v2, v2.Lifetime.Max)
    playSound(v1, "SmokeExplode")

    local function calculateSphereData(a1, a2)
        -- Line: 277
        -- upvalues: getFlattenedRandomDirection (upval), u34 (upval)
        local v1, v2, v3
        local v4 = Vector3.new(0, 0, 0)
        local v5 = 0

        for i = 1, 20 do
            v1 = getFlattenedRandomDirection()
            v2 = workspace:Raycast(a1, v1 * a2, u34)

            if v2 then
                v3 = a2 - v2.Distance

                if v3 > 0 then
                    v4 = v4 - v1 * v3
                    v5 = v5 + 1
                end
            end
        end

        if v5 > 0 then
            v4 = v4 / v5

            if a2 < v4.Magnitude then
                v4 = v4.Unit * a2
            end

            v4 = v4
                + Vector3.new(math.random() - 0.5, (math.random() - 0.5) * 0.2, (math.random()) - 0.5).Unit
                    * (a2 * 0.1)

            if a2 < v4.Magnitude then
                v4 = v4.Unit * a2
            end
        end

        return v4
    end

    local u50 = {}
    local u51 = {}

    for i = 1, 10 do
        task.spawn(function()
            -- Line: 324
            -- upvalues: a2 (val), a7 (val), u13 (val), u12 (val), calculateSphereData (val), u50 (val), u51 (val)
            -- upvalues: LocalPlayer (upval), a4 (val), a5 (ref), stepSmokeSphere (upval), u41 (upval), u42 (upval)
            -- upvalues: RunService (upval), stepSmoke (upval)
            local Part = Instance.new("Part")
            Part.Shape = Enum.PartType.Ball
            Part.Material = Enum.Material.SmoothPlastic
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanTouch = false
            Part.CanQuery = true
            local v1 = a2 - a7
            Part.Position = v1
            Part.CollisionGroup = "10SMOKE"

            Part:AddTag("SmokeObj")

            local v2 = math.random(-180, 180)
            local v3 = 1 - ((math.random()) * 0.8 + 0.2) * 0.9
            local v4 = math.min(u13, u12 + (u13 - u12) * v3)
            local v5 = v1
            local v6 = v5 + (calculateSphereData(v1, v4))
            v3 = os.clock()
            Part.Transparency = 1
            local v7 = math.random(150, 200)
            Part.Color = Color3.fromRGB(v7, v7, v7)
            Part.Size = Vector3.new(v4, v4, v4)

            Part:AddTag("QSmoke")

            Part.Parent = workspace.Projectiles
            table.insert(u50, Part)

            table.insert(
                u51,
                {Part.CFrame, Part.Size}
            )

            local v8 = math.random(100, 800) / 100
            local BillboardGui = Instance.new("BillboardGui")
            local v9 = BillboardGui.Changed:Connect(function(a1) -- Line: 414; upvalues: LocalPlayer (upval)
                if a1 == "Enabled" then
                    LocalPlayer:Kick("Disconnected (AC-117)")
                end
            end)
            BillboardGui.Size = UDim2.new(a4 * 1.414 * 0.8125, 0, a4 * 1.414 * 0.8125, 0)
            BillboardGui.LightInfluence = 1
            BillboardGui.Parent = Part
            local v10 = game.ReplicatedStorage.SmokeFlipbook:Clone()
            v10.Rotation = v2
            v10.Parent = BillboardGui
            v10.ImageTransparency = 1
            v10.ImageRectSize = Vector2.new(104, 104)
            local v11 = {
                expanding = true,
                offsetX = -1,
                offsetY = -1,
                transparency = 1,
                sphere = Part,
                img = v10,
                conn = v9,
                start = os.clock(),
                life = tonumber(a5) or 0,
                flipStart = v8,
                expandStart = v3,
                startPos = v5,
                targetPos = v6,
                baseSize = v4,
            }

            if not stepSmokeSphere(v11, v11.start) then
                table.insert(u41, v11)

                if not u42 then
                    local v12 = stepSmoke
                    u42 = RunService.Heartbeat:Connect(v12)
                end
            else
                v11.conn:Disconnect()
                v11.sphere:Destroy()
            end
        end)
    end

    if game.ReplicatedStorage:FindFirstChild("smokeupd") then
        game.ReplicatedStorage.smokeupd:FireServer(a5, u51)
    end

    task.delay(
        a5 + 0.1,
        function() -- Line: 446; upvalues: u50 (val)
            for i, v in ipairs(u50) do
                if v and v.Parent then
                    v:Destroy()
                end
            end
        end
    )
end

function u0.EmitFire(a1, a2, a3, a4, a5) -- Line: 455
    if a1 and a1.Parent and a1:IsA("BasePart") then
        local v1 = Instance.new("Attachment", a1)
        v1.WorldPosition = a1.Position + Vector3.new(0, 10, 0)

        if a4 then
            local v2 = Instance.new("PointLight", v1)
            v2.Color = Color3.fromRGB(255, 208, 160)
            v2.Range = 60
            v2.Brightness = 1
            v2.Shadows = a5
        end
    end
end

local function makeShell(a1, a2) -- Line: 469
    local Part = Instance.new("Part")
    local v1 = game.ReplicatedStorage.VehicleModuleScripts.Particles.SmokeTrail:Clone()
    Part.Shape = Enum.PartType.Cylinder
    Part.Color = Color3.fromRGB(200, 200, 200)
    Part.CFrame = (CFrame.new(a1, a2)) * CFrame.Angles(0, 1.5707963267948966, 0)
    Part.CollisionGroup = "1IGNORED"
    Part.Anchored = true
    Part.Size = Vector3.new(0.8568001389503479, 0.28560003638267517, 0.28560003638267517)
    Part.Material = Enum.Material.Metal
    Part.Parent = workspace.Projectiles
    local v2 = Instance.new("Attachment", Part)
    local v3 = Instance.new("Attachment", Part)
    v2.Position = Vector3.new(-1, 0, 0)
    v3.Position = Vector3.new(1, 0, 0)
    v1.Attachment0 = v2
    v1.Attachment1 = v3
    v1.Parent = Part

    return Part
end

function u0.initSmoke(a1) -- Line: 494
    local v1, v2
    local v3 = {}

    for k, v in next, if a1:GetAttribute("heli") then
        a1:GetDescendants() or a1.Hull:GetDescendants()
    else
        a1:GetAttribute("plane") and a1:GetDescendants() or a1.Hull:GetDescendants() do
        if v:IsA("Attachment") and string.find(v.Name, "Smoke") then
            v1 = tonumber((string.sub(v.Name, 6, #v.Name)))

            if v3[v1] then
                table.insert(v3[v1], 1, v)
            else
                v3[v1] = {v}
            end
        end
    end

    local v4 = #v3

    for k2, i in next, if a1:GetAttribute("heli") then
        a1:GetDescendants() or a1.Turret:GetDescendants()
    else
        a1:GetAttribute("plane") and a1:GetDescendants() or a1.Turret:GetDescendants() do
        if i:IsA("Attachment") and string.find(i.Name, "Smoke") then
            v2 = tonumber((string.sub(i.Name, 6, #i.Name))) + v4

            if v3[v2] then
                table.insert(v3[v2], i)
            else
                v3[v2] = {i}
            end
        end
    end

    return v3
end

local function getPosatTime(a1, a2, a3, a4, a5) -- Line: 520
    return a1 + (a5 * 3.57 * a3 + a4) * a2 + Vector3.new(0, -35 * a2 ^ 2, 0) / 2
end

local function GetVelocityAtTime(a1, a2, a3, a4) -- Line: 524
    return a4 * 3.57 * a2 + a3 + Vector3.new(0, -35 * a1 ^ 2, 0) / 2 * a1
end

function u0.launchSmoke(a1, a2, a3, a4)
    -- Line: 528
    -- upvalues: SmokeRemote (val), playSound (val), makeShell (val), RunService (val), u0 (val)
    if _G.controllingdrone then
        return
    end

    if a1[1]:GetAttribute("Expended") == false or not a3 then
        task.spawn(function()
            -- Line: 531
            -- upvalues: a3 (val), SmokeRemote (upval), a1 (val), a2 (val), a4 (val), playSound (upval)
            -- upvalues: makeShell (upval), RunService (upval), u0 (upval)
            local GrenadeSmoke, GrenadeSmoke_2, GrenadeSparks, GrenadeSparks_2, _pairs, countermeasureframes, v1

            if a3 then
                SmokeRemote:FireServer(a1, a2, false, a4)
            end

            local _next = next
            local v2 = nil

            for k, v in _next, a1, v2 do
                if a3 then
                    _pairs = pairs
                    countermeasureframes = _G.countermeasureframes or {}

                    for k2, i in _pairs(countermeasureframes) do
                        if (i:GetAttribute("group")) == v.Name:sub(6, (v.Name:len())) then
                            i.BackgroundColor3 = Color3.fromRGB(125, 125, 125)
                            i.BackgroundTransparency = 0.35
                        end
                    end
                end

                playSound(v, "SmokeLaunch")
                v:SetAttribute("Expended", true)

                GrenadeSparks = v:FindFirstChild("GrenadeSparks")
                GrenadeSmoke = v:FindFirstChild("GrenadeSmoke")

                if GrenadeSparks then
                    GrenadeSparks:Emit(5)
                    GrenadeSmoke:Emit(5)
                else
                    GrenadeSparks_2 = game.ReplicatedStorage.VehicleModuleScripts.Particles:FindFirstChild("GrenadeSparks")
                    GrenadeSmoke_2 = game.ReplicatedStorage.VehicleModuleScripts.Particles:FindFirstChild("GrenadeSmoke")

                    if GrenadeSparks_2 then
                        v1 = GrenadeSparks_2:Clone()
                        v1.Parent = v

                        v1:Emit(5)

                        v1 = GrenadeSmoke_2:Clone()
                        v1.Parent = v

                        v1:Emit(5)
                    end
                end

                local Attribute = a1[1]:GetAttribute("LaunchVelocity")
                local u125 = a1[1]:GetAttribute("ExplodeAfter")
                local Attribute_2 = a1[1]:GetAttribute("Size")
                local Attribute_3 = a1[1]:GetAttribute("Duration")
                v1 = v.WorldCFrame * CFrame.Angles(0, -1.5707963267948966, 0).LookVector
                local WorldPosition = v.WorldPosition
                local AssemblyLinearVelocity = a2.PrimaryPart.AssemblyLinearVelocity
                local u157 = v.WorldCFrame * CFrame.Angles(0, -1.5707963267948966, 0)
                local u158 = nil
                local u162 = makeShell(WorldPosition, v1)
                local u163 = WorldPosition
                local u164 = WorldPosition
                local u165 = 0
                local u168 = RaycastParams.new()
                u168.ExcludeInstances = {a2, workspace.Projectiles}

                task.spawn(function()
                    -- Line: 582
                    -- upvalues: u158 (ref), RunService (upval), u165 (ref), u163 (ref), WorldPosition (val), u157 (val)
                    -- upvalues: AssemblyLinearVelocity (val), Attribute (val), u164 (ref), u168 (val), u125 (val)
                    -- upvalues: u162 (val), u0 (upval), v (val), Attribute_2 (val), Attribute_3 (val), a3 (upval)
                    -- upvalues: a4 (upval)
                    u158 = RunService.Heartbeat:Connect(function(a1)
                        -- Line: 583
                        -- upvalues: u165 (upval), u163 (upval), WorldPosition (upval), u157 (upval)
                        -- upvalues: AssemblyLinearVelocity (upval), Attribute (upval), u164 (upval), u168 (upval)
                        -- upvalues: u125 (upval), u162 (upval), u158 (upval), u0 (upval), v (upval)
                        -- upvalues: Attribute_2 (upval), Attribute_3 (upval), a3 (upval), a4 (upval)
                        u165 = u165 + a1
                        local v1 = u165
                        local v2 = AssemblyLinearVelocity
                        u163 = WorldPosition + (Attribute * 3.57 * u157.LookVector + v2) * v1
                            + Vector3.new(0, -35 * v1 ^ 2, 0) / 2
                        local v3 = u165
                        local v4 = AssemblyLinearVelocity
                        local v5 = Attribute * 3.57 * u157.LookVector + v4
                            + Vector3.new(0, -35 * v3 ^ 2, 0) / 2 * v3
                        v3 = (u163 - u164).Unit * v5.Magnitude * a1
                        v5 = workspace:Raycast(u164, u163 - u164, u168)
                        local Instance_2 = v5 and v5.Instance
                        local Position = v5 and v5.Position or u164 + (u163 - u164)
                        local Normal = v5 and v5.Normal or Vector3.new(0, 0, 0)

                        if not (u165 < u125) then
                            u162:Destroy()
                            u158:Disconnect()
                            u0.shellExplode(v, Position, Normal, Attribute_2, Attribute_3, a3, v3.Unit, a4)

                            return
                        end

                        u162.CFrame = (CFrame.new((u164 + u163) / 2, u163))
                            * CFrame.Angles(0, 1.5707963267948966, 0)
                        u164 = u163

                        if not Instance_2 then
                            return
                        end

                        u162:Destroy()
                        u158:Disconnect()
                        u0.shellExplode(v, Position, Normal, Attribute_2, Attribute_3, a3, v3.Unit, a4)
                    end)
                end)

                task.wait(0.05)
            end
        end)
    end
end

return u0