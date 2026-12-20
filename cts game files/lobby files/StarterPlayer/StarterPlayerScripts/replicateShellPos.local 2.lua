-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["replicateShellPos.local 2"]
-- Decompile time: 15.47 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
local ReplicatorShellPos = game.ReplicatedStorage:WaitForChild("ReplicatorShellPos", 5)
local Debris = game:GetService("Debris")

game:GetService("PhysicsService")

local RunService = game:GetService("RunService")
local ViewportSize = workspace.CurrentCamera.ViewportSize
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TrajectoryShared = require((ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("TrajectoryShared"))
local calcAngle3Pts = TrajectoryShared.calcAngle3Pts
local findPerpendicularPoint = TrajectoryShared.findPerpendicularPoint
local findPointOnLine = TrajectoryShared.findPointOnLine
local raySphereIntersection = TrajectoryShared.raySphereIntersection
local getPosatTime = TrajectoryShared.getPosatTime
local GetVelocityAtTime = TrajectoryShared.GetVelocityAtTime
local hasLineOfSight = TrajectoryShared.hasLineOfSight
local checkAPS = TrajectoryShared.checkAPS
local collectProxyTargets = TrajectoryShared.collectProxyTargets
local collectAPSSystems = TrajectoryShared.collectAPSSystems
local checkProxyFuse = TrajectoryShared.checkProxyFuse

local function destroyShell(a1, a2) -- Line: 23
    task.spawn(function() -- Line: 24; upvalues: a1 (val), a2 (val)
        if not a1 and not a1:FindFirstChild("Whiz") then
            a1:Destroy()
            return
        end

        if a1.Parent and a1:FindFirstChild("BillboardGui") then
            a1.Transparency = 1
            a1.BillboardGui:Destroy()

            if a1:FindFirstChild("BulletTrace") then
                a1.BulletTrace:Destroy()
            end

            task.wait(0.01 * a2)
            a1:Destroy()

            return
        end

        a1:Destroy()
    end)
end

local u58 = {}

local function getDecoratedTemplate(a1, a2) -- Line: 42; upvalues: u58 (val)
    local v1 = a1 .. "_" .. a2
    local v2 = u58[v1]

    if v2 then
        return v2
    end

    v2 = game.ReplicatedStorage[a1]:Clone()
    v2.CollisionGroup = "1IGNORED"
    v2.Anchored = true
    v2.Size = if a1 ~= "HyperlaserShell" then
        Vector3.new(a2 / 280.112, a2 / 280.112, 4 * a2 / 280.112)
    else
        Vector3.new(0.20000000298023224, 0.20000000298023224, 3)
    v2.Material = Enum.Material.Neon
    local Trail = Instance.new("Trail")
    local Attachment = Instance.new("Attachment")
    local Attachment_2 = Instance.new("Attachment")
    Attachment.Position = Vector3.new(2.3 * a2 / 280.112, 2.3 * a2 / 280.112, 2 * a2 / 280.112)
    Attachment_2.Position = Vector3.new(-2.3 * a2 / 280.112, -2.3 * a2 / 280.112, 2 * a2 / 280.112)
    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment_2
    Trail.Texture = "rbxassetid://3109531297"
    Trail.FaceCamera = true
    Trail.Transparency = NumberSequence.new(0, 1)
    Trail.Color = ColorSequence.new(Color3.new(1, 0.435294, 0.443137), Color3.new(1, 1, 1))
    Trail.Lifetime = 0.001 * a2
    Trail.Brightness = 10
    Trail.LightEmission = 10
    Trail.LightInfluence = 0
    Attachment.Parent = v2
    Attachment_2.Parent = v2
    local Trail_2 = Instance.new("Trail")
    local Attachment_3 = Instance.new("Attachment")
    Attachment_3.Name = "a1"
    local Attachment_4 = Instance.new("Attachment")
    Attachment_4.Name = "a2"
    Attachment_3.Position = Attachment.Position
    Attachment_4.Position = Attachment_2.Position
    Trail_2.Attachment0 = Attachment_3
    Trail_2.Attachment1 = Attachment_4
    Trail_2.Texture = "rbxassetid://6956634044"
    Trail_2.FaceCamera = false
    Trail_2.Transparency = NumberSequence.new(0, 1)
    Trail_2.Color = ColorSequence.new(Color3.new(0.419608, 0.411765, 0.4), Color3.new(0.435294, 0.376471, 0.34902))
    Trail_2.Lifetime = 0.05 * a2
    Trail_2.LightEmission = 0.5
    Trail_2.Brightness = 0.4
    Trail_2.LightInfluence = 0
    Trail.Parent = v2
    Trail_2.Parent = v2
    Attachment_3.Parent = v2
    Attachment_4.Parent = v2
    u58[v1] = v2

    return v2
end

local function makeShell(a1, a2) -- Line: 99; upvalues: getDecoratedTemplate (val), Debris (val)
    local v1 = a2[5] and a2[5]:GetAttribute("alt") and (a2[5]:GetAttribute("alt")) .. "Shell"
        or a2[13].Name .. "Shell"
    local v2 = getDecoratedTemplate(v1, a2[4]):Clone()
    v2.Position = a2[3]
    v2.Orientation = a2[5].Orientation

    if a2[5]:GetAttribute("zoop") and v2:FindFirstChild("SelectionBox") then
        v2.SelectionBox.Color3 = Color3.fromRGB(255, 48, 210)
        v2.PointLight.Color = v2.SelectionBox.Color3
    end

    v2.Parent = workspace.Projectiles
    Debris:AddItem(v2, (v2:GetAttribute("Lifetime")) or 20)

    return v2
end

local CollectionService = game:GetService("CollectionService")

game.ReplicatedStorage.ReplicateShellMark.OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
    -- Line: 117
    -- upvalues: Debris (val)
    if a4 and a4:IsDescendantOf(workspace) then
        local Part = Instance.new("Part")
        Part.CanCollide = false
        Part.CanTouch = false
        Part.CanQuery = false
        Part.CollisionGroup = "1IGNORED"
        Part.Transparency = 1
        Part.CustomPhysicalProperties = PhysicalProperties.new(0.01, 0, 0, 0, 0)
        Part.Size = Vector3.new(a2, a2, 0.05)
        Part.CFrame = a4.CFrame * a1
        local u34 = Instance.new("Decal", Part)
        u34.Texture = a3
        u34.Face = Enum.NormalId.Front
        Part.Name = "Pen"
        Part.Parent = a4
        local WeldConstraint = Instance.new("WeldConstraint")
        WeldConstraint.Part0 = a4
        WeldConstraint.Part1 = Part
        WeldConstraint.Parent = Part

        Debris:AddItem(Part, a5 + 1)

        task.delay(
            a5,
            function() -- Line: 144; upvalues: u34 (val)
                (game:GetService("TweenService")):Create(
                    u34,
                    TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
                    {Transparency = 1}
                ):Play()
            end
        )
    end
end)

ReplicatorShellPos.OnClientEvent:Connect(function(...)
    -- Line: 149
    -- upvalues: CollectionService (val), makeShell (val), collectProxyTargets (val), collectAPSSystems (val)
    -- upvalues: RunService (val), getPosatTime (val), GetVelocityAtTime (val), checkProxyFuse (val), LocalPlayer (val)
    -- upvalues: checkAPS (val)
    local v1 = {...}
    local u2 = v1[1]
    local u3 = nil

    if u2[5] then
        local u8 = Ray.new(u2[3], u2[2])
        v1 = {
            workspace.Projectiles,
            u2[9],
            (unpack((CollectionService:GetTagged("SmokeObj")))),
        }
        local u21 = RaycastParams.new()
        u21.IgnoreWater = true
        u21.ExcludeInstances = v1

        task.defer(function()
            -- Line: 160
            -- upvalues: u2 (val), makeShell (upval), collectProxyTargets (upval), collectAPSSystems (upval), u3 (ref)
            -- upvalues: RunService (upval), getPosatTime (upval), GetVelocityAtTime (upval), u8 (ref), u21 (val)
            -- upvalues: checkProxyFuse (upval), LocalPlayer (upval), checkAPS (upval)
            local u1 = u2[3]
            local u3_2 = u2[2]
            local u4 = u1
            local u6 = u2[6]
            local u10 = makeShell(u3_2, u2)
            local u11 = 0
            local u13 = u2[1]
            local u14 = 0
            local u15 = true
            local u16 = 0
            local u17 = 0
            local u18 = 0
            local u20 = u2[7]
            local u21_2 = false
            local u23 = u2[10]
            local u25 = u2[13]
            local u27 = u2[15]
            local u29 = u2[4]
            local u48 = {}
            local u35 = u25:GetAttribute("ArmDistance") or 0
            local u40 = u25:GetAttribute("FuseRadius") or 0
            local u43 = false

            if u40 > 0 then
                u48 = collectProxyTargets(u27)
            end

            local v1, v2 = collectAPSSystems(u27, u29, 75)
            local u57 = v1
            local u58 = v2

            task.defer(function()
                -- Line: 192
                -- upvalues: u3 (upval), RunService (upval), u17 (ref), u15 (ref), u14 (ref), getPosatTime (upval)
                -- upvalues: u1 (val), u3_2 (val), u20 (val), u13 (val), u6 (val), GetVelocityAtTime (upval), u4 (ref)
                -- upvalues: u10 (val), u13 (val), u8 (upval), u18 (ref), u21 (upval), u11 (ref), u2 (upval)
                -- upvalues: checkProxyFuse (upval), u48 (ref), u40 (val), u35 (val), u25 (val), u27 (val)
                -- upvalues: LocalPlayer (upval), u21_2 (ref), u29 (val), u43 (ref), u57 (ref), u58 (ref)
                -- upvalues: checkAPS (upval), u23 (ref), u16 (ref)
                u3 = RunService.Heartbeat:Connect(function(a1)
                    -- Line: 193
                    -- upvalues: u17 (upval), u15 (upval), u14 (upval), getPosatTime (upval), u1 (upval), u3_2 (upval)
                    -- upvalues: u20 (upval), u13 (upval), u6 (upval), GetVelocityAtTime (upval), u4 (upval)
                    -- upvalues: u10 (upval), u13 (upval), u8 (upval), u18 (upval), u21 (upval), u11 (upval), u2 (upval)
                    -- upvalues: checkProxyFuse (upval), u48 (upval), u40 (upval), u35 (upval), u25 (upval), u27 (upval)
                    -- upvalues: LocalPlayer (upval), u21_2 (upval), u29 (upval), u3 (upval), u43 (upval), u57 (upval)
                    -- upvalues: u58 (upval), checkAPS (upval), u23 (upval), u16 (upval)
                    local v1, v2
                    u17 = u17 + a1

                    if not u15 then
                        return
                    end

                    u14 = u14 + a1
                    local v3 = getPosatTime(u1, u14, u3_2, u20, u13, u6)
                    local v4 = GetVelocityAtTime(u14, u3_2, u20, u13, u6)
                    local v5 = (v3 - u4).Unit * v4.Magnitude * a1
                    u10.AssemblyLinearVelocity = v5.Unit * u13
                    u8 = Ray.new(u4, v3 - u4)
                    u18 = u18 + a1
                    v4 = workspace:Raycast(u4, v3 - u4, u21)
                    local Instance_2 = v4 and v4.Instance
                    local Position = v4 and v4.Position or v3
                    u11 = (Position - u2[3]).Magnitude
                    v1, _, v2 = checkProxyFuse(v3, u4, u48, u40, u11, u35, u25, u27, Instance_2)

                    if v1 then
                        if not u25:GetAttribute("TopAttack")
                            and v2
                            and v2:IsDescendantOf(workspace.Drones)
                            and workspace.Drones:FindFirstChild((("Drone%*"):format(LocalPlayer.Name)))
                            and v2:IsDescendantOf((workspace.Drones:FindFirstChild((("Drone%*"):format(LocalPlayer.Name)))))
                            and _G.drone then
                            _G.droneremove()
                        end

                        if not u21_2 then
                            u21_2 = true
                            local u118 = u10
                            local u119 = u29

                            task.spawn(function() -- Line: 24; upvalues: u118 (val), u119 (val)
                                if not u118 and not u118:FindFirstChild("Whiz") then
                                    u118:Destroy()
                                    return
                                end

                                if u118.Parent and u118:FindFirstChild("BillboardGui") then
                                    u118.Transparency = 1
                                    u118.BillboardGui:Destroy()

                                    if u118:FindFirstChild("BulletTrace") then
                                        u118.BulletTrace:Destroy()
                                    end

                                    task.wait(0.01 * u119)
                                    u118:Destroy()

                                    return
                                end

                                u118:Destroy()
                            end)

                            u3:Disconnect()

                            u15 = false

                            return
                        end
                    end

                    if not u43 then
                        local u218, u219, v6, v7, v8, v9, v10

                        for k, v in next, u57 do
                            v4 = u58[k]
                            v6 = checkAPS
                            v7 = u17
                            v8 = u29
                            v9 = u13
                            v10 = u2[11]
                            v6 = v6(v, v7, v8, 75, v3, v9, v5, v4, v10, u10, u25, u40, u8)

                            if v6 then
                                if u25.Name ~= "HE" and u25.Name ~= "HESH" then
                                    if not u10:GetAttribute("Kinetic") and u25.Name == "ATGM" then
                                        u218 = u10
                                        u219 = u29

                                        task.spawn(function() -- Line: 24; upvalues: u218 (val), u219 (val)
                                            if not u218 and not u218:FindFirstChild("Whiz") then
                                                u218:Destroy()
                                                return
                                            end

                                            if u218.Parent and u218:FindFirstChild("BillboardGui") then
                                                u218.Transparency = 1
                                                u218.BillboardGui:Destroy()

                                                if u218:FindFirstChild("BulletTrace") then
                                                    u218.BulletTrace:Destroy()
                                                end

                                                task.wait(0.01 * u219)
                                                u218:Destroy()

                                                return
                                            end

                                            u218:Destroy()
                                        end)

                                        u3:Disconnect()

                                        u15 = false

                                        return
                                    end

                                    if u25.Name ~= "HEAT" then
                                        u23 = if u25.Name == "AP" then
                                            math.clamp(u29 / 80 * u23, 0, u23)
                                        else
                                            if u25.Name == "APFSDS" or u10:GetAttribute("Kinetic") then
                                                math.clamp(u29 / (u29 + 20) * u23, 0, u23)
                                            else
                                                if u25.Name ~= "APDS" then
                                                    math.clamp(u29 / 110 * u23, 0, u23)
                                                else
                                                    math.clamp(u29 / (u29 + 20) * u23, 0, u23)
                                        u43 = true
                                        break
                                    end
                                end

                                u218 = u10
                                u219 = u29

                                task.spawn(function() -- Line: 24; upvalues: u218 (val), u219 (val)
                                    if not u218 and not u218:FindFirstChild("Whiz") then
                                        u218:Destroy()
                                        return
                                    end

                                    if u218.Parent and u218:FindFirstChild("BillboardGui") then
                                        u218.Transparency = 1
                                        u218.BillboardGui:Destroy()

                                        if u218:FindFirstChild("BulletTrace") then
                                            u218.BulletTrace:Destroy()
                                        end

                                        task.wait(0.01 * u219)
                                        u218:Destroy()

                                        return
                                    end

                                    u218:Destroy()
                                end)

                                u3:Disconnect()

                                u15 = false

                                return
                            end
                        end
                    end

                    u4 = Position
                    u16 = u16 + a1 * 2 * 3.141592653589793 * 5
                    u10.CFrame = (CFrame.new(v3, v3 + u8.Direction))
                        * CFrame.Angles(0, 0, u16)
                    v1 = u11

                    if not (u2[8] < v1) and not Instance_2 then
                        return
                    end

                    if Instance_2
                        and workspace.Drones:FindFirstChild((("Drone%*"):format(LocalPlayer.Name)))
                        and Instance_2:IsDescendantOf((workspace.Drones:FindFirstChild((("Drone%*"):format(LocalPlayer.Name)))))
                        and _G.drone then
                        _G.droneremove()
                    end

                    local u308 = u10
                    local u309 = u29

                    task.spawn(function() -- Line: 24; upvalues: u308 (val), u309 (val)
                        if not u308 and not u308:FindFirstChild("Whiz") then
                            u308:Destroy()
                            return
                        end

                        if u308.Parent and u308:FindFirstChild("BillboardGui") then
                            u308.Transparency = 1
                            u308.BillboardGui:Destroy()

                            if u308:FindFirstChild("BulletTrace") then
                                u308.BulletTrace:Destroy()
                            end

                            task.wait(0.01 * u309)
                            u308:Destroy()

                            return
                        end

                        u308:Destroy()
                    end)

                    u3:Disconnect()
                end)
                task.delay(
                    20,
                    function() -- Line: 270; upvalues: u3 (upval)
                        u3:Disconnect()
                    end
                )
            end)
        end)
    end
end)