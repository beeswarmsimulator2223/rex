-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.Trajectory
-- Decompile time: 1179.98 ms

local u0 = {jetFXDebug = false, spallDebug = false}
local RunService = game:GetService("RunService")
local LocalPlayer = game:GetService("Players").LocalPlayer
local u17 = setmetatable(
    {},
    {__mode = "v"}
)

task.spawn(function() -- Line: 12; upvalues: u17 (val), LocalPlayer (val)
    local atgm_d = game.ReplicatedStorage:WaitForChild("atgm_d", 30)

    if atgm_d and game:GetService("RunService"):IsClient() then
        atgm_d.OnClientEvent:Connect(function(a1, a2) -- Line: 15; upvalues: u17 (upval), LocalPlayer (upval)
            if not a2 then
                return
            end

            local v1 = u17[a1]
            u17[a1] = nil

            if v1 and v1.Parent then
                v1:SetAttribute("Intercepted", true)

                pcall(function() -- Line: 22; upvalues: LocalPlayer (upval)
                    require(game.ReplicatedStorage.VehicleModuleScripts.GuiCreator).createInterceptBlock(LocalPlayer.PlayerGui)
                end)
            end
        end)
    end
end)

LocalPlayer:GetMouse()

local RoPID = require(game.ReplicatedStorage.RoPID)
local Debris = game:GetService("Debris")
local GuiCreator = require(game.ReplicatedStorage.VehicleModuleScripts.GuiCreator)
local ViewportSize = workspace.CurrentCamera.ViewportSize
local HitCam = require(game.ReplicatedStorage.VehicleModuleScripts.HitCam)
local KillcamTrace = game.ReplicatedStorage.VehicleModuleScripts:FindFirstChild("KillcamTrace")
local u59 = KillcamTrace

if u59 then
    u59 = require(KillcamTrace)
end

local u64 = setmetatable(
    {},
    {__mode = "k"}
)

local function serverBotIsEnemy(a1) -- Line: 39; upvalues: LocalPlayer (val)
    if a1 and a1:GetAttribute("Server") then
        local Attribute = a1:GetAttribute("team")

        if not Attribute then
            local Attribute_2 = a1:GetAttribute("Owner")

            if Attribute_2 then
                local VehiclesSim = workspace.Vehicles:FindFirstChild("Chassis" .. (tostring(Attribute_2)))
                    or workspace:FindFirstChild("VehiclesSim")
                        and workspace.VehiclesSim:FindFirstChild("Chassis" .. (tostring(Attribute_2)))
                Attribute = VehiclesSim and VehiclesSim:GetAttribute("team")
            end
        end

        if not Attribute or not LocalPlayer.Team then
            return true
        end

        return Attribute ~= LocalPlayer.Team.Name
    end

    return false
end

local function isHyperlaserShell(a1) -- Line: 55
    if typeof(a1) ~= "Instance" then
        return false
    end

    if a1:GetAttribute("Hyperlaser") then
        return true
    end

    return false
end

local SyncedPhysicsClock = require(game.ReplicatedStorage:WaitForChild("SyncedPhysicsClock"))
local TrajectoryShared = require(script.Parent:WaitForChild("TrajectoryShared"))
local segmentRay = TrajectoryShared.segmentRay
local segmentRay2 = TrajectoryShared.segmentRay2
local calcAngle3Pts = TrajectoryShared.calcAngle3Pts
local findPerpendicularPoint = TrajectoryShared.findPerpendicularPoint
local findPointOnLine = TrajectoryShared.findPointOnLine
local raySphereIntersection = TrajectoryShared.raySphereIntersection
local AngleBetween = TrajectoryShared.AngleBetween
local getPosatTime = TrajectoryShared.getPosatTime
local GetVelocityAtTime = TrajectoryShared.GetVelocityAtTime
local GetVelocityAtTimeATGM = TrajectoryShared.GetVelocityAtTimeATGM
local pidMultiplier = TrajectoryShared.pidMultiplier
local sqRtKeepSign = TrajectoryShared.sqRtKeepSign
local calculateGForces = TrajectoryShared.calculateGForces
local hasLineOfSight = TrajectoryShared.hasLineOfSight
local isInCone = TrajectoryShared.isInCone
local calculateIRCMEffect = TrajectoryShared.calculateIRCMEffect
local checkAPS = TrajectoryShared.checkAPS
local collectProxyTargets = TrajectoryShared.collectProxyTargets
local collectAPSSystems = TrajectoryShared.collectAPSSystems
local collectIRCM = TrajectoryShared.collectIRCM
local HttpService = game:GetService("HttpService")
local aou = game.ReplicatedStorage:WaitForChild("aou", 5)

local function sendShot(a1, a2, ...) -- Line: 91
    if typeof(a1) == "Instance" and a1:GetAttribute("OnFoot") == true then
        local OnFootShell = game.ReplicatedStorage:FindFirstChild("OnFootShell")

        if OnFootShell then
            OnFootShell:FireServer(a2.Name, ...)
        end

        return
    end

    a2:FireServer(...)
end

local PhysicsService = game:GetService("PhysicsService")

local function dumpShellRayMatrix() -- Line: 108; upvalues: PhysicsService (val)
    local _print, err, success, v1
    local _next = next
    local v2 = {"12HELICOPTER", "4BODY", "3TURRET", "1IGNORED", "2MAP"}
    local v3 = nil

    for k, v in _next, v2, v3 do
        success, err = pcall(PhysicsService.CollisionGroupsAreCollidable, PhysicsService, "Default", v)
        _print = print
        v1 = success and tostring(err) or "NO SUCH GROUP"

        _print(("[HeliPenDebug] Default vs %s -> %s"):format(v, v1))
    end
end

if workspace:GetAttribute("HeliPenDebug") then
    task.defer(dumpShellRayMatrix)
end

;(workspace:GetAttributeChangedSignal("HeliPenDebug")):Connect(function()
    -- Line: 115
    -- upvalues: dumpShellRayMatrix (val)
    if workspace:GetAttribute("HeliPenDebug") then
        dumpShellRayMatrix()
    end
end)

local u142 = RaycastParams.new()
local u143 = {}
local u145 = RaycastParams.new()
u145.IgnoreWater = true
local u148 = RaycastParams.new()
local u150 = RaycastParams.new()

local function getExitPos(a1, a2, a3, a4) -- Line: 126; upvalues: u143 (val), u142 (val)
    local v1 = math.max(3.57, a4 / 280.112)
    local v2 = Ray.new(a1 + a2.Unit * v1, -a2.Unit * v1)
    u143[1] = a3
    u142.IncludeInstances = u143
    v1 = workspace:Raycast(v2.Origin, v2.Direction, u142)

    return v1 and v1.Position or v2.Origin + v2.Direction
end

local function penTrace(a1, a2, a3, a4, a5) -- Line: 139; upvalues: getExitPos (val), u145 (val)
    local Instance_2, Position, v1, v2, v3
    local v4 = {table.unpack(a5)}
    local v5 = a4
    local v6 = a3
    local v7 = a1
    local v8 = {}
    local v9 = a2

    for i = 1, 16 do
        if v5 <= 0 or not v6 then
            break
        end

        v1 = getExitPos(v7, v9, v6, v5)

        if not v1 then
            table.insert(
                v8,
                {thicknessMM = 0, part = v6, entryPos = v7, exitPos = v7}
            )

            table.insert(v4, v6)
            break
        end

        v2 = (v7 - v1).Magnitude * 280.112

        if workspace:GetAttribute("HeliPenDebug") then
            print(("[HeliPenDebug] pen layer %s (group=%s) thickness=%.0fmm remainingPen=%.0fmm"):format(v6:GetFullName(), v6.CollisionGroup, v2, v5))
        end

        table.insert(
            v8,
            {part = v6, entryPos = v7, exitPos = v1, thicknessMM = v2}
        )

        v5 = v5 - v2
        table.insert(v4, v6)

        if v5 <= 0 then
            break
        end

        v2 = v1 - v9.Unit * 0.05
        v1 = math.max(3.57, v5 / 280.112)
        v3 = Ray.new(v2, v9.Unit * v1)
        u145.ExcludeInstances = v4
        v2 = workspace:Raycast(v3.Origin, v3.Direction, u145)
        Instance_2 = v2 and v2.Instance
        Position = v2 and v2.Position or v3.Origin + v3.Direction
        v6 = Instance_2
        v7 = Position
    end

    return v8, v5
end

local function penSim(a1, a2, a3, a4, a5) -- Line: 188; upvalues: penTrace (val)
    debug.profilebegin("penSim")

    local v1 = penTrace(
        a1,
        a2,
        a3,
        a4,
        a5 or {}
    )

    if #v1 == 0 then
        debug.profileend()
        return false, false
    end

    local v2 = v1[1]

    if 0.005 < v2.thicknessMM and v2.thicknessMM <= a4 then
        debug.profileend()
        return v2.thicknessMM, v2.exitPos
    end

    debug.profileend()

    return false, false
end

local function cloneVehicleToSim(a1, a2) -- Line: 205; upvalues: HitCam (val)
    debug.profilebegin("cloneVehicleToSim")

    local v1 = HitCam.acquireSim(HitCam.findLiveChassis(a1, a2))
    debug.profileend()

    return v1
end

local Damage = require(game.ReplicatedStorage.VehicleModuleScripts.Damage)

local function encryptWithKey(a1) -- Line: 214
    debug.profilebegin("encryptWithKey")

    local v1 = ""

    for k, v in pairs(a1) do
        v1 = v1 .. string.pack("i4i4", k, v)
    end

    debug.profileend()

    return v1
end

local function dictionarySize(a1) -- Line: 224
    debug.profilebegin("dictionarySize")

    local v1 = 0

    if a1 then
        for k, v in next, a1 do
            v1 = v1 + 1
        end
    end

    debug.profileend()

    return v1
end

local function makePart(a1, a2, a3, a4) -- Line: 236
    debug.profilebegin("makePart")

    local v1 = a2 or Color3.new(1, 0, 0)
    local v2 = Instance.new("Part", workspace.Projectiles)
    v2.Anchored = true
    v2.CollisionGroup = "1IGNORED"
    v2.Size = a3 or Vector3.new(1, 1, 1)
    v2.Color = v1
    v2.Position = a1
    v2.Name = a4 or "hellowch"

    debug.profileend()

    return v2
end

local u166 = {}

local function getShellTemplate(a1, a2, a3, a4) -- Line: 253; upvalues: u166 (val)
    local v1 = a1.Name .. "_" .. a2 .. "_" .. a3
    local v2 = u166[v1]

    if v2 then
        return v2
    end

    local CollectionService = game:GetService("CollectionService")
    local v3 = a1:Clone()
    v3.Material = Enum.Material.Metal

    CollectionService:AddTag(v3, "Shell")
    v3:AddTag("own")
    v3:SetAttribute("caliber", a3)

    v3.CollisionGroup = "1IGNORED"
    v3.Anchored = true
    v2 = Instance.new("Attachment", v3)
    v2.Name = "a1"
    local v4 = Instance.new("Attachment", v3)
    v4.Name = "a2"
    v2.Position = Vector3.new(2.3 * a3 / 280, 2.3 * a3 / 280, 2 * a3 / 280)
    v4.Position = Vector3.new(-2.3 * a3 / 280, -2.3 * a3 / 280, 2 * a3 / 280)

    if a2 == "APDS" then
        v3.Size = Vector3.new(a3 / 560, a3 / 560, 2.3 * a3 / 280)
    elseif a2 ~= "APFSDS" then
        v3.Size = Vector3.new(a3 / 280, a3 / 280, 3.5 * a3 / 280)
    else
        v3.Size = Vector3.new(a3 / 560, a3 / 560, 3.5 * a3 / 280)
    end

    if a4 then
        v3.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 3)
    end

    local BulletTrace = v3.BulletTrace
    v3.attachTracerBase.Position = Vector3.new(0, 0, -0.6 * a3 ^ 1.4)
    v3.attachTracerBase.attachTracerTail.Position = Vector3.new(0, -0.6 * a3 ^ 1.2, 0)
    BulletTrace.Width1 = math.clamp(0.5 * a3 ^ 3, 1, 5)
    BulletTrace.Width0 = math.clamp(0.5 * a3 ^ 1.1, 1, 5)
    BulletTrace.Enabled = true
    local Trail = Instance.new("Trail")
    Trail.Name = "GunTrail"
    Trail.Attachment0 = v2
    Trail.Attachment1 = v4
    Trail.Texture = "rbxassetid://6956634044"
    Trail.FaceCamera = true
    Trail.Transparency = NumberSequence.new(0.5, 1)
    Trail.Color = ColorSequence.new(Color3.new(0.568627, 0.556863, 0.541176), Color3.new(0.694118, 0.647059, 0.596078))
    Trail.Lifetime = 0.001 * a3
    Trail.LightEmission = 0
    Trail.Brightness = 0.6
    Trail.LightInfluence = 0
    Trail.MaxLength = 0
    Trail.MinLength = 0.02
    Trail.TextureMode = Enum.TextureMode.Stretch
    Trail.Parent = v3
    u166[v1] = v3

    return v3
end

local function makeShell(a1, a2, a3, a4, a5, a6) -- Line: 316; upvalues: getShellTemplate (val), Debris (val)
    local v1
    debug.profilebegin("makeShell")

    local CollectionService = game:GetService("CollectionService")
    local ReplicatedStorage = game.ReplicatedStorage
    local v2 = a5 and a5:GetAttribute("alt") and (a5:GetAttribute("alt")) .. "Shell"
        or a4 .. "Shell"
    local v3 = ReplicatedStorage[v2]
    v2 = 1

    if a6 then
        v1 = a6:Clone()
        v2 = v1:GetAttribute("SizeMult") or 1

        CollectionService:AddTag(v1, "ATGMShell")
        v1:AddTag("own")
    elseif a4 == "ATGM" then
        v1 = v3:Clone()
        v1.Material = Enum.Material.Metal

        CollectionService:AddTag(v1, "Shell")
        v1:AddTag("own")
    else
        v1 = getShellTemplate(v3, a4, a3, a5 and a5:GetAttribute("alt") == "Hyperlaser"):Clone()
    end

    v1:SetAttribute("caliber", a3)

    if a5 and a5:GetAttribute("zoop") and v1:FindFirstChild("SelectionBox") then
        v1.SelectionBox.Color3 = Color3.fromRGB(255, 48, 210)
        v1.PointLight.Color = v1.SelectionBox.Color3
    end

    v1.Position = a2
    v1.CollisionGroup = "1IGNORED"
    v1.Anchored = true

    if shared.zoomed.Value then
        if v1:FindFirstChild("Scoped") then
            v1.Scoped.Enabled = true
        end

        v3 = v1:FindFirstChild("GunTrail")

        if v3 then
            v3.Transparency = NumberSequence.new(1, 1)
        end
    end

    local v4 = nil
    local v5 = nil

    if a4 == "ATGM" then
        v4 = Instance.new("Attachment", v1)
        v4.Name = "a1"
        v5 = Instance.new("Attachment", v1)
        v5.Name = "a2"
        v4.Position = Vector3.new(v2 * 2.3 * a3 / 280, v2 * 2.3 * a3 / 280, v2 * 2 * a3 / 280)
        v5.Position = Vector3.new(v2 * -2.3 * a3 / 280, v2 * -2.3 * a3 / 280, v2 * 2 * a3 / 280)
    end

    if a4 ~= "ATGM" then
        v1.Orientation = a5.Orientation
    else
        local v6
        v1.Size = v1.Size * v2
        v1.CFrame = CFrame.lookAt(a2, a2 + a1)
        local v7 = Instance.new("Attachment", v1)
        v7.Position = Vector3.new(0, 0, v1.Size.Z / 2)
        v1.Fire.Parent = v7
        v1.Shock.Parent = v7
        v1.Smoke.Attachment0 = v4
        v1.Smoke.Attachment1 = v5
        v1.Smoke.Enabled = false

        if v1:FindFirstChild("Cable") then
            v6 = Instance.new("Attachment", v1)
            v6.Name = "a3"
            local v8 = Instance.new("Attachment", v1)
            v8.Name = "a4"
            v6.Position = Vector3.new(-0.02, 0.2, 2 * a3 / 280)
            v8.Position = Vector3.new(0.02, 0.2, 2 * a3 / 280)
            v1.Cable.Attachment0 = v6
            v1.Cable.Attachment1 = v8
        end

        if v1:FindFirstChild("Flare") then
            v1.Flare.Parent = v7
        end

        if v1:FindFirstChild("FxAttach") then
            v1.FxAttach.Parent = v7
        end

        ;(game:GetService("TweenService")):Create(
            v1.RocketMotor,
            TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false, 0),
            {Volume = 0.8}
        ):Play()

        if shared.GunfireLights.Value then
            v6 = Instance.new("PointLight", v7)
            v6.Shadows = true
            v6.Range = 60
            v6.Color = Color3.fromRGB(255, 238, 217)
            v6.Brightness = 1
            v6.Enabled = false
        end
    end

    v1.Parent = workspace.Projectiles
    Debris:AddItem(v1, (v1:GetAttribute("Lifetime")) or 20)
    debug.profileend()

    return v1
end

require(((game:GetService("ReplicatedStorage")):WaitForChild("VehicleModuleScripts")):WaitForChild("GuidanceHandler")).dothething()
game:GetService("CollectionService")

local InFlightSeeker = require(game.ReplicatedStorage.VehicleModuleScripts.InFlightSeeker)
local u202 = setmetatable(
    {},
    {__mode = "k"}
)

local function getPosatTimeATGM(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28)
    -- Line: 432
    -- upvalues: pidMultiplier (val), aou (val), u202 (val), TrajectoryShared (val), sqRtKeepSign (val)
    -- upvalues: calculateGForces (val)
    -- types: a1: vector, a2: number, a3: vector, a4: vector, a5: number, a7: vector, a9: number, a12: number
    -- types: a17: number, a18: userdata
    local Attribute, Attribute_4, Attribute_5, Attribute_6, Attribute_7, Attribute_8, CFrame_5, CFrame_7, LookVector,
        Magnitude_2, SUN, Y, Y_2, detProbe, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16,
        v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28
    local dispatch = 0

    while true do
        if dispatch < 62 then
            if dispatch < 31 then
                if dispatch < 15 then
                    if dispatch < 7 then
                        if dispatch < 3 then
                            if dispatch < 1 then
                                debug.profilebegin("getPosatTimeATGM")

                                Attribute = a21:GetAttribute("AccelTime")
                                dispatch = if Attribute then 2 else 1
                            elseif dispatch < 2 then
                                Attribute = math.sqrt(a5) / 8
                                dispatch = 2
                            else
                                v7 = a21:GetAttribute("MaxG") or 4
                                a21:GetAttribute("Nav")

                                v8 = true
                                SUN = a18
                                v10 = pidMultiplier(a16, a12, 1, 1)
                                a10.Gains.kP = v10
                                a11.Gains.kP = v10
                                v11 = (math.sqrt(v10)) / a16.X * a16.Z
                                a10.Gains.kD = v11
                                a11.Gains.kD = v11
                                dispatch = if not a21:GetAttribute("ir") then 21 else 3
                            end
                        else
                            dispatch = if not (dispatch < 5) then
                                if dispatch < 6 then
                                    if not a27.sunlocked then 8 else 6
                                else
                                    if not workspace:FindFirstChild("SUN") then 8 else 7
                            else
                                if dispatch < 4 then
                                    if not ((tonumber((a21:GetAttribute("SeekerArm"))) or 4) < a2) then
                                        21
                                    else
                                        4
                                else
                                    if not a27 then 8 else 5
                        end
                    elseif dispatch < 11 then
                        if not (dispatch < 9) then
                            dispatch = if dispatch < 10 then
                                if not a27.seenflare then 13 else 10
                            else
                                if not a27.flaretarget then 13 else 11
                        elseif dispatch < 8 then
                            SUN = workspace.SUN
                            v4 = CFrame.new()
                            dispatch = 27
                        else
                            dispatch = if not a27 then 13 else 9
                        end
                    elseif not (dispatch < 13) then
                        dispatch = if dispatch < 14 then
                            if not a27 then 19 else 14
                        else
                            if not a27.seenflare then 19 else 15
                    elseif dispatch < 12 then
                        dispatch = if not a27.flaretarget.Parent then 13 else 12
                    else
                        SUN = a27.flaretarget
                        v4 = SUN.CFrame:ToObjectSpace((CFrame.new(a27.flaretarget.Position)))
                        dispatch = 27
                    end
                elseif dispatch < 23 then
                    if dispatch < 19 then
                        if dispatch < 17 then
                            dispatch = if dispatch < 16 then
                                if not a27.flaretarget then 17 else 16
                            else
                                if a27.flaretarget.Parent then 19 else 17
                        elseif dispatch < 18 then
                            a27.seenflare = false
                            a27.flaretarget = nil
                            v12, v13 = a28:seekerprocess(a21, SUN, a18, a25, a26, a27, a8, a2)
                            SUN = v12
                            v4 = v13
                            dispatch = if not SUN then 27 else 18
                        else
                            v4 = SUN.CFrame:ToObjectSpace((CFrame.new(v4)))
                            dispatch = 27
                        end
                    elseif dispatch < 21 then
                        if dispatch < 20 then
                            v12, v13 = a28:seekerprocess(a21, SUN, a18, a25, a26, a27, a8, a2)
                            SUN = v12
                            v4 = v13
                            dispatch = if not SUN then 27 else 20
                        else
                            v4 = SUN.CFrame:ToObjectSpace((CFrame.new(v4)))
                            dispatch = 27
                        end
                    elseif dispatch < 22 then
                        if not a21:GetAttribute("ir") then
                            v4 = a19
                            dispatch = 27
                        else
                            dispatch = 22
                        end
                    elseif not a28 then
                        v4 = a19
                        dispatch = 27
                    else
                        dispatch = 23
                    end
                elseif dispatch < 27 then
                    if dispatch < 25 then
                        if dispatch < 24 then
                            dispatch = if not a28:preArmSmokeCheck(a21, SUN, a19, a2) then 25 else 24
                        else
                            SUN = nil
                            dispatch = 25
                        end
                    elseif dispatch < 26 then
                        v12, v13 = a28:preArmFlareCheck(a21, a25)

                        if not v12 then
                            v4 = a19
                            dispatch = 27
                        else
                            dispatch = 26
                        end
                    else
                        SUN = v12
                        v4 = v13
                        dispatch = 27
                    end
                elseif dispatch < 29 then
                    dispatch = if dispatch < 28 then
                        if not aou then 35 else 28
                    else
                        if not a21:GetAttribute("ir") then 35 else 29
                elseif dispatch < 30 then
                    dispatch = if a21:GetAttribute("GoneDumb") then 35 else 30
                else
                    Attribute_4 = a21:GetAttribute("uniqueid")
                    dispatch = if not Attribute_4 then 35 else 31
                end
            elseif dispatch < 46 then
                if dispatch < 38 then
                    if dispatch < 34 then
                        if dispatch < 32 then
                            dispatch = if SUN == u202[a21] then 35 else 32
                        elseif dispatch < 33 then
                            u202[a21] = SUN
                            v13 = aou
                            v17 = v4
                            dispatch = if v17 then 34 else 33
                        else
                            v17 = CFrame.new()
                            dispatch = 34
                        end
                    elseif not (dispatch < 36) then
                        dispatch = if dispatch < 37 then
                            if not (a2 >= 3) then 43 else 37
                        else
                            if not (Attribute < a12) then 43 else 38
                    elseif dispatch < 35 then
                        v13:FireServer(Attribute_4, SUN, v17)

                        dispatch = 35
                    else
                        dispatch = if not a21:GetAttribute("DragEnabled") then 43 else 36
                    end
                elseif dispatch < 42 then
                    if dispatch < 40 then
                        if dispatch < 39 then
                            dispatch = if not a21:GetAttribute("speedreduction") then 41 else 39
                        else
                            Attribute_5 = a21:GetAttribute("speedreduction")
                            dispatch = if not (a5 * 0.8 <= Attribute_5) then 41 else 40
                        end
                    elseif dispatch < 41 then
                        v8 = false
                        dispatch = 41
                    else
                        dispatch = if not v8 then 43 else 42
                    end
                elseif dispatch < 44 then
                    if dispatch < 43 then
                        a21:SetAttribute("speedreduction", (a21:GetAttribute("speedreduction") or 0) + 0.0125 * a8 * 60)

                        dispatch = 43
                    else
                        v18 = a5 - (a21:GetAttribute("speedreduction") or 0)
                        v8 = a12
                        dispatch = if not a21:GetAttribute("PitchOver") then 47 else 44
                    end
                elseif dispatch < 45 then
                    Attribute_6 = a21:GetAttribute("PO_T")
                    dispatch = if Attribute_6 then 46 else 45
                else
                    Attribute_6 = math.min(a12, (TrajectoryShared.pitchOverHoldCap(a21, a17)))
                    dispatch = 46
                end
            elseif dispatch < 54 then
                if dispatch < 50 then
                    if dispatch < 48 then
                        if dispatch < 47 then
                            v8 = math.max(a12 - Attribute_6, 0)
                            dispatch = 47
                        else
                            v12 = v18
                                * math.clamp(v8 / math.max(Attribute, 0.01) + (a21:GetAttribute("PO_SEED") or a17) / v18, 0, 1)
                            Y = a21:GetAttribute("GravLaunchAlt")
                            dispatch = if Y then 49 else 48
                        end
                    elseif dispatch < 49 then
                        Y = a1.Y
                        dispatch = 49
                    else
                        v13 = workspace.Gravity / 3.57
                        v14 = (Y - a7.Y) / 3.57
                        v15 = math.max(v18, 1)
                        v15 = math.clamp(v13 * v14 / v15, -v18 * 0.8, v18 * 1.5)

                        a21:SetAttribute("SpeedGravityAccum", v15)

                        v12 = math.max(v12 + v15, 0)
                        v13 = a21:GetAttribute("Cd") or 0
                        dispatch = if not (v13 > 0) then 51 else 50
                    end
                elseif dispatch < 52 then
                    if dispatch < 51 then
                        v12 = math.max(v12 - v13 / 1000000 * v12 * v12 * a8, 0)
                        dispatch = 51
                    else
                        dispatch = if not a21:GetAttribute("PP_DECEL") then 54 else 52
                    end
                elseif dispatch < 53 then
                    Attribute_7 = a21:GetAttribute("PP_VCAP")
                    dispatch = if not Attribute_7 then 54 else 53
                else
                    v14 = math.max(a21:GetAttribute("SpeedGravityAccum") or 0, 0)
                    v12 = math.min(v12, (math.max(Attribute_7, v18 * TrajectoryShared.TERMINAL_MIN_FRAC)) + v14)
                    dispatch = 54
                end
            elseif dispatch < 58 then
                if dispatch < 56 then
                    if dispatch < 55 then
                        if not a13 then
                            v1 = a13
                            dispatch = 58
                        else
                            dispatch = 55
                        end
                    elseif not a13:HasTag("SmokeObj") then
                        v1 = a13
                        dispatch = 58
                    else
                        dispatch = 56
                    end
                elseif not (dispatch < 57) then
                    v1 = nil
                    dispatch = 58
                elseif not a21:GetAttribute("IgnoreSmoke") then
                    v1 = a13
                    dispatch = 58
                else
                    dispatch = 57
                end
            elseif not (dispatch < 60) then
                dispatch = if dispatch < 61 then
                    if not v1 then 64 else 61
                else
                    if not SUN then 64 else 62
            elseif dispatch < 59 then
                dispatch = if not a21:GetAttribute("RadarCue") then 60 else 59
            else
                v1 = nil
                dispatch = 60
            end
        elseif dispatch < 93 then
            if dispatch < 77 then
                if dispatch < 69 then
                    if not (dispatch < 65) then
                        dispatch = if dispatch < 67 then
                            if dispatch < 66 then
                                if not SUN then 70 else 66
                            else
                                if Attribute_8 == "ARH" then 69 else 67
                        else
                            if dispatch < 68 then
                                if Attribute_8 == "ARM" then 69 else 68
                            else
                                if Attribute_8 ~= "SARH" then 70 else 69
                    elseif dispatch < 63 then
                        dispatch = if v1:HasTag("SmokeObj") then 64 else 63
                    elseif dispatch < 64 then
                        v1 = nil
                        dispatch = 64
                    else
                        Attribute_8 = a21:GetAttribute("SeekerType")
                        dispatch = if not v1 then 70 else 65
                    end
                elseif dispatch < 73 then
                    if dispatch < 71 then
                        if dispatch < 70 then
                            v1 = nil
                            dispatch = 70
                        else
                            dispatch = if SUN then 73 else 71
                        end
                    elseif dispatch < 72 then
                        dispatch = if not a21:GetAttribute("IOG_X") then 73 else 72
                    else
                        SUN = TrajectoryShared.getIOGAimPart(a21)
                        dispatch = 73
                    end
                elseif not (dispatch < 75) then
                    dispatch = if dispatch < 76 then
                        if not v1 then 77 else 76
                    else
                        if not a21:GetAttribute("ir") then 104 else 77
                elseif dispatch < 74 then
                    dispatch = if not a21:GetAttribute("GoneDumb") then 75 else 74
                else
                    SUN = nil
                    dispatch = 75
                end
            elseif dispatch < 85 then
                if dispatch < 81 then
                    if dispatch < 79 then
                        if dispatch < 78 then
                            dispatch = if a21:GetAttribute("HasLoS") ~= false then 79 else 78
                        else
                            a21:SetAttribute("HasLoS", true)

                            dispatch = 79
                        end
                    elseif dispatch < 80 then
                        dispatch = if not SUN then 93 else 80
                    else
                        a10.Gains.kD = v11 * TrajectoryShared.GUIDANCE_DAMP
                        a11.Gains.kD = v11 * TrajectoryShared.GUIDANCE_DAMP
                        dispatch = if v4 then 82 else 81
                    end
                elseif not (dispatch < 83) then
                    dispatch = if dispatch < 84 then
                        if a21:GetAttribute("PP_DECEL") then 87 else 84
                    else
                        if not (v16 > 5) then 87 else 85
                elseif dispatch < 82 then
                    v4 = CFrame.new()
                    dispatch = 82
                else
                    v15 = SUN.CFrame * v4
                    a21:SetAttribute("AIM_OFF", (Vector3.new(v15.Position.X - SUN.Position.X, 0, v15.Position.Z - SUN.Position.Z)).Magnitude)

                    Magnitude_2 = Vector3.new(v15.Position.X - a7.X, 0, v15.Position.Z - a7.Z).Magnitude
                    v16 = a7.Y - v15.Position.Y
                    v17 = math.min(math.max(v16 * TrajectoryShared.TERMINAL_DECEL_TRIGGER, v18 * TrajectoryShared.TERMINAL_DECEL_MIN_DIST_PER_SPEED), TrajectoryShared.TERMINAL_DECEL_MAX_DIST)
                    dispatch = if not (v18 < TrajectoryShared.DIRECT_ATTACK_MIN_SPEED) then 87 else 83
                end
            elseif dispatch < 89 then
                if dispatch < 87 then
                    if dispatch < 86 then
                        dispatch = if not (Magnitude_2 < v17) then 87 else 86
                    else
                        a21:SetAttribute("PP_DECEL", true)

                        dispatch = 87
                    end
                elseif dispatch < 88 then
                    dispatch = if not a21:GetAttribute("PP_DECEL") then 90 else 88
                else
                    v17 = math.sqrt((math.max(TrajectoryShared.TERMINAL_RADIUS_FRAC * Magnitude_2 * v7 * workspace.Gravity, 0)))
                        / 3.57
                    a21:SetAttribute("PP_VCAP", v17)

                    dispatch = if not (v17 < v12) then 90 else 89
                end
            elseif dispatch < 91 then
                if dispatch < 90 then
                    v12 = math.max(v17, (math.min(v18 * TrajectoryShared.TERMINAL_MIN_FRAC, v12)))
                    dispatch = 90
                else
                    v16 = TrajectoryShared.aimVelocity(a21, SUN)
                    a21:SetAttribute("DBG_TICK", ((a21:GetAttribute("DBG_TICK")) or 0) + 1)

                    v19, v20 = TrajectoryShared.atgmAPNStep(a7, v15.Position, v16, a3, v12, v18, Attribute, v7, a8, a12, a4, a21:GetAttribute("XAdd"), a21:GetAttribute("YAdd"), a22, a21)
                    v2 = v19
                    v3 = v20
                    dispatch = if a22 == 1 then 92 else 91
                end
            else
                if dispatch < 92 then
                    _G.IRCMInterfereing = true
                else
                    _G.IRCMInterfereing = false
                end

                dispatch = 105
            end
        elseif dispatch < 109 then
            if dispatch < 101 then
                if dispatch < 97 then
                    if dispatch < 95 then
                        if dispatch < 94 then
                            dispatch = if a21:GetAttribute("ir") then 103 else 94
                        else
                            CFrame.new(a7, a7 + a3)

                            dispatch = if not a21:GetAttribute("ir") then 96 else 95
                        end
                    elseif dispatch < 96 then
                        CFrame_5 = a21.CFrame
                        dispatch = if CFrame_5 then 97 else 96
                    else
                        CFrame_5 = shared.gunBrick.CFrame:ToObjectSpace((CFrame.new(a7))).Position
                            / 300
                        dispatch = 97
                    end
                elseif dispatch < 99 then
                    if dispatch < 98 then
                        v17 = math.clamp(-a10:Calculate(0, sqRtKeepSign(CFrame_5.X), a8) * math.clamp(a12 * 5 - 0.5, 0, 1) / 500, -0.1 * v10, 0.1 * v10)
                            * a22
                            + (1 - a22) * (a21:GetAttribute("XAdd") or 1)
                        v19 = math.clamp((a11:Calculate(0, sqRtKeepSign(CFrame_5.Y), a8)) * math.clamp(a12 * 5 - 0.5, 0, 1) / 500, -0.1 * v10, 0.1 * v10)
                            * a22
                            + (1 - a22) * (a21:GetAttribute("YAdd") or 1)
                        dispatch = if a22 == 1 then 99 else 98
                    else
                        _G.IRCMInterfereing = true
                        dispatch = 100
                    end
                elseif dispatch < 100 then
                    _G.IRCMInterfereing = false
                    dispatch = 100
                else
                    v16 = calculateGForces(CFrame.Angles(a23, a24, 0), CFrame.Angles(v17, v19, 0), v12, a8)
                    dispatch = if not (v7 < v16) then 102 else 101
                end
            elseif dispatch < 105 then
                if dispatch < 103 then
                    if dispatch < 102 then
                        v20 = v7 / v16
                        v2 = v17 * v20
                        v3 = v19 * v20
                    else
                        v2 = v17
                        v3 = v19
                    end
                elseif dispatch < 104 then
                    v16, v17 = TrajectoryShared.unguidedDrift(a21:GetAttribute("XAdd"), a21:GetAttribute("YAdd"), a8)
                    v2 = v16
                    v3 = v17
                else
                    v16, v17 = TrajectoryShared.unguidedDrift(a21:GetAttribute("XAdd"), a21:GetAttribute("YAdd"), a8)
                    v2 = v16
                    v3 = v17

                    a21:SetAttribute("HasLoS", false)
                end

                dispatch = 105
            elseif dispatch < 107 then
                if dispatch < 106 then
                    v5 = v2
                    v6 = v3
                    LookVector = ((CFrame.lookAt(Vector3.new(), a3)) * CFrame.Angles(v3 or 0, v2 or 0, 0)).LookVector
                    v16 = math.acos((math.clamp(a3:Dot(LookVector), -1, 1)))
                    v16 = v12 * 3.57 * (v16 / math.max(a8, 0.0001))

                    a21:SetAttribute("APN_G", v16 / workspace.Gravity)
                    a21:SetAttribute("APN_Accel", v16 / 3.57)
                    TrajectoryShared.dbgMissile("TrajInit", a21, a20, a12, v12, v18, v7, LookVector, a7, a18, v2, v3)

                    detProbe = TrajectoryShared.detProbe
                    v17 = "owner"
                    v19 = a21
                    v20 = a12
                    v21 = a7
                    v22 = LookVector
                    v23 = v12
                    v24 = a22
                    v25 = false
                    dispatch = if v1 == nil then 107 else 106
                else
                    v25 = not a21:GetAttribute("ir")
                    dispatch = 107
                end
            elseif dispatch < 108 then
                dispatch = if SUN ~= nil then 109 else 108
            else
                v26 = false
                dispatch = 110
            end
        elseif dispatch < 117 then
            if dispatch < 113 then
                if dispatch < 111 then
                    if dispatch < 110 then
                        v26 = true
                        dispatch = 110
                    else
                        dispatch = if a18 ~= nil then 112 else 111
                    end
                else
                    v27 = not (dispatch < 112)
                    dispatch = 113
                end
            elseif dispatch < 115 then
                if dispatch < 114 then
                    dispatch = if not SUN then 117 else 114
                else
                    CFrame_7 = SUN.CFrame
                    v28 = v4
                    dispatch = if v28 then 116 else 115
                end
            elseif dispatch < 116 then
                v28 = CFrame.new()
                dispatch = 116
            else
                Y_2 = (CFrame_7 * v28).Position.Y
                dispatch = if Y_2 then 118 else 117
            end
        elseif dispatch < 121 then
            if dispatch < 119 then
                if dispatch < 118 then
                    Y_2 = nil
                    dispatch = 118
                else
                    detProbe(v17, v19, v20, v21, v22, v23, v24, v25, v26, v27, Y_2)

                    v11 = Vector3.new(0, 0, 0)
                    dispatch = if not a21:GetAttribute("PitchOver") then 124 else 119
                end
            elseif dispatch < 120 then
                v9 = a21:GetAttribute("PO_T")
                v7 = v9 or a12
                dispatch = if not v9 then 121 else 120
            else
                v16 = math.clamp(1 - (a12 - v9) / 0.5, 0, 1)
                dispatch = if v16 then 122 else 121
            end
        elseif not (dispatch < 123) then
            if not (dispatch < 124) then
                v11 = CFrame.new(a7 + (v12 * 3.57 * LookVector + v11 + a4 * math.clamp(1 - a12 / 2, 0, 1)) * a8, a7)
                debug.profileend()

                return v11.Position, v2, v3, LookVector, v12, v5, v6
            end

            v11 = Vector3.new(0, -workspace.Gravity * v7 * v16, 0)
            dispatch = 124
        elseif dispatch < 122 then
            v16 = 1
            dispatch = 122
        else
            dispatch = if not (v16 > 0) then 124 else 123
        end
    end
end

local TweenService = game:GetService("TweenService")

local function getPosatTimeHybrid(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28)
    -- Line: 721
    -- upvalues: TrajectoryShared (val), getPosatTime (val), getPosatTimeATGM (val)
    local v1
    debug.profilebegin("getPosatTimeHybrid")

    local LaunchVelocity = a19:FindFirstChild("LaunchVelocity")
    local Value = LaunchVelocity and LaunchVelocity.Value or 0
    local v2 = a19:FindFirstChild("ActivationTime")
    local v3, v4 = TrajectoryShared.pitchOverEject(a18, Value, v2 and v2.Value or 0, a3)
    local v5 = v3
    local v6 = v4
    v2 = a18:GetAttribute("AccelTime") or math.sqrt(a5) / 8

    if a2 <= v6 then
        local Unit

        if a19.Name == "ATGM" then
            a6 = workspace.Gravity
        end

        v3 = getPosatTime(a1, a2, a3, a4, v5, a6)
        v4 = a3 * v5 * 3.57 + Vector3.new(0, -a6 * a2, 0)

        if a18:GetAttribute("PO_SEED") ~= nil then
            Unit = if not (0.001 < v4.Magnitude) then a3 else v4.Unit
        else
            v1 = v5 * 3.57
            Unit = if not (a6 * v6 * 1.5 <= v1) then
                a3
            else
                if not (0.001 < v4.Magnitude) then a3 else v4.Unit
        end

        debug.profileend()

        return v3, nil, nil, Unit, v5, a23, a24
    end

    v3 = a12 - v6
    local Attribute = a18:GetAttribute("PO_T")
    v1 = false

    if v3 - (Attribute or 0) <= v2 then
        v1 = not a18:GetAttribute("PitchOver") or Attribute ~= nil
    end

    if a18:FindFirstChild("Smoke") and a18:FindFirstChild("Attachment") then
        if v1 then
            a18.Attachment.Fire:Emit((math.clamp(math.floor(a2 * 10 - 2), 0, 5)))
            a18.Attachment.Shock:Emit((math.clamp(math.floor(a2 * 10 - 2), 0, 5)))
        end

        debug.profileend()

        return getPosatTimeATGM(a1, a2, a17, a4, a5, a6, a7, a8, a9, a10, a11, a12 - v6, a13, a14, a15, a16, v5, a20, a21, a19, a18, a22, a23, a24, a25, a26, a27, a28)
    end

    debug.profileend()

    return false
end

local MultModule = require(game.ReplicatedStorage.MultModule)

local function multE(a1, a2, a3, a4) -- Line: 768; upvalues: MultModule (val)
    debug.profilebegin("multE")

    local v1 = if a3.Name == "HEAT" then
        MultModule.MultThingChem(a2)
    else
        if a3.Name == "HE" then
            MultModule.MultThingChem(a2)
        else
            if a3.Name == "HESH" then
                MultModule.MultThingChem(a2)
            else
                if a4:GetAttribute("Kinetic") then
                    MultModule.MultThing(a2)
                else
                    if a3.Name ~= "ATGM" then
                        MultModule.MultThing(a2)
                    else
                        MultModule.MultThingChem(a2)
    debug.profileend()

    return v1
end

local Mookata = game.ReplicatedStorage.Mookata

local function destroyERA(a1) -- Line: 781; upvalues: HitCam (val), Mookata (val)
    debug.profilebegin("destroyERA")

    local Attribute = a1:GetAttribute("Owner")
    local Attribute_2 = a1:GetAttribute("PartRef")
    local v1 = HitCam.findLiveChassis("Chassis" .. tostring(Attribute), a1)

    if a1:IsDescendantOf(workspace.Vehicles) then
        for i2, i3 in ipairs(HitCam.simPartsByRef(v1, Attribute_2)) do
            i3:Destroy()
        end
    elseif a1:IsDescendantOf(workspace.VehiclesSim) then
        for i, v in ipairs(HitCam.livePartsByRef(v1, Attribute_2)) do
            v:Destroy()
        end
    end

    Mookata:FireServer(Attribute, Attribute_2)
    a1:Destroy()
    debug.profileend()
end

local CollectionService = game:GetService("CollectionService")

local function playHitSound(a1) -- Line: 802; upvalues: Debris (val)
    debug.profilebegin("playHitSound")

    local CritSound = game.ReplicatedStorage.CritSound
    local v1 = CritSound:Clone()
    v1.Playing = true
    v1.SoundGroup = game.SoundService.Unaffected
    v1.Parent = workspace.Projectiles

    Debris:AddItem(v1, CritSound.TimeLength / CritSound.PlaybackSpeed)
    debug.profileend()
end

local function xplode(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21)
    -- Line: 813
    -- upvalues: LocalPlayer (val), serverBotIsEnemy (val), CollectionService (val), u150 (val), destroyERA (val)
    -- upvalues: multE (val), Damage (val), penTrace (val), u148 (val), u0 (val), encryptWithKey (val)
    -- upvalues: playHitSound (val), sendShot (val), u59 (val)
    local Attribute_2, Attribute_6, HullNode, Name, Name_3, Normal, ReplicatorShellHit, Unit, _print, _print_2, dmg,
        dmg_2, dmg_3, format, format_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
    debug.profilebegin("xplode")

    if a15 then
        debug.profileend()
        return true
    end

    local u28 = {}
    local v14 = 0
    local u63 = 1
    local Value = a17.ExplosiveMult.Value
    local Value_2 = a17.Penetration.Value

    if a17.Name == "HE" then
        v14 = (a11 / 50) ^ 3 + 14.28
        u63 = 1.6 * Value
    elseif a17.Name == "HESH" then
        v14 = (a11 / 50) ^ 3 + 7.14
        u63 = 1 * Value
    elseif a17.Name == "APHE" or a17.Name == "HEAT" or a17.Name == "ATGM" then
        v14 = (a11 / 50) ^ 3 + 3.57
        u63 = 0.4 * Value

        if a17:GetAttribute("TopAttack") == true then
            u63 = u63 * 3
        end
    end

    if a20:GetAttribute("uniqueid")
        and a20:GetAttribute("isatgm")
        and game.ReplicatedStorage:FindFirstChild("atgm_d") then
        game.ReplicatedStorage.atgm_d:FireServer(a20, (a20:GetAttribute("uniqueid")))
    end

    if a17.Name ~= "HE"
        and a17.Name ~= "HESH"
        and a17.Name ~= "APHE"
        and a17.Name ~= "HEAT"
        and a17.Name ~= "ATGM" then
        debug.profileend()
        return true
    end

    if a17.Name == "APHE" then
        a2 = if not a16 then
            a2 - a13.Unit * 0.01
        else
            a3 + a13.Unit * a17.FuseDelay.Value / 0.280112
    end

    local v15 = false
    local _next = next
    local Children, Children_2 = workspace.Vehicles:GetChildren()

    for k, v in _next, Children, Children_2 do
        HullNode = v:FindFirstChild("HullNode")

        if HullNode and (HullNode.Position - a2).Magnitude < v14 + 20 then
            Name = v.Name
            Attribute_2 = LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name

            if Name ~= Attribute_2
                and game.Players:FindFirstChild((HullNode:GetAttribute("Owner")))
                and game.Players:FindFirstChild((HullNode:GetAttribute("Owner"))).Team
                    ~= LocalPlayer.Team then
                v15 = true
                break
            end

            if serverBotIsEnemy(v) then
                v15 = true
                break
            end
        end
    end

    if not v15 then
        debug.profileend()
        return
    end

    local u990 = math.clamp((a11 / 24) ^ 2 + 5, 1, 10000) / 4
    local v16 = if a17.Name == "HE" or a17.Name == "HESH" or a17.Name == "HEAT" then
        if a9 then
            math.clamp(((a11 / 30) ^ 3 + 10) * Value, 10, 1000)
        else
            if a17:GetAttribute("TopAttack") ~= true then
                math.clamp(((a11 / 30) ^ 3 + 10) * Value, 20, 2000)
            else
                math.clamp(((a11 / 40) ^ 3 + 10) * Value, 10, 100) / 2
    else
        if a17.Name ~= "ATGM" then
            math.clamp(((a11 / 40) ^ 3 + 30) * Value, 30, 1000)
        else
            if a9 then
                math.clamp(((a11 / 30) ^ 3 + 10) * Value, 10, 1000)
            else
                if a17:GetAttribute("TopAttack") ~= true then
                    math.clamp(((a11 / 30) ^ 3 + 10) * Value, 20, 2000)
                else
                    math.clamp(((a11 / 40) ^ 3 + 10) * Value, 10, 100) / 2
    local v17 = workspace.Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name)
    local Tagged = CollectionService:GetTagged("SmokeObj")
    local v18 = a12[#a12]

    for i = 1, v16 do
        v2 = 1
        v3 = if a17.Name ~= "APHE" or not a16 then
            {workspace.Projectiles, v17, unpack(Tagged)}
        else
            {workspace.Projectiles, v17, v18, unpack(Tagged)}
        v4 = nil

        if a17.Name == "HE" or a17.Name == "HESH" or a17.Name == "HEAT" then
            v4 = if a9 or a17:GetAttribute("TopAttack") ~= true then
                math.rad((math.random(-180, 180)))
            else
                math.rad((math.random(-10, 10)))
        elseif a17.Name ~= "ATGM" then
            if a17.Name == "APHE" then
                v4 = math.rad((math.random(-180, 180)))
            end
        else
            v4 = if a9 or a17:GetAttribute("TopAttack") ~= true then
                math.rad((math.random(-180, 180)))
            else
                math.rad((math.random(-10, 10)))
        end

        v5 = math.rad((math.random(-180, 180)))
        local u448 = (CFrame.new(Vector3.new(0, 0, 0), a4)) * CFrame.Angles(0, 0, v5)
            * CFrame.Angles(0, v4, 0).LookVector
        v5 = Value * u448 * ((a11 / 40) ^ 3 + 3.57)
        v4 = Ray.new(a2 + a4 * 0.007, v5)
        u150.ExcludeInstances = v3
        v5 = workspace:Raycast(v4.Origin, v4.Direction, u150)
        local Instance_2 = v5

        if Instance_2 then
            Instance_2 = v5.Instance
        end

        if not v5 then
            Position = v4.Origin + v4.Direction
        else
            local Position = v5.Position

            if not Position then
                Position = v4.Origin + v4.Direction
            end
        end

        if v5 then
            Normal = v5.Normal
        end

        if Instance_2 then
            table.insert(v3, Instance_2)

            v5 = Instance_2:GetAttribute("Owner")

            if v5 then
                local u533 = a10.findLiveChassis("Chassis" .. v5, Instance_2)

                if u533 and not u28[u533.Name] then
                    if serverBotIsEnemy(u533) then
                        if u533.HullNode:GetAttribute("waaa") == "happy" then
                            a10.acquireSim(u533)

                            for i2, j in ipairs(a10.simPartsByRef(u533, Instance_2:GetAttribute("PartRef"))) do
                                if j.Parent then
                                    table.insert(v3, j)
                                end
                            end

                            v8, v9, v10, v11 = a10.HitCam(Instance_2, Position)
                            dmg = u28[u533.Name] and u28[u533.Name].dmg or {}
                            u28[u533.Name] = {v8, v9, v10, v11}
                            u28[u533.Name].dmg = dmg

                            table.insert(v3, u533)

                            shared.lasthit = tick()
                        end
                    elseif not u533:GetAttribute("Server")
                        and game.Players:FindFirstChild(v5)
                        and game.Players:FindFirstChild(v5).Team ~= LocalPlayer.Team
                        and u533.HullNode:GetAttribute("waaa") == "happy" then
                        a10.acquireSim(u533)

                        for i3, k2 in ipairs(a10.simPartsByRef(u533, Instance_2:GetAttribute("PartRef"))) do
                            if k2.Parent then
                                table.insert(v3, k2)
                            end
                        end

                        v8, v9, v10, v11 = a10.HitCam(Instance_2, Position)
                        dmg = u28[u533.Name] and u28[u533.Name].dmg or {}
                        u28[u533.Name] = {v8, v9, v10, v11}
                        u28[u533.Name].dmg = dmg

                        table.insert(v3, u533)

                        shared.lasthit = tick()
                    end
                end

                local u672 = workspace.VehiclesSim:FindFirstChild("Chassis" .. v5)

                if u990 > 6 and Instance_2.Name == "ERA" then
                    destroyERA(Instance_2)
                end

                v2 = multE(v2, Instance_2, a17, a20)

                if v5 then
                    if Instance_2:GetAttribute("Health") or Damage.shouldShowNonDamagingSpall() then
                        task.spawn(function()
                            -- Line: 957
                            -- upvalues: u533 (val), u28 (val), Damage (upval), a2 (ref), Position (val), u990 (val)
                            -- upvalues: u63 (ref), Instance_2 (val), a11 (val), u672 (ref), a21 (val)
                            if u533
                                and u28[u533.Name]
                                and type(u28[u533.Name][3]) == "table" then
                                local v1 = #u28[u533.Name][3]

                                if v1 > 0 then
                                    v1 = u28[u533.Name]
                                    v1.dmg = Damage.Damage(a2, Position, false, u990 * u63, Instance_2, a11, u28[u533.Name][1], u28[u533.Name][4], u28[u533.Name][3], u28[u533.Name].dmg, u672, a21)
                                    v1 = u28[u533.Name][3][table.find(u28[u533.Name][1], Instance_2.Name)]
                                end
                            end
                        end)
                    end
                end

                local function processHit(a1, a2_2, a3, a4, a5, a6, a7, a8, a9)
                    -- Line: 966
                    -- upvalues: multE (upval), a20 (val), penTrace (upval), u448 (val), u148 (upval), u533 (val)
                    -- upvalues: Damage (upval), a2 (ref), a21 (val), processHit (val)
                    local v1 = 1

                    if a1 then
                        v1 = multE(v1, a1, a6, a20)
                    end

                    local v2 = penTrace(a2_2, u448, a1, a3 * v1, a4)

                    if #v2 == 0 then
                        return
                    end

                    local v3 = v2[1]

                    if not (v3.thicknessMM <= 0.005) then
                        local thicknessMM = v3.thicknessMM

                        if not (a3 * v1 < thicknessMM) then
                            local v4 = a3 - v3.thicknessMM / v1
                            v2 = v3.exitPos - u448.Unit * 0.05
                            u148.ExcludeInstances = a4
                            v3 = workspace:Raycast(v2, u448 * 20, u148)
                            local Instance_2 = v3 and v3.Instance
                            local Position = v3 and v3.Position or v2 + u448 * 20

                            if v3 then
                                local Normal = v3.Normal
                            end

                            if Instance_2 then
                                table.insert(a4, Instance_2)
                            end

                            if u533 and a5[u533.Name] and Instance_2 then
                                if Instance_2:GetAttribute("Owner") then
                                    local v5

                                    if Instance_2:GetAttribute("Health") then
                                        if type(a5[u533.Name][1]) == "table" then
                                            v5 = #a5[u533.Name][1]

                                            if v5 > 0 then
                                                v5 = a5[u533.Name]
                                                v5.dmg = Damage.Damage(a2, Position, false, a8 * a9, Instance_2, a7, a5[u533.Name][1], a5[u533.Name][4], a5[u533.Name][3], a5[u533.Name].dmg, u533, a21)
                                                v3 = a5[u533.Name][3][table.find(a5[u533.Name][1], Instance_2.Name)]
                                            end
                                        end
                                    elseif Damage.shouldShowNonDamagingSpall()
                                        and type(a5[u533.Name][1]) == "table" then
                                        v5 = #a5[u533.Name][1]

                                        if v5 > 0 then
                                            v5 = a5[u533.Name]
                                            v5.dmg = Damage.Damage(a2, Position, false, a8 * a9, Instance_2, a7, a5[u533.Name][1], a5[u533.Name][4], a5[u533.Name][3], a5[u533.Name].dmg, u533, a21)
                                            v3 = a5[u533.Name][3][table.find(a5[u533.Name][1], Instance_2.Name)]
                                        end
                                    end
                                end

                                if v4 > 0 then
                                    processHit(Instance_2, Position, v4, a4, a5, a6, a7, a8, a9)
                                end
                            end
                        end
                    end
                end

                if a20:GetAttribute("Kinetic") then
                    v11 = Value_2
                        * (if a17.Name ~= "APHE" then math.max(1, (a11 / 100) ^ 1.5) else 1)
                    v9 = math.max(v11 - math.clamp((a2 - Position).Magnitude / v2 / v14 * v11, 0, v11), a11 / 15)
                elseif a17.Name == "HEAT" then
                    v10 = (a11 / 8) ^ 1.3
                    v9 = v10
                        - math.clamp((a2 - Position).Magnitude / v2 / v14 * v10, 0, v10)
                elseif a17.Name ~= "ATGM" then
                    v11 = Value_2
                        * (if a17.Name ~= "APHE" then math.max(1, (a11 / 100) ^ 1.5) else 1)
                    v9 = math.max(v11 - math.clamp((a2 - Position).Magnitude / v2 / v14 * v11, 0, v11), a11 / 15)
                else
                    v10 = (a11 / 8) ^ 1.3
                    v9 = v10
                        - math.clamp((a2 - Position).Magnitude / v2 / v14 * v10, 0, v10)
                end

                v9 = v9
                    * (if a17.Name ~= "HESH" then if a17.Name ~= "APHE" then 1 else 0.11 else 0.11)
                processHit(Instance_2, Position, v9, v3, u28, a17, a11, u990, u63)
            end
        end
    end

    local _next_2 = next
    local v19 = nil

    for k3, n in _next_2, u28, v19 do
        if n.dmg and next(n.dmg) then
            v18 = n[3] and n[3][1]
            v1 = v18 and v18:GetAttribute("Owner")
            v17 = v1 and workspace.Vehicles:FindFirstChild("Chassis" .. v1)

            if v17 then
                if u0.spallDebug then
                    _print_2 = print
                    format_2 = string.format
                    v6 = tostring(k3)
                    dmg_3 = n.dmg

                    debug.profilebegin("dictionarySize")

                    v7 = 0

                    if dmg_3 then
                        for k4, m in next, dmg_3 do
                            v7 = v7 + 1
                        end
                    end

                    debug.profileend()
                    _print_2(format_2("[spallDebug] SENT %s | dmgEntries=%d | #moduleReal=%d", v6, v7, #n[3]))
                end

                game.Players:SetAttribute("CombatState", 16)

                v16 = math.random()
                v4 = (if not v17:GetAttribute("Server") then game.Players[v1].UserId else 1)
                    * 5769
                    * v16
                    * (#v17.HullStr.Value + #v17.TurretStr.Value
                        + #v17.GunStr.Value)
                    + math.floor(a2.Magnitude + 0.5) % 321
                Name_3 = nil

                if a9 and a9:FindFirstAncestorWhichIsA("Folder") then
                    Name_3 = a9:FindFirstAncestorWhichIsA("Folder").Name
                end

                v17 = encryptWithKey(n.dmg, 77020)
                playHitSound("Crit")

                ReplicatorShellHit = game.ReplicatedStorage.ReplicatorShellHit
                v12 = n[3]
                Attribute_6 = a20:GetAttribute("uniqueid")
                Unit = if a17:GetAttribute("TopAttack") ~= true then
                    not (typeof(a13) ~= "Vector3") and 0.01 < a13.Magnitude and a13.Unit
                        or nil
                else
                    Vector3.new(0, -1, 0)
                v13 = u59 and u59.packet(a20, v18, a2, a13)

                sendShot(a19, ReplicatorShellHit, v4, v16, a19, v17, nil, nil, v12, a17, a2, Name_3, a18, a11, Attribute_6, Unit, v13)
            elseif u0.spallDebug then
                _print = print
                format = string.format
                v6 = tostring(k3)
                dmg_2 = n.dmg

                debug.profilebegin("dictionarySize")

                v7 = 0

                if dmg_2 then
                    for k5, i5 in next, dmg_2 do
                        v7 = v7 + 1
                    end
                end

                debug.profileend()
                _print(format("[spallDebug] DROPPED %s | dmgEntries=%d | #moduleReal=%s", v6, v7, (tostring(n[3] and #n[3] or "nil"))))
            end
        end
    end

    debug.profileend()

    return true
end

local u240 = {}

function u0.destroyShell(a1, a2, a3) -- Line: 1058; upvalues: CollectionService (val), u240 (val)
    debug.profilebegin("destroyShell")

    task.spawn(function()
        -- Line: 1060
        -- upvalues: a3 (val), a1 (val), CollectionService (upval), u240 (upval), a2 (val)
        if a3 == "ATGM" then
            _G.IRCMInterfereing = false
        end

        if a1:GetAttribute("uniqueid") and next(CollectionService:GetTagged((a1:GetAttribute("uniqueid")))) then
            local Attribute_3

            for k, v in pairs(CollectionService:GetTagged((a1:GetAttribute("uniqueid")))) do
                Attribute_3 = a1:GetAttribute("uniqueid")
                v:RemoveTag(Attribute_3)
            end
        end

        if a3 ~= "ATGM" and not a1:FindFirstChild("BillboardGui") then
            a1:Destroy()
            return
        end

        if a3 == "ATGM" and not a1:FindFirstChild("Attachment") then
            a1:Destroy()
            return
        end

        a1.Transparency = 1

        if a3 ~= "ATGM" then
            if a1:FindFirstChild("BillboardGui") then
                a1.BillboardGui:Destroy()
            end

            if a1:FindFirstChild("BulletTrace") then
                a1.BulletTrace:Destroy()
            end

            task.wait(0.01 * a2)
            a1:Destroy()

            return
        end

        local _next_2 = next
        local Children, Children_2 = a1:GetChildren()

        for k2, i in _next_2, Children, Children_2 do
            if not i:IsA("Trail") then
                i:Destroy()
            end
        end

        a1:SetAttribute("Inactive", true)

        if u240[a1] then
            for k3, j in pairs(u240[a1]) do
                j:Destroy()
            end
        end

        if not a1:FindFirstChild("Smoke") then
            return
        end

        local Lifetime = a1.Smoke.Lifetime
        local Cable = a1:FindFirstChild("Cable")

        if Cable then
            Lifetime = math.max(a1.Smoke.Lifetime, Cable.Lifetime)
        end

        task.delay(
            Lifetime,
            function() -- Line: 1099; upvalues: a1 (upval)
                a1:Destroy()
            end
        )
    end)

    debug.profileend()
end

local u242 = {}

local function sarhVehicleOf(a1) -- Line: 1120
    if not a1 then
        return nil
    end

    if a1:IsA("Attachment") then
        a1 = a1.Parent
    end

    local Parent_2 = a1

    while Parent_2 do
        if not Parent_2.Parent then
            break
        end

        if Parent_2.Parent ~= workspace.Vehicles and Parent_2.Parent ~= workspace.Drones then
            Parent_2 = Parent_2.Parent
            continue
        end

        return Parent_2
    end

    return a1
end

local u247 = setmetatable(
    {},
    {__mode = "k"}
)
local u248 = 0
local u249 = 0

function u0.Trajectory(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17)
    -- Line: 1140
    -- upvalues: InFlightSeeker (val), u0 (val), HitCam (val), CollectionService (val), makeShell (val)
    -- upvalues: TrajectoryShared (val), SyncedPhysicsClock (val), HttpService (val), u59 (val), LocalPlayer (val)
    -- upvalues: u17 (val), sarhVehicleOf (val), TweenService (val), RoPID (val), Debris (val), sendShot (val)
    -- upvalues: collectProxyTargets (val), u247 (val), collectAPSSystems (val), collectIRCM (val), u242 (val)
    -- upvalues: u249 (ref), u64 (val), calculateIRCMEffect (val), segmentRay (val), segmentRay2 (val), aou (val)
    -- upvalues: getPosatTimeHybrid (val), GetVelocityAtTimeATGM (val), getPosatTime (val), GetVelocityAtTime (val)
    -- upvalues: findPerpendicularPoint (val), calcAngle3Pts (val), xplode (val), checkAPS (val), GuiCreator (val)
    -- upvalues: serverBotIsEnemy (val), Damage (val), u248 (ref), playHitSound (val), encryptWithKey (val)
    -- upvalues: destroyERA (val), RunService (val)
    local u20 = InFlightSeeker.new(u0)
    local v1 = a15

    pcall(HitCam.prewarmShot, a4, a2, a3, a6, a13, v1)

    task.spawn(function()
        -- Line: 1146
        -- upvalues: a2 (ref), a11 (val), a1 (val), CollectionService (upval), a4 (ref), makeShell (upval), a5 (val)
        -- upvalues: a12 (val), TrajectoryShared (upval), SyncedPhysicsClock (upval), a7 (val), HttpService (upval)
        -- upvalues: u59 (upval), LocalPlayer (upval), u17 (upval), a15 (ref), sarhVehicleOf (upval), a16 (ref)
        -- upvalues: a3 (ref), TweenService (upval), RoPID (upval), a8 (val), a14 (val), Debris (upval)
        -- upvalues: sendShot (upval), collectProxyTargets (upval), a13 (val), u247 (upval), collectAPSSystems (upval)
        -- upvalues: collectIRCM (upval), u242 (upval), u249 (upval), u0 (upval), u64 (upval)
        -- upvalues: calculateIRCMEffect (upval), segmentRay (upval), segmentRay2 (upval), aou (upval)
        -- upvalues: getPosatTimeHybrid (upval), a6 (val), a17 (val), u20 (val), GetVelocityAtTimeATGM (upval)
        -- upvalues: getPosatTime (upval), GetVelocityAtTime (upval), findPerpendicularPoint (upval)
        -- upvalues: calcAngle3Pts (upval), a10 (ref), xplode (upval), HitCam (upval), checkAPS (upval)
        -- upvalues: GuiCreator (upval), serverBotIsEnemy (upval), Damage (upval), u248 (upval), playHitSound (upval)
        -- upvalues: encryptWithKey (upval), destroyERA (upval), RunService (upval), a9 (val)
        local Name_2, ReplicatorHE, Value_2, u3806, u4007, u4034, u624, u631, v1, v2, v3, v4, v5
        debug.profilebegin("module.Trajectory")

        local u2289 = false
        local u2324 = 0
        local u2359 = 0
        local u2394 = a2
        local ImpactSound = a11.ImpactSound
        local u2464 = nil
        local u2499 = nil
        local u2534 = false
        local u2569 = nil
        local u2604 = false
        local u2639 = nil
        local u2674 = {}
        local Projectiles = workspace.Projectiles
        local v6 = a1
        local VehiclesSim = workspace.VehiclesSim
        local Tagged = CollectionService:GetTagged("SmokeObj")
        u2674[1] = Projectiles
        u2674[2] = v6
        u2674[3] = VehiclesSim
        u2674[4] = unpack(Tagged)
        local u2709 = 0
        local u2744 = 0
        local u2779 = 0
        local u2814 = 0
        local u2849 = Ray.new(a4, a2)
        local u2919 = a4
        local u2954 = a4
        local u2989 = Vector3.new()
        local u3024 = false
        local u3059 = 0
        local u3094 = 0
        local u3129 = 0
        local u3164 = 0
        local Value = a11.Parent.Parent.DamageMult.Value
        local ATGMType = a11:FindFirstChild("ATGMType")
            and game.ReplicatedStorage.VehicleModuleScripts.ATGMTypes[a11.ATGMType.Value]
        local u3200 = makeShell(a2, a4, a5, a11.Name, a12, ATGMType)

        if u3200 then
            for k, v in pairs(a11:GetAttributes()) do
                if not TrajectoryShared.LOFT_ATTRS_TEMPLATE_ONLY[k] and u3200:GetAttribute(k) == nil then
                    u3200:SetAttribute(k, v)
                end
            end
        end

        local u3232 = nil
        local u3264 = nil
        local u3296 = nil

        if ATGMType then
            u3232 = ATGMType:GetAttribute("IRCCM")
            u3264 = ATGMType:GetAttribute("IgnoreSmoke")
            u3296 = ATGMType:GetAttribute("SeekerType") == "TV"
        end

        local u3195 = not u3200:FindFirstChild("Cable")
        local u3327 = 0
        local u3358 = 0
        local u3389 = 0
        local Time = SyncedPhysicsClock:GetTime()
        local u3451 = TrajectoryShared.simTickAt(Time)

        u3200:SetAttribute("GravLaunchAlt", a4.Y)

        local u3482 = 0
        local u3513 = 0
        local u3529 = a7
        local u3560 = 0
        local u3591 = nil
        local u3622 = nil
        local Value_4 = nil
        local Value_10 = nil
        local Value_3 = nil
        local ReplicatedStorage = game.ReplicatedStorage
        local Name = a11.Name
        local v7 = true

        if Name ~= "HE" then
            v7 = true

            if Name ~= "HESH" then
                v7 = true

                if Name ~= "APHE" then
                    v7 = true

                    if Name ~= "HEAT" then
                        v7 = Name == "ATGM"
                    end
                end
            end
        end

        local v8 = true

        if Name ~= "HE" then
            v8 = true

            if Name ~= "HESH" then
                v8 = true

                if Name ~= "HEAT" then
                    v8 = Name == "ATGM"
                end
            end
        end

        if not v7 then
            Value_2 = nil
        else
            Value_2 = a11.ExplosiveMult.Value

            if not Value_2 then
                Value_2 = nil
            end
        end

        if not v8 then
            ReplicatorHE = ReplicatedStorage.ReplicatorHit
        else
            ReplicatorHE = ReplicatedStorage.ReplicatorHE

            if not ReplicatorHE then
                ReplicatorHE = ReplicatedStorage.ReplicatorHit
            end
        end

        if Name == "HEAT" then
            u3806 = not u3200:GetAttribute("Kinetic")
        else
            u3806 = false

            if Name == "ATGM" then
                u3806 = not u3200:GetAttribute("Kinetic")
            end
        end

        local u3857 = nil
        local u3737 = tick()

        if not u3200:GetAttribute("uniqueid") then
            u3200:SetAttribute("uniqueid", (HttpService:GenerateGUID(false)))
        end

        local u3879 = u59

        if u3879 then
            u3879 = u59.begin(u3200, a1, a4, a2, u3737)
        end

        local u3900 = false
        local u3921 = 0
        local u3942 = nil

        if not LocalPlayer.Team then
            Name_2 = nil
        else
            Name_2 = LocalPlayer.Team.Name

            if not Name_2 then
                Name_2 = nil
            end
        end

        local u3979 = true

        if Name ~= "HE" then
            u3979 = true

            if Name ~= "HESH" then
                u3979 = true

                if Name ~= "APHE" then
                    u3979 = true

                    if Name ~= "HEAT" then
                        u3979 = Name == "ATGM"
                    end
                end
            end
        end

        if a11.Name == "ATGM" then
            u3200:SetAttribute("isatgm", true)

            if Name_2 then
                u3200:SetAttribute("ownerTeam", Name_2)
            end

            u3200:SetAttribute("InterceptHP", (tonumber(a5) or 0) * TrajectoryShared.INTERCEPT_HP_PER_MM)

            u17[u3200:GetAttribute("uniqueid")] = u3200
        end

        if a11.Name == "ATGM" then
            local LaunchVelocity = a11:FindFirstChild("LaunchVelocity")
            local ActivationTime = a11:FindFirstChild("ActivationTime")
            local detLaunch = TrajectoryShared.detLaunch
            local Attribute_2 = u3200:GetAttribute("uniqueid")
            local Value_5 = LaunchVelocity and LaunchVelocity.Value or 0
            local Value_6 = ActivationTime and ActivationTime.Value or 0

            detLaunch("owner", Attribute_2, a4, a2, u3529, Value_5, Value_6)
        end

        local v9 = shared.trackedTarget == a15
        local u3999 = u3200:GetAttribute("SeekerType") == "SARH"

        if not u3999 then
            u4007 = nil
        else
            u4007 = sarhVehicleOf(a15)

            if not u4007 then
                u4007 = nil
            end
        end

        local u4014 = false
        local v10 = a16 or CFrame.new()
        local Attribute = u3200:GetAttribute("AccelTime")

        if not Attribute then
            Attribute = math.sqrt(a3) / 8
        end

        local u4030 = {
            {name = "Flare", property = "Enabled", recursive = true},
            {name = "Fire", property = "Enabled"},
            {name = "Shock", property = "Enabled"},
            {name = "AmmoSparks", property = "Enabled"},
        }
        u4030[5] = {
            name = "PointLight",
            property = "Enabled",
            recursive = true,
            condition = function() -- Line: 1266
                return shared.GunfireLights.Value
            end,
        }
        u4030[6] = {name = "Smoke", property = "Enabled"}
        u4030[7] = {name = "RocketMotor", property = "Playing"}
        u4030[8] = {name = "BoostMotor", property = "Playing"}
        u4030[9] = {name = "Beam", property = "Enabled"}

        if not u3200:GetAttribute("PitchOver") then
            u4034 = nil
        else
            u4034 = {
                Flare = true,
                Fire = true,
                Shock = true,
                Smoke = true,
                RocketMotor = true,
                PointLight = true,
            }

            if not u4034 then
                u4034 = nil
            end
        end

        for i, i2 in ipairs(u4030) do
            v3 = u3200:FindFirstChild(i2.name, i2.recursive)

            if v3 then
                v5 = u4034 and u4034[i2.name]
                v4 = not v5

                if i2.condition then
                    v4 = v4 and i2.condition()
                end

                v3[i2.property] = v4
            end
        end

        local u438 = nil

        if u4034 then
            u438 = {}

            for i3, j in ipairs(u3200:GetDescendants()) do
                if j:IsA("Trail") then
                    if j.Enabled then
                        j.Enabled = false
                        table.insert(u438, j)
                    end
                elseif j:IsA("Beam") and j.Enabled then
                    j.Enabled = false
                    table.insert(u438, j)
                end
            end
        end

        if a11:FindFirstChild("ActivationTime") then
            local Value_7 = a11.ActivationTime.Value
            local LaunchVelocity_2 = a11:FindFirstChild("LaunchVelocity")
            _, v2 = TrajectoryShared.pitchOverEject(u3200, LaunchVelocity_2 and LaunchVelocity_2.Value or 0, Value_7, a2)
            v1 = v2

            local function burnoutFx() -- Line: 1317; upvalues: u3200 (val), u4030 (val), TweenService (upval)
                if u3200.Parent then
                    local v1, v2

                    for i, v in ipairs(u4030) do
                        local u26 = u3200:FindFirstChild(v.name, v.recursive)

                        if u26 then
                            if v.name == "RocketMotor" then
                                if not u26.Playing then
                                    u26[v.property] = false
                                else
                                    v1 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                    v2 = TweenService:Create(
                                        u26,
                                        v1,
                                        {Volume = 0}
                                    )

                                    v2:Play()

                                    v2.Completed:Connect(function() -- Line: 1327; upvalues: u26 (val)
                                        if u26.Parent then
                                            u26.Playing = false
                                        end
                                    end)
                                end
                            elseif v.name ~= "BoostMotor" or not u26.Playing then
                                u26[v.property] = false
                            else
                                v1 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                v2 = TweenService:Create(
                                    u26,
                                    v1,
                                    {Volume = 0}
                                )

                                v2:Play()

                                v2.Completed:Connect(function() -- Line: 1327; upvalues: u26 (val)
                                    if u26.Parent then
                                        u26.Playing = false
                                    end
                                end)
                            end
                        end
                    end

                    local MotorFx = u3200:FindFirstChild("MotorFx", true)

                    if MotorFx then
                        MotorFx.Enabled = false
                    end
                end
            end

            if not u4034 then
                task.delay(
                    v1,
                    function() -- Line: 1308; upvalues: u3200 (val)
                        if u3200.Parent then
                            local MotorFx = u3200:FindFirstChild("MotorFx", true)

                            if MotorFx then
                                MotorFx.Enabled = true
                            end
                        end
                    end
                )

                task.delay(v1 + Attribute, burnoutFx)
            else
                local u522 = false

                local function relight()
                    -- Line: 1348
                    -- upvalues: u522 (ref), u3200 (val), u4030 (val), u4034 (val), u438 (ref), Attribute (val)
                    -- upvalues: burnoutFx (val)
                    if not u522 and u3200.Parent then
                        local v1, v2
                        u522 = true

                        for i, v in ipairs(u4030) do
                            if u4034[v.name] then
                                v1 = u3200:FindFirstChild(v.name, v.recursive)

                                if v1 then
                                    v2 = true

                                    if v.condition then
                                        v2 = v.condition()
                                    end

                                    v1[v.property] = v2
                                end
                            end
                        end

                        if u438 then
                            for i2, i3 in ipairs(u438) do
                                if i3.Parent then
                                    i3.Enabled = true
                                end
                            end
                        end

                        if u3200.Parent then
                            local MotorFx = u3200:FindFirstChild("MotorFx", true)

                            if MotorFx then
                                MotorFx.Enabled = true
                            end
                        end

                        task.delay(Attribute, burnoutFx)
                    end
                end

                ;(u3200:GetAttributeChangedSignal("PO_DONE")):Connect(relight)

                local LaunchVelocity_3 = a11:FindFirstChild("LaunchVelocity")
                task.delay(v1 + TrajectoryShared.pitchOverHoldCap(u3200, LaunchVelocity_3 and LaunchVelocity_3.Value or 0), relight)
            end
        end

        if a11.Name == "ATGM" then
            Value_3 = a11.PID.Value
            u3591 = RoPID.new(Value_3.X, Value_3.Y, Value_3.Z)
            u3622 = RoPID.new(Value_3.X, Value_3.Y, Value_3.Z)
            Value_4 = a11.MaxRange.Value
            Value_10 = a11.PID.Value
        end

        if a11.Name == "HE" or a11.Name == "HESH" then
            u624 = if not u3200:GetAttribute("Kinetic") then a8 else 0
            u631 = require(game.ReplicatedStorage.VehicleModuleScripts.HitFXHE)
        elseif u3200:GetAttribute("Kinetic") then
            if a11.Name ~= "HEAT" then
                v1 = a8
                u624 = v1 * (not (a14 ~= "Main") and shared.multCannon or 1)
                u631 = require(game.ReplicatedStorage.VehicleModuleScripts.HitFX)
            else
                u624 = if not u3200:GetAttribute("Kinetic") then a8 else 0
                u631 = require(game.ReplicatedStorage.VehicleModuleScripts.HitFXHE)
            end
        elseif a11.Name == "ATGM" then
            u624 = if not u3200:GetAttribute("Kinetic") then a8 else 0
            u631 = require(game.ReplicatedStorage.VehicleModuleScripts.HitFXHE)
        elseif a11.Name ~= "HEAT" then
            v1 = a8
            u624 = v1 * (not (a14 ~= "Main") and shared.multCannon or 1)
            u631 = require(game.ReplicatedStorage.VehicleModuleScripts.HitFX)
        else
            u624 = if not u3200:GetAttribute("Kinetic") then a8 else 0
            u631 = require(game.ReplicatedStorage.VehicleModuleScripts.HitFXHE)
        end

        if workspace:GetAttribute("PenDebug") then
            local _print = print
            local format = string.format
            local Value_11 = a11.RicochetAngle.Value
            local v11 = tostring((u3200:GetAttribute("Kinetic")) or false)
            local v12 = tostring((a11:GetAttribute("Tandem")) or false)
            local v13 = tostring(not (a14 ~= "Main") and shared.multCannon or 1)
            local Attribute_5 = workspace:GetAttribute("shellspeedmult")

            _print(format("[PenDebug] LAUNCH %s | cal=%.0f | pen=%.1f (base %.0f) | cfgSpeed=%.0f | rico=%.0f | kinetic=%s | tandem=%s | multCannon=%s | speedMult=%s", Name, a5, u624, a8, a3, Value_11, v11, v12, v13, (tostring(Attribute_5))))
        end

        local u739 = {}

        local function createImpact(a1_2, a2, a3, a4, a5, a6, a7, a8, a9)
            -- Line: 1402
            -- upvalues: u631 (ref), a1 (upval), Debris (upval), sendShot (upval), a12 (upval), ReplicatorHE (val)
            -- upvalues: ImpactSound (val), Value_2 (val)
            debug.profilebegin("createImpact")

            local v1 = Instance.new("Attachment", workspace.Terrain)

            if a2 == Vector3.new(0, 0, 0) then
                a2 = Vector3.new(0, 1, 0)
            end

            v1.CFrame = CFrame.new(a1_2, a1_2 + a2)
            local v2 = math.abs((workspace.CurrentCamera.CFrame.Position - v1.CFrame.Position).Magnitude)
                / 3.57
            local v3 = v2 / 343

            u631.createImpactFX(v1, a3, a5, a4.Name)
            u631.createSound(v1, v3, v2, a3, a9, a4, a5)

            v3 = 0
            local v4 = {"HullStr", "TurretStr", "GunStr"}
            local v5 = nil
            local v6 = nil
            local v7, v8, v9, v10, v11, v12, v13, v14 = a1_2, a7, a3, a4, a5, a6, a8, a9

            for i, j in v4, v5, v6 do
                v2 = a1:FindFirstChild(j)
                v3 = v3 + (v2 and #v2.Value or 0)
            end

            v4 = v7.Magnitude * 5769 * v3 * v8 * v9
            Debris:AddItem(v1, math.max((math.clamp((v9 / 20) ^ 2 * 0.4, 0.2, 20))), (math.clamp(v9 / 20 * 0.4, 0.2, 20)))
            sendShot(a12, ReplicatorHE, v4, math.random(), v7, a2, v9, ImpactSound, v10, v11, v12.Unit, v8, v13, v10.RicochetAngle.Value, v10.Parent.Parent.Accuracy.Value, v10.Parent.Parent.DamageMult.Value, v10.Parent.Parent.ReloadTime.Value, Value_2, v12.Unit, v14)
            debug.profileend()
        end

        if v9 and a15 and shared.jammereffect and 0.2 < shared.jammereffect then
            local jammereffect = shared.jammereffect
            v2 = (a15.CFrame * v10).Position + Vector3.new(jammereffect * 100, 0, 0)
            a16 = a15.CFrame:ToObjectSpace((CFrame.new(v2)))
        end

        task.spawn(function()
            -- Line: 1429
            -- upvalues: a4 (upval), u3200 (val), a3 (upval), a11 (upval), collectProxyTargets (upval), a13 (upval)
            -- upvalues: a5 (upval), u247 (upval), collectAPSSystems (upval), u3232 (ref), collectIRCM (upval)
            -- upvalues: CollectionService (upval), u242 (upval), u249 (upval), u3560 (ref), TrajectoryShared (upval)
            -- upvalues: u0 (upval), u2639 (ref), a2 (upval), u3358 (ref), SyncedPhysicsClock (upval), u3451 (ref)
            -- upvalues: u3482 (ref), u64 (upval), u2394 (ref), u2779 (ref), u2814 (ref), u3129 (ref), u3389 (ref)
            -- upvalues: u3296 (ref), a15 (upval), calculateIRCMEffect (upval), a12 (upval), segmentRay (upval)
            -- upvalues: a16 (upval), u3264 (ref), segmentRay2 (upval), u3999 (val), u4007 (val), sarhVehicleOf (upval)
            -- upvalues: u4014 (ref), aou (upval), u3513 (ref), u2324 (ref), u2359 (ref), getPosatTimeHybrid (upval)
            -- upvalues: u3529 (val), a6 (upval), u3327 (ref), u3591 (ref), u3622 (ref), Value_3 (ref), a1 (upval)
            -- upvalues: a17 (upval), u20 (upval), u2289 (ref), a8 (upval), u624 (ref), u3164 (ref), u3094 (ref)
            -- upvalues: GetVelocityAtTimeATGM (upval), getPosatTime (upval), GetVelocityAtTime (upval), u2919 (ref)
            -- upvalues: u2849 (ref), u2674 (val), u3879 (val), u59 (upval), Name (val), findPerpendicularPoint (upval)
            -- upvalues: calcAngle3Pts (upval), a10 (upval), createImpact (val), xplode (upval), u2534 (ref)
            -- upvalues: u2569 (ref), HitCam (upval), u739 (ref), a14 (upval), u3737 (val), u3900 (ref), u3921 (ref)
            -- upvalues: u3942 (ref), Name_2 (val), u3979 (val), checkAPS (upval), GuiCreator (upval)
            -- upvalues: LocalPlayer (upval), serverBotIsEnemy (upval), u2499 (ref), u2989 (ref), u3024 (ref)
            -- upvalues: Damage (upval), Debris (upval), u248 (upval), u3195 (val), Value_4 (ref), u2709 (ref)
            -- upvalues: u2744 (ref), u2464 (ref), u2954 (ref), Value (val), playHitSound (upval)
            -- upvalues: encryptWithKey (upval), sendShot (upval), u2604 (ref), u3806 (val), u3857 (ref)
            -- upvalues: destroyERA (upval), u3059 (ref), RunService (upval)
            local u141, u167, v1, v2
            debug.profilebegin("createShell")

            local u149 = true
            local u199 = nil
            local u207 = nil
            local u215 = nil
            local u223 = nil
            local u238 = {}
            local _next = next
            local Children, Children_2 = game.Players:GetChildren()

            for k, v in _next, Children, Children_2 do
                u238[v.Name] = 0
            end

            local u156 = a4
            local u174 = a4
            local u191 = {}

            if not u3200:GetAttribute("Kinetic") then
                u167 = a3
            else
                u167 = a3 / 5

                if not u167 then
                    u167 = a3
                end
            end

            local u184 = a11:GetAttribute("ArmDistance") or 0
            local u179 = a11:GetAttribute("FuseRadius") or 0
            local u161 = {}
            local u228 = false

            if u179 > 0 then
                u191 = collectProxyTargets(a13)
            end

            if a5 >= 75 then
                local Descendants, Descendants_2, HullNode, ObjectValue, _next_2
                v2 = nil
                local v3 = nil

                for i, j in a13, v2, v3 do
                    if not j:GetAttribute("Dead") and not u247[j] and not j:FindFirstChild("zonky") then
                        _next_2 = next
                        Descendants, Descendants_2 = j:GetDescendants()

                        for k2, k3 in _next_2, Descendants, Descendants_2 do
                            if k3:IsA("Model") and k3.Name == "APS" then
                                ObjectValue = Instance.new("ObjectValue")
                                ObjectValue.Name = "zonky"
                                ObjectValue.Value = k3
                                ObjectValue.Parent = j
                            end
                        end

                        HullNode = j:FindFirstChild("HullNode")

                        if HullNode and HullNode:GetAttribute("waaa") == "happy" then
                            u247[j] = true
                        end
                    end
                end
            end

            v1, v2 = collectAPSSystems(a13, a5, 75)
            local u118 = v1
            local u119 = v2

            if a11.Name == "ATGM" and not u3232 then
                u161 = collectIRCM(a13, CollectionService)
            end

            local u128 = false
            local u129 = 0
            local u131 = RaycastParams.new()
            u131.IgnoreWater = true
            local CurrentCamera = workspace.CurrentCamera

            table.clear(u242)

            u249 = u249 + 1

            function u141(a1_2)
                -- Line: 1495
                -- upvalues: u3560 (upval), u149 (ref), u3200 (upval), TrajectoryShared (upval), u0 (upval), a5 (upval)
                -- upvalues: a11 (upval), u2639 (upval), a2 (upval), u3358 (upval), SyncedPhysicsClock (upval)
                -- upvalues: u3451 (upval), u3482 (upval), u129 (ref), u64 (upval), u2394 (upval), u156 (ref)
                -- upvalues: u2779 (upval), u2814 (upval), u3129 (upval), u3389 (upval), u3296 (upval), a15 (upval)
                -- upvalues: u3232 (upval), calculateIRCMEffect (upval), u249 (upval), u161 (ref), a12 (upval)
                -- upvalues: u242 (upval), segmentRay (upval), a16 (upval), u3264 (upval), segmentRay2 (upval)
                -- upvalues: CollectionService (upval), u3999 (upval), u4007 (upval), sarhVehicleOf (upval)
                -- upvalues: u4014 (upval), aou (upval), u3513 (upval), u167 (ref), u2324 (upval), u2359 (upval)
                -- upvalues: getPosatTimeHybrid (upval), a4 (upval), u3529 (upval), a3 (upval), a6 (upval)
                -- upvalues: u3327 (upval), u3591 (upval), u3622 (upval), Value_3 (upval), a1 (upval), a17 (upval)
                -- upvalues: u20 (upval), u2289 (upval), a8 (upval), u624 (upval), u3164 (upval), u3094 (upval)
                -- upvalues: GetVelocityAtTimeATGM (upval), getPosatTime (upval), GetVelocityAtTime (upval)
                -- upvalues: u2919 (upval), u2849 (upval), u131 (val), u2674 (upval), u3879 (upval), u59 (upval)
                -- upvalues: u174 (val), Name (upval), u179 (val), u184 (val), u191 (ref)
                -- upvalues: findPerpendicularPoint (upval), calcAngle3Pts (upval), a13 (upval), a10 (upval)
                -- upvalues: createImpact (upval), xplode (upval), u2534 (upval), u2569 (upval), u199 (ref), u207 (ref)
                -- upvalues: u215 (ref), u223 (ref), HitCam (upval), u739 (upval), a14 (upval), u3737 (upval)
                -- upvalues: u3900 (upval), u3921 (upval), u3942 (upval), Name_2 (upval), u3979 (upval), u228 (ref)
                -- upvalues: u118 (ref), u119 (ref), checkAPS (upval), GuiCreator (upval), LocalPlayer (upval)
                -- upvalues: serverBotIsEnemy (upval), u2499 (upval), u2989 (upval), u3024 (upval), Damage (upval)
                -- upvalues: Debris (upval), u248 (upval), u3195 (upval), Value_4 (upval), u2709 (upval), u2744 (upval)
                -- upvalues: u238 (val), u2464 (upval), u2954 (upval), Value (upval), playHitSound (upval)
                -- upvalues: encryptWithKey (upval), sendShot (upval), u2604 (upval), u3806 (upval), u3857 (upval)
                -- upvalues: destroyERA (upval), u128 (ref), u3059 (upval), u141 (ref)
                local APSPt, Attribute_11, Attribute_13, Attribute_2, Attribute_3, Attribute_4, Attribute_7,
                    Attribute_8, Attribute_9, Damage_2, Drones_2, HitCam_2, HitCam_3, Instance_2, Instance_3,
                    Magnitude, Magnitude_2, Magnitude_3, Magnitude_4, Magnitude_5, Name_3, Name_4, Normal, Position,
                    ReplicatorShellHit, ServerTimeNow, Unit, UserId, VP3, VP3_2, _next, _next_2, _next_3, _print_2,
                    applyMissileVisuals, azimuthDeg, elevationDeg, format, format_2, linePt, u1716, u2788, v1, v2, v3,
                    v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24,
                    v25, v26, v27, v28, v29, v30, v31
                local dispatch = 0

                while true do
                    if dispatch < 211 then
                        if dispatch < 89 then
                            if dispatch < 40 then
                                if dispatch < 20 then
                                    if dispatch < 10 then
                                        if dispatch < 5 then
                                            if dispatch < 2 then
                                                if dispatch < 1 then
                                                    debug.profilebegin("ShellHeartbeat")

                                                    u3560 = u3560 + a1_2
                                                    dispatch = if not u149 then 3 else 1
                                                else
                                                    dispatch = if not u3200:GetAttribute("Intercepted") then
                                                        3
                                                    else
                                                        2
                                                end
                                            elseif dispatch < 3 then
                                                TrajectoryShared.interceptPop(u3200, nil, u3200:GetAttribute("uniqueid"))
                                                u0.destroyShell(u3200, a5, a11.Name)
                                                u2639:Disconnect()

                                                u149 = false
                                                debug.profileend()

                                                return
                                            else
                                                dispatch = if dispatch < 4 then
                                                    if not u149 then 369 else 4
                                                else
                                                    if not a2 then 369 else 5
                                            end
                                        elseif dispatch < 7 then
                                            if dispatch < 6 then
                                                u3358 = u3358 + a1_2
                                                dispatch = if a11.Name ~= "ATGM" then 76 else 6
                                            else
                                                v2 = (TrajectoryShared.simTickAt(SyncedPhysicsClock:GetTime()))
                                                    - u3451
                                                    - u3482
                                                dispatch = if not (v2
                                                    < -TrajectoryShared.SIM_CLOCK_REBASE_TICKS) then
                                                    8
                                                else
                                                    7
                                            end
                                        elseif dispatch < 8 then
                                            u3451 = (TrajectoryShared.simTickAt(SyncedPhysicsClock:GetTime()))
                                                - u3482
                                            v2 = 0
                                            dispatch = 8
                                        elseif dispatch < 9 then
                                            dispatch = if not (u129 > 0) then 10 else 9
                                        else
                                            v2 = math.max(v2, 1)
                                            dispatch = 10
                                        end
                                    elseif dispatch < 15 then
                                        if dispatch < 12 then
                                            if dispatch < 11 then
                                                v13 = math.clamp(v2, 0, TrajectoryShared.SIM_MAX_STEPS_PER_FRAME)
                                                dispatch = if not (v13 <= 0) then 15 else 11
                                            else
                                                dispatch = if not (u3482 > 0) then 14 else 12
                                            end
                                        elseif dispatch < 13 then
                                            dispatch = if not u64[u3200] then 14 else 13
                                        else
                                            if not (dispatch < 14) then
                                                debug.profileend()
                                                return
                                            end

                                            applyMissileVisuals = TrajectoryShared.applyMissileVisuals
                                            v26 = u3200
                                            v27 = u2394
                                            v28 = u156
                                            v29 = u2779
                                            v30 = u2814
                                            v31 = u3129
                                            v3 = u3389
                                            v5 = u64[u3200]

                                            applyMissileVisuals(v26, v27, v28, v29, v30, v31, v3, u3200:GetAttribute("AccelTime") or 0, v5, a1_2)

                                            dispatch = 14
                                        end
                                    elseif dispatch < 17 then
                                        if dispatch < 16 then
                                            dispatch = if not u3296 then 19 else 16
                                        else
                                            v2 = tonumber((u3200:GetAttribute("SeekerArm"))) or 4
                                            dispatch = if not (u3389 <= v2) then 18 else 17
                                        end
                                    elseif dispatch < 18 then
                                        v23 = 1
                                        dispatch = 27
                                    elseif dispatch < 19 then
                                        v26 = a15
                                        v23 = TrajectoryShared.calculateTVLockQuality(u3200, v26)
                                        dispatch = 27
                                    else
                                        Attribute_2 = u3200:GetAttribute("SeekerType")
                                        dispatch = if Attribute_2 == "ARH" then 22 else 20
                                    end
                                elseif dispatch < 30 then
                                    if dispatch < 25 then
                                        if dispatch < 22 then
                                            dispatch = if dispatch < 21 then
                                                if Attribute_2 == "ARM" then 22 else 21
                                            else
                                                if Attribute_2 ~= "SARH" then 23 else 22
                                        elseif dispatch < 23 then
                                            v23 = 1
                                            dispatch = 27
                                        elseif dispatch < 24 then
                                            dispatch = if not u3232 then 25 else 24
                                        else
                                            v27 = 1
                                            dispatch = 26
                                        end
                                    elseif dispatch < 27 then
                                        if dispatch < 26 then
                                            v27 = calculateIRCMEffect(u3200.Position, a2, u249, u161, a12, u242)
                                            dispatch = 26
                                        else
                                            v23 = v27
                                            dispatch = 27
                                        end
                                    elseif dispatch < 28 then
                                        dispatch = if not a15 then 35 else 28
                                    elseif dispatch < 29 then
                                        v3 = a16
                                        v26 = segmentRay(
                                            u156,
                                            (a15.CFrame * v3).Position,
                                            {
                                                workspace.Vehicles,
                                                workspace.VehiclesSim,
                                                a15,
                                            },
                                            u3200:GetAttribute("IgnoreSmoke") or false
                                        )
                                        dispatch = if not v26 then 33 else 29
                                    else
                                        dispatch = if not v26:HasTag("SmokeObj") then 33 else 30
                                    end
                                elseif dispatch < 35 then
                                    dispatch = if dispatch < 32 then
                                        if dispatch < 31 then if not u3264 then 32 else 31 else 46
                                    else
                                        if dispatch < 33 then
                                            46
                                        else
                                            if dispatch < 34 then if not v26 then 46 else 34 else 46
                                elseif dispatch < 37 then
                                    if dispatch < 36 then
                                        dispatch = if u3200:GetAttribute("LaserGuided") then 37 else 36
                                    else
                                        v26 = segmentRay(
                                            u156,
                                            a12.Position,
                                            {workspace.Vehicles, workspace.VehiclesSim},
                                            u3200:GetAttribute("IgnoreSmoke") or false
                                        )
                                        dispatch = 39
                                    end
                                elseif dispatch < 38 then
                                    v26 = segmentRay2(u156, a12.Position + a12.CFrame.LookVector * 17850, CollectionService:GetTagged("SmokeObj"), u3200:GetAttribute("IgnoreSmoke") or false)
                                    dispatch = if v26 then 39 else 38
                                elseif dispatch < 39 then
                                    v26 = segmentRay2(u156, a12.Position, CollectionService:GetTagged("SmokeObj"), u3200:GetAttribute("IgnoreSmoke") or false)
                                    dispatch = 39
                                else
                                    dispatch = if not v26 then 44 else 40
                                end
                            elseif dispatch < 68 then
                                if dispatch < 50 then
                                    if dispatch < 45 then
                                        dispatch = if dispatch < 42 then
                                            if dispatch < 41 then
                                                if not v26:HasTag("SmokeObj") then 44 else 41
                                            else
                                                if not u3264 then 43 else 42
                                        else
                                            if dispatch < 43 then
                                                46
                                            else
                                                if dispatch < 44 then 46 else if not v26 then 46 else 45
                                    elseif dispatch < 47 then
                                        dispatch = if dispatch < 46 then 46 else if not u3999 then 57 else 47
                                    elseif dispatch < 48 then
                                        Attribute_3 = u3200:GetAttribute("GoneDumb")
                                        dispatch = if Attribute_3 then 52 else 48
                                    else
                                        dispatch = if dispatch < 49 then
                                            if not shared.isTracking then 51 else 49
                                        else
                                            if not u4007 then 51 else 50
                                    end
                                elseif dispatch < 55 then
                                    if dispatch < 52 then
                                        if dispatch < 51 then
                                            dispatch = if (sarhVehicleOf(shared.trackedTarget))
                                                == u4007 then
                                                52
                                            else
                                                51
                                        else
                                            u3200:SetAttribute("GoneDumb", true)

                                            Attribute_3 = true
                                            dispatch = 52
                                        end
                                    elseif dispatch < 53 then
                                        dispatch = if not Attribute_3 then 57 else 53
                                    elseif dispatch < 54 then
                                        a15 = nil
                                        dispatch = if u4014 then 57 else 54
                                    else
                                        u4014 = true
                                        Attribute_4 = u3200:GetAttribute("uniqueid")
                                        dispatch = if not aou then 57 else 55
                                    end
                                elseif dispatch < 57 then
                                    if dispatch < 56 then
                                        dispatch = if not Attribute_4 then 57 else 56
                                    else
                                        aou:FireServer(Attribute_4, nil, (CFrame.lookAt(u156, u156 + u2394)))

                                        dispatch = 57
                                    end
                                elseif dispatch < 66 then
                                    v31 = v13
                                    local dispatchExit = nil
                                    v1 = a1_2

                                    for j = 1, v31 do
                                        local dispatch2 = 58

                                        while true do
                                            if dispatch2 < 61 then
                                                if dispatch2 < 59 then
                                                    u3482 = u3482 + 1
                                                    u3389 = u3482 * TrajectoryShared.SIM_DT
                                                    u3358 = (u3482 - u3513) * TrajectoryShared.SIM_DT
                                                    v5, v6, v7, v8, v9, v10, v11 = getPosatTimeHybrid(a4, u3358, a2, u3529, a3, a6, u156, TrajectoryShared.SIM_DT, u3327, u3591, u3622, u3389, v26, u2779, u2814, Value_3, u2394, u3200, a11, a15, a16, v23, u2324, u2359, a1, a12, a17, u20)
                                                    u167 = v9
                                                    u2324 = v10
                                                    u2359 = v11
                                                    v28 = v6
                                                    v29 = v7
                                                    v30 = v8

                                                    if not v5 then
                                                        dispatchExit = 66
                                                        break
                                                    else
                                                        dispatch2 = 59
                                                    end
                                                elseif dispatch2 < 60 then
                                                    dispatch2 = if not v28 then 61 else 60
                                                else
                                                    u2779 = v28
                                                    dispatch2 = 61
                                                end
                                            elseif not (dispatch2 < 63) then
                                                if not (dispatch2 < 64) then
                                                    u2394 = v30
                                                    break
                                                end

                                                if not v30 then
                                                    break
                                                else
                                                    dispatch2 = 64
                                                end
                                            elseif dispatch2 < 62 then
                                                dispatch2 = if not v29 then 63 else 62
                                            else
                                                u2814 = v29
                                                dispatch2 = 63
                                            end
                                        end

                                        if dispatchExit then
                                            break
                                        end
                                    end

                                    if not dispatchExit then end

                                    dispatch = 66
                                else
                                    dispatch = if dispatch < 67 then
                                        if not u3200:GetAttribute("Kinetic") then 73 else 67
                                    else
                                        if u2289 then 72 else 68
                                end
                            elseif dispatch < 78 then
                                if dispatch < 73 then
                                    if dispatch < 70 then
                                        dispatch = if dispatch < 69 then
                                            if not u167 then 72 else 69
                                        else
                                            if not a3 then 72 else 70
                                    elseif dispatch < 71 then
                                        dispatch = if not a8 then 72 else 71
                                    elseif dispatch < 72 then
                                        v30 = math.clamp(u167 / a3, 0, 1)
                                        u624 = (math.clamp(v30 * v30, 0, 1)) * a8
                                        dispatch = 72
                                    else
                                        u624 = u624 - u3164
                                        dispatch = 73
                                    end
                                elseif dispatch < 75 then
                                    if not (dispatch < 74) then
                                        u2639:Disconnect()
                                        u0.destroyShell(u3200, a5, a11.Name)
                                        debug.profileend()

                                        return
                                    end

                                    dispatch = if u156 then 75 else 74
                                elseif dispatch < 76 then
                                    u3094 = GetVelocityAtTimeATGM(u3358, a2, u3529, a3, a6, u3389, u3200)
                                    dispatch = 77
                                elseif dispatch < 77 then
                                    u156 = getPosatTime(a4, u3358, a2, u3529, a3, a6)
                                    u3094 = GetVelocityAtTime(u3358, a2, u3529, a3, a6)
                                    v1 = a1_2
                                    dispatch = 77
                                else
                                    u3200.AssemblyLinearVelocity = u3094
                                    u2788 = (u156 - u2919).Unit * u3094.Magnitude * v1
                                    u2849 = Ray.new(u2919, u156 - u2919)
                                    u131.ExcludeInstances = u2674
                                    v13 = workspace:Raycast(u2849.Origin, u2849.Direction, u131)
                                    Instance_2 = v13
                                    dispatch = if not Instance_2 then 79 else 78
                                end
                            elseif dispatch < 83 then
                                if dispatch < 80 then
                                    if dispatch < 79 then
                                        Instance_2 = v13.Instance
                                        dispatch = 79
                                    else
                                        dispatch = if not v13 then 81 else 80
                                    end
                                elseif dispatch < 81 then
                                    Position = v13.Position
                                    dispatch = if Position then 82 else 81
                                elseif dispatch < 82 then
                                    Position = u2849.Origin + u2849.Direction
                                    dispatch = 82
                                else
                                    dispatch = if not v13 then 84 else 83
                                end
                            elseif dispatch < 86 then
                                if dispatch < 84 then
                                    Normal = v13.Normal
                                    dispatch = if Normal then 85 else 84
                                elseif dispatch < 85 then
                                    Normal = Vector3.new(0, 0, 0)
                                    dispatch = 85
                                else
                                    _G.lasthitpos = Position
                                    dispatch = if not u3879 then 87 else 86
                                end
                            elseif dispatch < 87 then
                                u59.step(u3879, Position)

                                dispatch = 87
                            else
                                dispatch = if dispatch < 88 then
                                    if not workspace:GetAttribute("HeliPenDebug") then 90 else 88
                                else
                                    if not Instance_2 then 90 else 89
                            end
                        elseif dispatch < 148 then
                            if dispatch < 109 then
                                if dispatch < 99 then
                                    if dispatch < 94 then
                                        if dispatch < 91 then
                                            if dispatch < 90 then
                                                print(("[HeliPenDebug] flight ray hit %s (group=%s, owner=%s) pen=%s"):format(Instance_2:GetFullName(), Instance_2.CollisionGroup, tostring((Instance_2:GetAttribute("Owner"))), (tostring(u624))))

                                                dispatch = 90
                                            else
                                                dispatch = if not Instance_2 then 94 else 91
                                            end
                                        elseif dispatch < 92 then
                                            dispatch = if not Instance_2:IsDescendantOf(workspace.Drones) then
                                                94
                                            else
                                                92
                                        elseif dispatch < 93 then
                                            dispatch = if Instance_2.Name ~= "Hitbox" then 94 else 93
                                        else
                                            game.ReplicatedStorage.dr:FireServer(Instance_2)

                                            dispatch = 94
                                        end
                                    elseif not (dispatch < 96) then
                                        dispatch = if dispatch < 97 then
                                            if a11.Name == "ATGM" then 105 else 97
                                        else
                                            if dispatch < 98 then
                                                if a11.Name ~= "HEAT" then 99 else 98
                                            else
                                                105
                                    elseif dispatch < 95 then
                                        u3327 = (Position - a4).Magnitude
                                        Magnitude_2 = (Position - u174).Magnitude
                                        dispatch = if a11.Name == "HE" then 105 else 95
                                    else
                                        dispatch = if a11.Name == "HESH" then 105 else 96
                                    end
                                elseif dispatch < 104 then
                                    if dispatch < 101 then
                                        if dispatch < 100 then
                                            v28 = a5 / 3
                                            dispatch = if a11.Name == "APFSDS" then 101 else 100
                                        else
                                            dispatch = if a11.Name ~= "APDS" then 102 else 101
                                        end
                                    elseif dispatch < 102 then
                                        v28 = 0
                                        dispatch = 102
                                    elseif dispatch < 103 then
                                        dispatch = if not (u624 < v28) then 104 else 103
                                    else
                                        v28 = 0
                                        dispatch = 104
                                    end
                                elseif dispatch < 106 then
                                    if dispatch < 105 then
                                        u624 = math.clamp(u624 - u624 * Magnitude_2 / (200 / v1 * a5), v28, 999999)
                                        dispatch = 105
                                    else
                                        dispatch = if not workspace:GetAttribute("PenDebug") then 113 else 106
                                    end
                                elseif dispatch < 107 then
                                    v13 = u3200:GetAttribute("penLastHit")
                                    dispatch = if not v13 then 108 else 107
                                elseif dispatch < 108 then
                                    v28 = 0.03 * a8 * 280.112 / a5 * (Position - v13).Magnitude
                                    dispatch = if v28 then 109 else 108
                                else
                                    v28 = 0
                                    dispatch = 109
                                end
                            elseif dispatch < 137 then
                                if dispatch < 114 then
                                    if dispatch < 111 then
                                        if dispatch < 110 then
                                            _print_2 = print
                                            format = string.format
                                            v31 = "[PenDebug] %s t=%.2f | pen=%.1f/%.0f | dist=%.1f | v=%.0f | aps=-%.1f | nextStandoff=%.0fmm | hit=%s"
                                            v3 = Name
                                            v4 = u3560
                                            v5 = tonumber(u624) or -1
                                            v6 = a8
                                            v7 = u3327
                                            Magnitude_3 = u3094.Magnitude
                                            v9 = u3164
                                            v10 = v28
                                            dispatch = if not Instance_2 then 111 else 110
                                        else
                                            Name_3 = Instance_2.Name
                                            dispatch = if Name_3 then 112 else 111
                                        end
                                    elseif dispatch < 112 then
                                        Name_3 = "-"
                                        dispatch = 112
                                    elseif dispatch < 113 then
                                        _print_2(format(v31, v3, v4, v5, v6, v7, Magnitude_3, v9, v10, Name_3))

                                        dispatch = 113
                                    else
                                        Magnitude_4 = (Position - u2919).Magnitude
                                        dispatch = if not (u179 > 0) then 134 else 114
                                    end
                                elseif not (dispatch < 134) then
                                    dispatch = if dispatch < 135 then
                                        if a10 then 156 else 135
                                    else
                                        if dispatch < 136 then
                                            if u3900 then 156 else 136
                                        else
                                            if Instance_2 then 156 else 137
                                elseif dispatch < 115 then
                                    v29 = u3327
                                    dispatch = if not (u184 * 3.57 < v29) then 134 else 115
                                else
                                    _next = next
                                    v30 = u191
                                    v31 = nil
                                    local dispatchExit2 = nil

                                    for k3, k4 in _next, v30, v31 do
                                        local dispatch3 = 116

                                        while true do
                                            if dispatch3 < 124 then
                                                if dispatch3 < 120 then
                                                    if dispatch3 < 118 then
                                                        if dispatch3 < 117 then
                                                            v28 = findPerpendicularPoint(u2919, u156, k4.WorldPosition)

                                                            if not ((v28 - k4.WorldPosition).Magnitude
                                                                < u179 * 3.57 * 2) then
                                                                break
                                                            else
                                                                dispatch3 = 117
                                                            end
                                                        else
                                                            v5 = calcAngle3Pts(u2919, u156, k4.WorldPosition)

                                                            if Instance_2 then
                                                                break
                                                            else
                                                                dispatch3 = 118
                                                            end
                                                        end
                                                    elseif dispatch3 < 119 then
                                                        if not (v5 >= 1.5707963267948966) then
                                                            break
                                                        else
                                                            dispatch3 = 119
                                                        end
                                                    elseif not ((v28 - k4.WorldPosition).Magnitude
                                                        < u179 * 3.57) then
                                                        break
                                                    else
                                                        dispatch3 = 120
                                                    end
                                                elseif dispatch3 < 122 then
                                                    if dispatch3 < 121 then
                                                        Drones_2 = workspace.Drones
                                                        v6 = k4:IsDescendantOf(Drones_2)
                                                        v7 = nil
                                                        dispatch3 = if a11:GetAttribute("TopAttack") ~= true then
                                                            125
                                                        else
                                                            121
                                                    else
                                                        dispatch3 = if v6 then 125 else 122
                                                    end
                                                elseif dispatch3 < 123 then
                                                    v8 = Ray.new(v28, (Vector3.new(0, -u179 * 3.57, 0)))
                                                    v9 = table.clone(a13)

                                                    table.insert(v9, workspace.Drones)

                                                    v10 = RaycastParams.new()
                                                    v10.IncludeInstances = v9
                                                    v9 = workspace:Raycast(v8.Origin, v8.Direction, v10)
                                                    Instance_3 = v9
                                                    dispatch3 = if not Instance_3 then 124 else 123
                                                else
                                                    Instance_3 = v9.Instance
                                                    dispatch3 = 124
                                                end
                                            elseif dispatch3 < 128 then
                                                if dispatch3 < 126 then
                                                    if dispatch3 < 125 then
                                                        v7 = Instance_3
                                                        dispatch3 = 125
                                                    else
                                                        dispatch3 = if v6 then 128 else 126
                                                    end
                                                elseif dispatch3 < 127 then
                                                    dispatch3 = if a11:GetAttribute("TopAttack") ~= true then
                                                        128
                                                    else
                                                        127
                                                elseif not v7 then
                                                    break
                                                else
                                                    dispatch3 = 128
                                                end
                                            elseif dispatch3 < 130 then
                                                if not (dispatch3 < 129) then
                                                    dispatch3 = if not v6 then 132 else 130
                                                elseif a10 then
                                                    break
                                                else
                                                    dispatch3 = 129
                                                end
                                            elseif dispatch3 < 131 then
                                                dispatch3 = if not k4.Parent.Parent:FindFirstChild("Collision") then
                                                    132
                                                else
                                                    131
                                            else
                                                if not (dispatch3 < 132) then
                                                    createImpact(v28, Vector3.new(0, 1, 0), a5, a11, Instance_2, u2788, a3, a6, "Normal")

                                                    a10 = xplode(u2534, v28, u2569, Vector3.new(0, -1, 0), u199, u207, u215, u223, Instance_2, HitCam, a5, u2674, u2788, u739, a10, false, a11, a14, a12, u3200, u3737)
                                                    u0.destroyShell(u3200, a5, a11.Name)
                                                    u2639:Disconnect()

                                                    u149 = false
                                                    dispatchExit2 = 134
                                                    break
                                                end

                                                game.ReplicatedStorage.dr:FireServer(k4.Parent.Parent.Collision.Hitbox)

                                                dispatch3 = 132
                                            end
                                        end

                                        if dispatchExit2 then
                                            break
                                        end
                                    end

                                    if not dispatchExit2 then end

                                    dispatch = 134
                                end
                            elseif dispatch < 142 then
                                if dispatch < 139 then
                                    if dispatch < 138 then
                                        v29 = os.clock()
                                        dispatch = if not (0.25 < v29 - u3921) then 139 else 138
                                    else
                                        u3921 = v29
                                        u3942 = TrajectoryShared.collectMissileTargets(Name_2)
                                        dispatch = 139
                                    end
                                elseif dispatch < 140 then
                                    dispatch = if not u3942 then 156 else 140
                                elseif dispatch < 141 then
                                    dispatch = if not (#u3942 > 0) then 156 else 141
                                else
                                    v30, v31, v3 = TrajectoryShared.checkIntercept(u2919, Position, u3942, u179, u3200)
                                    dispatch = if not v30 then 156 else 142
                                end
                            elseif dispatch < 145 then
                                if dispatch < 143 then
                                    u3900 = true
                                    dispatch = if not v3 then 144 else 143
                                elseif dispatch < 144 then
                                    v29 = v3:GetAttribute("InterceptHP")
                                    dispatch = if v29 then 145 else 144
                                else
                                    v29 = 0
                                    dispatch = 145
                                end
                            elseif dispatch < 146 then
                                v4 = v29
                                    - (tonumber(a5) or 10) * TrajectoryShared.INTERCEPT_DMG_PER_MM
                                v29 = game.ReplicatedStorage:FindFirstChild("atgm_i")
                                dispatch = if not v29 then 147 else 146
                            elseif dispatch < 147 then
                                v29:FireServer(v30, v31, a5)

                                dispatch = 147
                            else
                                dispatch = if not (v4 <= 0) then 151 else 148
                            end
                        elseif dispatch < 190 then
                            if dispatch < 180 then
                                if dispatch < 153 then
                                    if dispatch < 150 then
                                        if dispatch < 149 then
                                            TrajectoryShared.interceptPop(v3, v31, v30)

                                            dispatch = if not v3 then 154 else 149
                                        else
                                            dispatch = if not v3.Parent then 154 else 150
                                        end
                                    elseif dispatch < 151 then
                                        v3:Destroy()

                                        dispatch = 154
                                    elseif dispatch < 152 then
                                        dispatch = if not v3 then 153 else 152
                                    else
                                        v3:SetAttribute("InterceptHP", v4)

                                        dispatch = 153
                                    end
                                elseif dispatch < 155 then
                                    if dispatch < 154 then
                                        TrajectoryShared.interceptHitSpark(v3)

                                        dispatch = 154
                                    else
                                        dispatch = if not u3979 then 156 else 155
                                    end
                                elseif dispatch < 156 then
                                    createImpact(v31, Vector3.new(0, 1, 0), a5, a11, Instance_2, u2788, a3, a6, "Normal")

                                    a10 = xplode(u2534, v31, u2569, Vector3.new(0, -1, 0), u199, u207, u215, u223, Instance_2, HitCam, a5, u2674, u2788, u739, a10, false, a11, a14, a12, u3200, u3737)
                                    u0.destroyShell(u3200, a5, a11.Name)
                                    u2639:Disconnect()

                                    u149 = false
                                    dispatch = 156
                                elseif dispatch < 157 then
                                    dispatch = if u228 then 180 else 157
                                else
                                    _next_2 = next
                                    v30 = u118
                                    v31 = nil
                                    local dispatchExit3 = nil

                                    for k5, n in _next_2, v30, v31 do
                                        local dispatch4 = 158

                                        while true do
                                            if dispatch4 < 168 then
                                                if dispatch4 < 163 then
                                                    if dispatch4 < 160 then
                                                        if dispatch4 < 159 then
                                                            v5 = u119[k5]
                                                            v6 = math.max(1, (n:GetAttribute("DegradationFactor")) or 1)
                                                            v7, v8 = checkAPS(n, u3560, a5, 75, u156, a3, u2788, v5, a12.Position, u3200, a11, u179, u2849)

                                                            if not v7 then
                                                                break
                                                            else
                                                                dispatch4 = 159
                                                            end
                                                        else
                                                            linePt = v8.linePt
                                                            azimuthDeg = v8.azimuthDeg
                                                            elevationDeg = v8.elevationDeg
                                                            dispatch4 = if not n:GetAttribute("CurrentHzAngle") then
                                                                161
                                                            else
                                                                160
                                                        end
                                                    elseif dispatch4 < 161 then
                                                        n:SetAttribute("CurrentHzAngle", azimuthDeg)
                                                        n:SetAttribute("CurrentVtAngle", elevationDeg)

                                                        dispatch4 = 161
                                                    elseif dispatch4 < 162 then
                                                        v12 = u624
                                                        dispatch4 = if a10 then 163 else 162
                                                    else
                                                        dispatch4 = if a11.Name == "HE" then 167 else 163
                                                    end
                                                elseif dispatch4 < 165 then
                                                    dispatch4 = if dispatch4 < 164 then
                                                        if a11.Name == "HESH" then 167 else 164
                                                    else
                                                        if u3200:GetAttribute("Kinetic") then 166 else 165
                                                elseif dispatch4 < 166 then
                                                    dispatch4 = if a11.Name == "ATGM" then 167 else 166
                                                elseif dispatch4 < 167 then
                                                    dispatch4 = if a11.Name ~= "HEAT" then 168 else 167
                                                else
                                                    createImpact(linePt, Vector3.new(0, 1, 0), a5, a11, Instance_2, u2788, a3, a6, "Normal")

                                                    a10 = xplode(u2534, linePt, u2569, Vector3.new(0, -1, 0), u199, u207, u215, u223, Instance_2, HitCam, a5, u2674, u2788, u739, a10, false, a11, a14, a12, u3200, u3737)
                                                    u0.destroyShell(u3200, a5, a11.Name)
                                                    u2639:Disconnect()

                                                    u149 = false
                                                    dispatch4 = 175
                                                end
                                            elseif dispatch4 < 173 then
                                                if dispatch4 < 170 then
                                                    dispatch4 = if dispatch4 < 169 then
                                                        if a11.Name == "AP" then 170 else 169
                                                    else
                                                        if a11.Name ~= "APDS" then 171 else 170
                                                elseif dispatch4 < 171 then
                                                    u624 = math.clamp(a5 / 80 * u624, 0, u624)
                                                        / v6
                                                    dispatch4 = 175
                                                else
                                                    dispatch4 = if dispatch4 < 172 then
                                                        if a11.Name == "APFSDS" then 173 else 172
                                                    else
                                                        if not u3200:GetAttribute("Kinetic") then 174 else 173
                                                end
                                            elseif dispatch4 < 176 then
                                                if dispatch4 < 174 then
                                                    u624 = math.clamp(a5 / (a5 + 20) * u624, 0, u624)
                                                        / v6
                                                    dispatch4 = 175
                                                elseif dispatch4 < 175 then
                                                    u624 = math.clamp(a5 / 110 * u624, 0, u624)
                                                        / v6
                                                    dispatch4 = 175
                                                else
                                                    u3164 = v12 - u624
                                                    u228 = true
                                                    ServerTimeNow = workspace:GetServerTimeNow()

                                                    n:SetAttribute("LastFiredTime", ServerTimeNow)

                                                    v17 = math.clamp(n:GetAttribute("Charges") - 1, 0, (1 / 0))
                                                    n:SetAttribute("Charges", v17)

                                                    APSPt = n:FindFirstChild("APSPt", true)

                                                    if not APSPt then
                                                        dispatchExit3 = 180
                                                        break
                                                    else
                                                        dispatch4 = 176
                                                    end
                                                end
                                            elseif dispatch4 < 177 then
                                                Attribute_7 = v5.HullNode:GetAttribute("Server")
                                                dispatch4 = if Attribute_7 then 178 else 177
                                            else
                                                if not (dispatch4 < 178) then
                                                    game.ReplicatedStorage.mongus:FireServer(Attribute_7, n, APSPt, v5, azimuthDeg, elevationDeg, linePt)
                                                    GuiCreator.createAPSBlock(LocalPlayer.PlayerGui)

                                                    dispatchExit3 = 180
                                                    break
                                                end

                                                Attribute_7 = game.Players[v5.HullNode:GetAttribute("Owner")].UserId
                                                    * 5769
                                                    * (#v5.HullStr.Value
                                                        + #v5.TurretStr.Value
                                                        + #v5.GunStr.Value)
                                                dispatch4 = 178
                                            end
                                        end

                                        if dispatchExit3 then
                                            break
                                        end
                                    end

                                    if not dispatchExit3 then end

                                    dispatch = 180
                                end
                            elseif dispatch < 185 then
                                if dispatch < 182 then
                                    if dispatch < 181 then
                                        dispatch = if not u2534 then 190 else 181
                                    else
                                        Magnitude_5 = (Position - u2569).Magnitude
                                        dispatch = if not (a11.FuseDelay.Value / 0.280112
                                            < Magnitude_5) then
                                            190
                                        else
                                            182
                                    end
                                elseif dispatch < 183 then
                                    createImpact(Position, Normal, a5, a11, Instance_2, u2788, a3, a6, "Normal")

                                    dispatch = if a10 then 184 else 183
                                else
                                    dispatch = if dispatch < 184 then
                                        if a11.Name == "APHE" then 188 else 184
                                    else
                                        if a11.Name == "HE" then 188 else 185
                                end
                            elseif dispatch < 187 then
                                dispatch = if dispatch < 186 then
                                    if a11.Name == "HESH" then 188 else 186
                                else
                                    if a11.Name == "HEAT" then 188 else 187
                            elseif dispatch < 188 then
                                dispatch = if a11.Name ~= "ATGM" then 189 else 188
                            elseif dispatch < 189 then
                                a10 = xplode(u2534, Position, u2569, Normal, u199, u207, u215, u223, Instance_2, HitCam, a5, u2674, u2788, u739, a10, true, a11, a14, a12, u3200, u3737)
                                dispatch = 189
                            else
                                u2639:Disconnect()

                                u149 = false
                                u0.destroyShell(u3200, a5, a11.Name)

                                dispatch = 190
                            end
                        elseif dispatch < 200 then
                            if dispatch < 195 then
                                if dispatch < 192 then
                                    dispatch = if dispatch < 191 then
                                        if not Instance_2 then 226 else 191
                                    else
                                        if not u149 then 226 else 192
                                elseif dispatch < 193 then
                                    Attribute_8 = Instance_2:GetAttribute("Owner")
                                    v31 = a11
                                    dispatch = if typeof(v31) == "Instance" then 194 else 193
                                elseif dispatch < 194 then
                                    v30 = false
                                    dispatch = 197
                                else
                                    dispatch = if not v31:GetAttribute("Hyperlaser") then 196 else 195
                                end
                            elseif dispatch < 197 then
                                v30 = dispatch < 196
                                dispatch = 197
                            elseif dispatch < 198 then
                                dispatch = if not v30 then 201 else 198
                            elseif dispatch < 199 then
                                dispatch = if Attribute_8 ~= LocalPlayer.Name then 200 else 199
                            else
                                v30 = false
                                dispatch = 201
                            end
                        elseif dispatch < 205 then
                            if not (dispatch < 202) then
                                dispatch = if dispatch < 203 then
                                    if v30 then 207 else 203
                                else
                                    if dispatch < 204 then
                                        if serverBotIsEnemy(Instance_2) then 207 else 204
                                    else
                                        if Instance_2:GetAttribute("Server") then 224 else 205
                            elseif dispatch < 201 then
                                v30 = true
                                dispatch = 201
                            else
                                dispatch = if not Attribute_8 then 224 else 202
                            end
                        elseif dispatch < 208 then
                            dispatch = if dispatch < 206 then
                                if not game.Players:FindFirstChild(Attribute_8) then 224 else 206
                            else
                                if dispatch < 207 then
                                    if game.Players:FindFirstChild(Attribute_8).Team
                                        == LocalPlayer.Team then
                                        224
                                    else
                                        207
                                else
                                    if u2289 then 209 else 208
                        elseif dispatch < 209 then
                            u2289 = true
                            v31 = "Chassis" .. Attribute_8

                            debug.profilebegin("cloneVehicleToSim")
                            HitCam.acquireSim(HitCam.findLiveChassis(v31, Instance_2))
                            debug.profileend()

                            shared.lasthit = tick()
                            dispatch = 209
                        elseif dispatch < 210 then
                            dispatch = if not u3879 then 211 else 210
                        else
                            u59.contact(u3879, Instance_2, Position, u2788)

                            dispatch = 211
                        end
                    elseif dispatch < 298 then
                        if dispatch < 252 then
                            if dispatch < 231 then
                                if dispatch < 221 then
                                    if dispatch < 216 then
                                        if dispatch < 213 then
                                            if dispatch < 212 then
                                                v31, v3, v4, v5 = HitCam.HitCam(Instance_2, Position)
                                                u199 = v31
                                                u207 = v3
                                                u215 = v4
                                                u223 = v5
                                                v31 = workspace.Vehicles:FindFirstChild("Chassis" .. Attribute_8)
                                                dispatch = if not v31 then 215 else 212
                                            else
                                                dispatch = if not v31:FindFirstChild("HullNode") then
                                                    215
                                                else
                                                    213
                                            end
                                        elseif dispatch < 214 then
                                            dispatch = if v31.HullNode:GetAttribute("waaa") ~= "grrr" then
                                                216
                                            else
                                                214
                                        else
                                            if dispatch < 215 then
                                                createImpact(Position, Normal, a5, a11, Instance_2, u2788, a3, a6, "Normal")
                                                GuiCreator.createSpawnProtecBlock(LocalPlayer.PlayerGui)
                                            else
                                                createImpact(Position, Normal, a5, a11, Instance_2, u2788, a3, a6, "Normal")
                                            end

                                            u149 = false
                                            u2639:Disconnect()
                                            u0.destroyShell(u3200, a5, a11.Name)

                                            dispatch = 216
                                        end
                                    elseif dispatch < 218 then
                                        if dispatch < 217 then
                                            dispatch = if not u2499 then 226 else 217
                                        else
                                            HitCam_2 = LocalPlayer.PlayerGui:FindFirstChild("HitCam")
                                            VP3 = HitCam_2
                                            dispatch = if not VP3 then 219 else 218
                                        end
                                    elseif dispatch < 219 then
                                        VP3 = HitCam_2:FindFirstChild("VP3")
                                        dispatch = 219
                                    elseif dispatch < 220 then
                                        dispatch = if not VP3 then 226 else 220
                                    else
                                        Magnitude = (Position - u2989).Magnitude
                                        u1716 = BrickColor.new(1, 0, 0)
                                        dispatch = if not u3024 then 223 else 221
                                    end
                                elseif dispatch < 226 then
                                    if dispatch < 223 then
                                        if dispatch < 222 then
                                            u1716 = BrickColor.new("Magenta")
                                            v5 = Damage.ricoVisByShot[u3737]
                                            dispatch = if not v5 then 223 else 222
                                        else
                                            v5:Destroy()

                                            Damage.ricoVisByShot[u3737] = nil
                                            dispatch = 223
                                        end
                                    elseif dispatch < 224 then
                                        task.spawn(function()
                                            -- Line: 1875
                                            -- upvalues: Damage (upval), u2989 (upval), a2 (upval), Magnitude (val)
                                            -- upvalues: a5 (upval), u1716 (ref), Instance_2 (val), Debris (upval)
                                            -- upvalues: VP3 (val), u3737 (upval), u248 (upval)
                                            Damage.createShrapVis(u2989, a2, Magnitude, a5, u1716, Instance_2, workspace.VehiclesSim["Chassis" .. Instance_2:GetAttribute("Owner")], Debris, VP3, false, u3737)

                                            u248 = u248 + 1
                                        end)

                                        dispatch = 226
                                    elseif dispatch < 225 then
                                        dispatch = if Instance_2.Name ~= "Terrain" then 226 else 225
                                    else
                                        u149 = false
                                        u2639:Disconnect()

                                        task.spawn(function()
                                            -- Line: 1885
                                            -- upvalues: createImpact (upval), Position (val), Normal (val), a5 (upval)
                                            -- upvalues: a11 (upval), Instance_2 (val), u2788 (val), a3 (upval)
                                            -- upvalues: a6 (upval), a10 (upval), xplode (upval), u2534 (upval)
                                            -- upvalues: u2569 (upval), u199 (upval), u207 (upval), u215 (upval)
                                            -- upvalues: u223 (upval), HitCam (upval), u2674 (upval), u739 (upval)
                                            -- upvalues: a14 (upval), a12 (upval), u3200 (upval), u3737 (upval)
                                            -- upvalues: u0 (upval)
                                            createImpact(Position, Normal, a5, a11, Instance_2, u2788, a3, a6, "Terrain")

                                            if a10 then
                                                if a11.Name == "HE"
                                                    or a11.Name == "HESH"
                                                    or a11.Name == "HEAT"
                                                    or a11.Name == "ATGM" then
                                                    a10 = xplode(u2534, Position, u2569, Normal, u199, u207, u215, u223, Instance_2, HitCam, a5, u2674, u2788, u739, a10, false, a11, a14, a12, u3200, u3737)
                                                end
                                            elseif a11.Name == "APHE"
                                                or a11.Name == "HE"
                                                or a11.Name == "HESH"
                                                or a11.Name == "HEAT"
                                                or a11.Name == "ATGM" then
                                                a10 = xplode(u2534, Position, u2569, Normal, u199, u207, u215, u223, Instance_2, HitCam, a5, u2674, u2788, u739, a10, false, a11, a14, a12, u3200, u3737)
                                            end

                                            u0.destroyShell(u3200, a5, a11.Name)
                                        end)

                                        dispatch = 226
                                    end
                                elseif dispatch < 228 then
                                    dispatch = if dispatch < 227 then
                                        if not u149 then 369 else 227
                                    else
                                        if not Instance_2 then 229 else 228
                                elseif dispatch < 229 then
                                    table.insert(u2674, Instance_2)

                                    dispatch = 229
                                elseif dispatch < 230 then
                                    dispatch = if not u3195 then 231 else 230
                                else
                                    u3129 = u3129 + v1 * 2 * 3.141592653589793 * 3 * (a3 / 5000)
                                    dispatch = 231
                                end
                            elseif dispatch < 241 then
                                if dispatch < 236 then
                                    if dispatch < 233 then
                                        if dispatch < 232 then
                                            dispatch = if a11.Name ~= "ATGM" then 235 else 232
                                        else
                                            v29 = u64[u3200]
                                            dispatch = if v29 then 234 else 233
                                        end
                                    elseif dispatch < 234 then
                                        v29 = {}
                                        u64[u3200] = v29
                                        dispatch = 234
                                    else
                                        if dispatch < 235 then
                                            TrajectoryShared.applyMissileVisuals(u3200, u2394, u156, u2779, u2814, u3129, u3389, u3200:GetAttribute("AccelTime") or 0, v29, v1)
                                        else
                                            u3200.CFrame = (CFrame.new(u156, u156 + u2849.Direction))
                                                * CFrame.Angles(0, 0, u3129)
                                        end

                                        dispatch = 236
                                    end
                                elseif dispatch < 238 then
                                    if dispatch < 237 then
                                        u2919 = u156
                                        v29 = u3327
                                        dispatch = if not ((Value_4 or 8) * 3570 < v29) then 238 else 237
                                    else
                                        u0.destroyShell(u3200, a5, a11.Name)
                                        u2639:Disconnect()

                                        dispatch = 368
                                    end
                                elseif dispatch < 239 then
                                    dispatch = if not Instance_2 then 368 else 239
                                elseif dispatch < 240 then
                                    u2709 = u2709 + 1
                                    Attribute_9 = Instance_2:GetAttribute("Owner")
                                    dispatch = if not Attribute_9 then 308 else 240
                                else
                                    u2744 = u2744 + 1
                                    v31 = a11
                                    dispatch = if typeof(v31) == "Instance" then 242 else 241
                                end
                            elseif dispatch < 246 then
                                if dispatch < 243 then
                                    if dispatch < 242 then
                                        v30 = false
                                        dispatch = 245
                                    else
                                        dispatch = if not v31:GetAttribute("Hyperlaser") then 244 else 243
                                    end
                                elseif dispatch < 244 then
                                    v30 = true
                                    dispatch = 245
                                elseif dispatch < 245 then
                                    v30 = false
                                    dispatch = 245
                                else
                                    dispatch = if not v30 then 249 else 246
                                end
                            elseif not (dispatch < 249) then
                                dispatch = if dispatch < 250 then
                                    if not u215 then 253 else 250
                                else
                                    if dispatch < 251 then
                                        if not u215[1] then 253 else 251
                                    else
                                        if v30 then 256 else 252
                            elseif dispatch < 247 then
                                dispatch = if Attribute_9 ~= LocalPlayer.Name then 248 else 247
                            else
                                v30 = not (dispatch < 248)
                                dispatch = 249
                            end
                        elseif dispatch < 275 then
                            if dispatch < 262 then
                                if dispatch < 257 then
                                    if dispatch < 254 then
                                        dispatch = if dispatch < 253 then
                                            if serverBotIsEnemy(Instance_2) then 256 else 253
                                        else
                                            if Instance_2:GetAttribute("Server") then 307 else 254
                                    elseif dispatch < 255 then
                                        dispatch = if not (game:GetService("Players")):FindFirstChild(Attribute_9) then
                                            307
                                        else
                                            255
                                    elseif dispatch < 256 then
                                        dispatch = if (game:GetService("Players")):FindFirstChild(Attribute_9).Team
                                            == LocalPlayer.Team then
                                            307
                                        else
                                            256
                                    else
                                        v31 = workspace.VehiclesSim:FindFirstChild("Chassis" .. (u215[1]:GetAttribute("Owner")))
                                        dispatch = if not v31 then 308 else 257
                                    end
                                elseif dispatch < 259 then
                                    if dispatch < 258 then
                                        dispatch = if u238[Attribute_9] then 259 else 258
                                    else
                                        u238[Attribute_9] = 0
                                        dispatch = 259
                                    end
                                elseif dispatch < 260 then
                                    u238[Attribute_9] = u238[Attribute_9] + 1
                                    game.Players:SetAttribute("CombatState", 16)

                                    dispatch = if u238[Attribute_9] ~= 1 then 265 else 260
                                elseif dispatch < 261 then
                                    dispatch = if u2499 then 265 else 261
                                else
                                    u2499 = u2788.Unit
                                    u2464 = Position
                                    HitCam_3 = LocalPlayer.PlayerGui:FindFirstChild("HitCam")
                                    VP3_2 = HitCam_3
                                    dispatch = if not VP3_2 then 263 else 262
                                end
                            elseif dispatch < 267 then
                                if dispatch < 264 then
                                    if dispatch < 263 then
                                        VP3_2 = HitCam_3:FindFirstChild("VP3")
                                        dispatch = 263
                                    else
                                        dispatch = if not VP3_2 then 265 else 264
                                    end
                                elseif dispatch < 265 then
                                    Damage.createShrapVis(u2464 - u2499 * 10, u2499, 10, a5, BrickColor.new(0, 1, 0), Instance_2, v31, Debris, VP3_2, false, u3737)

                                    dispatch = 265
                                elseif dispatch < 266 then
                                    v3 = table.find(u2674, workspace.VehiclesSim)
                                    dispatch = if not v3 then 267 else 266
                                else
                                    table.remove(u2674, v3)

                                    dispatch = 267
                                end
                            elseif dispatch < 272 then
                                if dispatch < 271 then
                                    table.insert(u2674, u223[(table.find(u215, Instance_2))])

                                    v3 = HitCam.findLiveChassis("Chassis" .. tostring(Attribute_9), Instance_2)
                                    local dispatchExit4 = nil

                                    for i2, m in ipairs(HitCam.simPartsByRef(v3, Instance_2:GetAttribute("PartRef"))) do
                                        local dispatch5 = 268

                                        while true do
                                            if not (dispatch5 < 269) then
                                                table.insert(u2674, m)
                                                break
                                            end

                                            if not m.Parent then
                                                break
                                            else
                                                dispatch5 = 269
                                            end
                                        end

                                        if dispatchExit4 then
                                            break
                                        end
                                    end

                                    dispatch = 271
                                else
                                    v4 = math.random()
                                    Attribute_11 = u215[1]:GetAttribute("Owner")
                                    dispatch = if not Instance_2:GetAttribute("Server") then 273 else 272
                                end
                            elseif dispatch < 273 then
                                UserId = 1
                                dispatch = 274
                            elseif dispatch < 274 then
                                UserId = game.Players[Attribute_11].UserId
                                dispatch = 274
                            else
                                v6 = UserId * 5769 * v4
                                    * (#v31.HullStr.Value + #v31.TurretStr.Value
                                        + #v31.GunStr.Value)
                                    + math.floor(Position.Magnitude + 0.5) % 321
                                dispatch = if a11.Name == "AP" then 280 else 275
                            end
                        elseif dispatch < 285 then
                            if dispatch < 280 then
                                dispatch = if dispatch < 277 then
                                    if dispatch < 276 then
                                        if a11.Name == "APHE" then 280 else 276
                                    else
                                        if a11.Name == "HE" then 280 else 277
                                else
                                    if dispatch < 278 then
                                        if a11.Name == "HESH" then 280 else 278
                                    else
                                        if dispatch < 279 then
                                            if a11.Name == "HEAT" then 280 else 279
                                        else
                                            if a11.Name ~= "ATGM" then 281 else 280
                            elseif dispatch < 282 then
                                v5 = if dispatch < 281 then 5 else 6
                                dispatch = 282
                            elseif dispatch < 283 then
                                dispatch = if not Instance_2:GetAttribute("Health") then 304 else 283
                            elseif dispatch < 284 then
                                dispatch = if not (0 < (Instance_2:GetAttribute("Health"))) then 304 else 284
                            else
                                Damage_2 = Damage.Damage
                                v8 = u2954
                                v9 = Position
                                v10 = true
                                v15 = math.clamp((a5 / v5) ^ 2, 5, 10000)
                                dispatch = if a11.Name == "HEAT" then 288 else 285
                            end
                        elseif dispatch < 290 then
                            if dispatch < 287 then
                                dispatch = if dispatch < 286 then
                                    if a11.Name == "ATGM" then 288 else 286
                                else
                                    if a11.Name == "HE" then 288 else 287
                            elseif dispatch < 288 then
                                dispatch = if a11.Name ~= "HESH" then 289 else 288
                            else
                                v17 = if dispatch < 289 then 1 else (a3 / 1000) ^ 2
                                dispatch = 290
                            end
                        elseif dispatch < 295 then
                            if dispatch < 291 then
                                u739 = Damage_2(v8, v9, v10, v15 * math.clamp(v17, 1, 10) * 5 * Value, Instance_2, a5, u199, u223, u215, u739, v31, u3737)
                                v7 = Damage.takeUnsent(u739)

                                debug.profilebegin("dictionarySize")

                                v8 = 0
                                dispatch = if not v7 then 294 else 291
                            elseif dispatch < 294 then
                                _next_3 = next
                                v10 = v7
                                v11 = nil
                                local dispatchExit5 = nil

                                for k6, i5 in _next_3, v10, v11 do
                                    local dispatch6 = 292

                                    while true do
                                        v8 = v8 + 1
                                        break
                                    end

                                    if dispatchExit5 then
                                        break
                                    end
                                end

                                if not dispatchExit5 then end

                                dispatch = 294
                            else
                                debug.profileend()

                                dispatch = if not (v8 > 0) then 304 else 295
                            end
                        elseif dispatch < 296 then
                            playHitSound("Crit")

                            v8 = encryptWithKey(v7, 77020)
                            v9 = sendShot
                            v10 = a12
                            ReplicatorShellHit = game.ReplicatedStorage.ReplicatorShellHit
                            v12 = v6
                            v14 = v4
                            v15 = a12
                            v16 = v8
                            v17 = nil
                            v18 = nil
                            v19 = u215
                            v20 = a11
                            v21 = Position
                            dispatch = if a11.Name == "HE" then 297 else 296
                        elseif dispatch < 297 then
                            Name_4 = false
                            dispatch = if a11.Name ~= "HESH" then 298 else 297
                        else
                            Name_4 = Instance_2:FindFirstAncestorWhichIsA("Folder").Name
                            dispatch = 298
                        end
                    elseif dispatch < 339 then
                        if dispatch < 318 then
                            if dispatch < 308 then
                                if dispatch < 303 then
                                    if dispatch < 300 then
                                        if dispatch < 299 then
                                            v22 = a14
                                            v24 = a5
                                            Attribute_13 = u3200:GetAttribute("uniqueid")
                                            dispatch = if not (0.01 < (Position - u2954).Magnitude) then
                                                300
                                            else
                                                299
                                        else
                                            Unit = (Position - u2954).Unit
                                            dispatch = if Unit then 301 else 300
                                        end
                                    elseif dispatch < 301 then
                                        Unit = nil
                                        dispatch = 301
                                    elseif dispatch < 302 then
                                        v25 = u59
                                        dispatch = if not v25 then 303 else 302
                                    else
                                        v25 = u59.packet(u3200, Instance_2, Position, u2788)
                                        dispatch = 303
                                    end
                                elseif dispatch < 305 then
                                    if dispatch < 304 then
                                        v9(v10, ReplicatorShellHit, v12, v14, v15, v16, v17, v18, v19, v20, v21, Name_4, v22, v24, Attribute_13, Unit, v25)

                                        dispatch = 304
                                    else
                                        v8 = u2674
                                        v9 = v3
                                        dispatch = if v9 then 306 else 305
                                    end
                                elseif dispatch < 306 then
                                    v9 = workspace.Vehicles:FindFirstChild("Chassis" .. (tostring(Attribute_9)))
                                    dispatch = 306
                                else
                                    if not (dispatch < 307) then
                                        u149 = false
                                        u2639:Disconnect()

                                        task.spawn(function()
                                            -- Line: 1975
                                            -- upvalues: createImpact (upval), Position (val), Normal (val), a5 (upval)
                                            -- upvalues: a11 (upval), Instance_2 (val), u2788 (val), a3 (upval)
                                            -- upvalues: a6 (upval), a10 (upval), xplode (upval), u2534 (upval)
                                            -- upvalues: u2569 (upval), u199 (upval), u207 (upval), u215 (upval)
                                            -- upvalues: u223 (upval), HitCam (upval), u2674 (upval), u739 (upval)
                                            -- upvalues: a14 (upval), a12 (upval), u3200 (upval), u3737 (upval)
                                            -- upvalues: u0 (upval)
                                            createImpact(Position, Normal, a5, a11, Instance_2, u2788, a3, a6, "Normal")

                                            if a10 then
                                                if a11.Name == "HE"
                                                    or a11.Name == "HESH"
                                                    or a11.Name == "HEAT"
                                                    or a11.Name == "ATGM" then
                                                    a10 = xplode(u2534, Position, u2569, Normal, u199, u207, u215, u223, Instance_2, HitCam, a5, u2674, u2788, u739, a10, false, a11, a14, a12, u3200, u3737)
                                                end
                                            elseif a11.Name == "APHE"
                                                or a11.Name == "HE"
                                                or a11.Name == "HESH"
                                                or a11.Name == "HEAT"
                                                or a11.Name == "ATGM" then
                                                a10 = xplode(u2534, Position, u2569, Normal, u199, u207, u215, u223, Instance_2, HitCam, a5, u2674, u2788, u739, a10, false, a11, a14, a12, u3200, u3737)
                                            end

                                            u0.destroyShell(u3200, a5, a11.Name)
                                        end)

                                        debug.profileend()

                                        return
                                    end

                                    table.insert(v8, v9)

                                    dispatch = 308
                                end
                            elseif dispatch < 313 then
                                if dispatch < 310 then
                                    if dispatch < 309 then
                                        v30 = nil
                                        v31 = nil
                                        dispatch = if Instance_2.Name == "Terrain" then 348 else 309
                                    else
                                        dispatch = if a11.Name == "HE" then 311 else 310
                                    end
                                elseif dispatch < 311 then
                                    dispatch = if a11.Name ~= "HESH" then 312 else 311
                                else
                                    v3 = if dispatch < 312 then
                                        require(game.ReplicatedStorage.VehicleModuleScripts.OnHitHE)
                                    else
                                        require(game.ReplicatedStorage.VehicleModuleScripts.OnHit)
                                    dispatch = 313
                                end
                            elseif dispatch < 315 then
                                if dispatch < 314 then
                                    v4 = u624
                                    v6, v7, v8, v9, v10 = v3.PenArmour(a1, Position, u624, u2788, a4, a5, Instance_2, Normal, v30, u199, u223, u215, u2604, u2674, 0, a11, a3, a14, a12, u3200, u3737)
                                    u624 = v6
                                    a2 = v8
                                    u2604 = v9
                                    v30 = v7
                                    v31 = v10
                                    dispatch = if v31 ~= "Ricochet" then 315 else 314
                                else
                                    a3 = a3 / 1.3
                                    dispatch = 315
                                end
                            elseif dispatch < 316 then
                                v5 = u3806
                                dispatch = if not v5 then 320 else 316
                            elseif dispatch < 317 then
                                v5 = u3857
                                dispatch = if not v5 then 320 else 317
                            else
                                dispatch = if (Position - u3857).Magnitude < 10 then 319 else 318
                            end
                        elseif dispatch < 328 then
                            if dispatch < 323 then
                                if dispatch < 320 then
                                    v5 = not (dispatch < 319)
                                    dispatch = 320
                                elseif dispatch < 321 then
                                    v3 = not v5
                                    dispatch = if not u0.jetFXDebug then 323 else 321
                                elseif dispatch < 322 then
                                    dispatch = if not u3806 then 323 else 322
                                else
                                    os.clock()

                                    dispatch = 323
                                end
                            elseif dispatch < 325 then
                                if dispatch < 324 then
                                    dispatch = if not v3 then 325 else 324
                                else
                                    createImpact(Position, Normal, a5, a11, Instance_2, u2788, a3, a6, v31 or "Normal")

                                    u3857 = Position
                                    dispatch = 325
                                end
                            elseif dispatch < 326 then
                                dispatch = if not (a5 >= 20) then 328 else 326
                            elseif dispatch < 327 then
                                dispatch = if Instance_2.Name ~= "ERA" then 328 else 327
                            else
                                destroyERA(Instance_2)

                                dispatch = 328
                            end
                        elseif dispatch < 333 then
                            if dispatch < 330 then
                                dispatch = if dispatch < 329 then
                                    if tostring((typeof(u624))) ~= "number" then 334 else 329
                                else
                                    if a11.Name ~= "APHE" then 334 else 330
                            elseif dispatch < 331 then
                                dispatch = if u2534 ~= false then 334 else 331
                            elseif dispatch < 332 then
                                dispatch = if not (u624 > 0.005) then 334 else 332
                            else
                                v5 = v4 - u624
                                dispatch = if not (a11.FuseSensitivity.Value < v5) then 334 else 333
                            end
                        elseif dispatch < 336 then
                            if dispatch < 334 then
                                u2534 = true
                                u2569 = v30
                                dispatch = 334
                            elseif dispatch < 335 then
                                a4 = v30
                                u156 = v30
                                dispatch = if not v30 then 336 else 335
                            else
                                v5 = v30 - u2788.Unit * 0.05
                                dispatch = if v5 then 337 else 336
                            end
                        elseif dispatch < 337 then
                            v5 = v30
                            dispatch = 337
                        elseif dispatch < 338 then
                            u2919 = v5
                            u3358 = 0
                            u3513 = u3482
                            dispatch = if v31 ~= "Normal" then 348 else 338
                        else
                            dispatch = if not v30 then 348 else 339
                        end
                    elseif dispatch < 359 then
                        if dispatch < 349 then
                            if dispatch < 344 then
                                dispatch = if dispatch < 341 then
                                    if dispatch < 340 then
                                        if not u624 then 348 else 340
                                    else
                                        if Name == "AP" then 347 else 341
                                else
                                    if dispatch < 342 then
                                        if Name == "APHE" then 347 else 342
                                    else
                                        if dispatch < 343 then
                                            if Name == "APDS" then 347 else 343
                                        else
                                            if Name == "APFSDS" then 347 else 344
                            elseif dispatch < 346 then
                                dispatch = if dispatch < 345 then
                                    if Name == "HEAT" then 347 else 345
                                else
                                    if Name == "ATGM" then 347 else 346
                            elseif dispatch < 347 then
                                dispatch = if not u3200:GetAttribute("Kinetic") then 348 else 347
                            elseif dispatch < 348 then
                                u128 = true
                                dispatch = 348
                            else
                                dispatch = if v31 then 350 else 349
                            end
                        elseif dispatch < 354 then
                            if dispatch < 351 then
                                if dispatch < 350 then
                                    v31 = "Normal"
                                    dispatch = 350
                                else
                                    dispatch = if v31 == "Ricochet" then 352 else 351
                                end
                            elseif dispatch < 352 then
                                v3 = false
                                dispatch = 353
                            elseif dispatch < 353 then
                                v3 = true
                                dispatch = 353
                            else
                                u3024 = v3
                                dispatch = if u2744 <= 1 then 355 else 354
                            end
                        elseif dispatch < 356 then
                            dispatch = if dispatch < 355 then
                                if Attribute_9 then 359 else 355
                            else
                                if not (u3059 < 1) then 359 else 356
                        elseif dispatch < 357 then
                            dispatch = if a11.Name == "HEAT" then 358 else 357
                        elseif dispatch < 358 then
                            dispatch = if a11.Name ~= "ATGM" then 359 else 358
                        else
                            u3059 = u3059 + 1
                            dispatch = 359
                        end
                    elseif dispatch < 369 then
                        if dispatch < 364 then
                            if dispatch < 361 then
                                dispatch = if dispatch < 360 then
                                    if a10 then 363 else 360
                                else
                                    if a11.Name == "HEAT" then 362 else 361
                            elseif dispatch < 362 then
                                dispatch = if a11.Name ~= "ATGM" then 363 else 362
                            elseif dispatch < 363 then
                                a10 = xplode(u2534, Position, u2569, Normal, u199, u207, u215, u223, Instance_2, HitCam, a5, u2674, u2788, u739, a10, false, a11, a14, a12, u3200, u3737)
                                dispatch = 363
                            else
                                dispatch = if not u624 then 367 else 364
                            end
                        elseif dispatch < 366 then
                            dispatch = if dispatch < 365 then
                                if not u3200 then 368 else 365
                            else
                                if not u3200:GetAttribute("Kinetic") then 368 else 366
                        elseif dispatch < 367 then
                            dispatch = if not (u624 <= 0) then 368 else 367
                        elseif dispatch < 368 then
                            u128 = false
                            u2639:Disconnect()

                            task.spawn(function()
                                -- Line: 2046
                                -- upvalues: createImpact (upval), Position (val), Normal (val), a5 (upval), a11 (upval)
                                -- upvalues: Instance_2 (val), u2788 (val), a3 (upval), a6 (upval), a10 (upval)
                                -- upvalues: xplode (upval), u2534 (upval), u2569 (upval), u199 (upval), u207 (upval)
                                -- upvalues: u215 (upval), u223 (upval), HitCam (upval), u2674 (upval), u739 (upval)
                                -- upvalues: a14 (upval), a12 (upval), u3200 (upval), u3737 (upval), u0 (upval)
                                createImpact(Position, Normal, a5, a11, Instance_2, u2788, a3, a6, "Normal")

                                if a10 then
                                    if a11.Name == "HE"
                                        or a11.Name == "HESH"
                                        or a11.Name == "HEAT"
                                        or a11.Name == "ATGM" then
                                        a10 = xplode(u2534, Position, u2569, Normal, u199, u207, u215, u223, Instance_2, HitCam, a5, u2674, u2788, u739, a10, false, a11, a14, a12, u3200, u3737)
                                    end
                                elseif a11.Name == "APHE"
                                    or a11.Name == "HE"
                                    or a11.Name == "HESH"
                                    or a11.Name == "HEAT"
                                    or a11.Name == "ATGM" then
                                    a10 = xplode(u2534, Position, u2569, Normal, u199, u207, u215, u223, Instance_2, HitCam, a5, u2674, u2788, u739, a10, false, a11, a14, a12, u3200, u3737)
                                end

                                u0.destroyShell(u3200, a5, a11.Name)
                            end)

                            dispatch = 368
                        else
                            u2989 = Position
                            dispatch = 369
                        end
                    elseif dispatch < 374 then
                        if dispatch < 371 then
                            if dispatch < 370 then
                                u2954 = u156
                                dispatch = if not u128 then 378 else 370
                            else
                                dispatch = if not u149 then 378 else 371
                            end
                        elseif dispatch < 372 then
                            u128 = false
                            dispatch = if not u3806 then 373 else 372
                        else
                            v2 = if dispatch < 373 then 24 else 8
                            dispatch = 374
                        end
                    elseif dispatch < 377 then
                        if dispatch < 375 then
                            dispatch = if not (u129 < v2) then 376 else 375
                        elseif dispatch < 376 then
                            u129 = u129 + 1
                            u141(v1)

                            u129 = u129 - 1
                            dispatch = 379
                        else
                            dispatch = if not workspace:GetAttribute("PenDebug") then 379 else 377
                        end
                    else
                        if dispatch < 378 then
                            format_2 = string.format
                            v31 = u624

                            print(format_2("[PenDebug]   ATOMIC CAP %s hit depth %d -- traversal spills to next frame (pen %.1f left)", Name, u129, tonumber(v31) or -1))
                        else
                            if not (dispatch < 379) then
                                debug.profileend()
                                return
                            end

                            u128 = false
                        end

                        dispatch = 379
                    end
                end
            end

            local v4 = u141
            u2639 = RunService.Heartbeat:Connect(v4)
            local ballisticstbl = shared.ballisticstbl

            if ballisticstbl and #ballisticstbl >= 256 then
                local v5
                local v6 = 0
                local v7 = #ballisticstbl

                for n = 1, v7 do
                    v5 = ballisticstbl[n]

                    if v5.Connected then
                        v6 = v6 + 1
                        ballisticstbl[v6] = v5
                    end
                end

                local v8 = #ballisticstbl
                v7 = v6 + 1

                for m = v8, v7, -1 do
                    ballisticstbl[m] = nil
                end
            end

            table.insert(shared.ballisticstbl, u2639)
            debug.profileend()

            return nil
        end)

        if a11.Name ~= "ATGM" then
            game.ReplicatedStorage.ReplicatorShellPos:FireServer(a3, a2, a4, a5, a12, a6, u3529, 20000, a1, a8, a4, a9, a11, shared.gunBrick, a13)
        else
            local v14
            u3200:SetAttribute("XAdd", (Random.new():NextNumber(-0.003, 0.003)))
            u3200:SetAttribute("YAdd", (Random.new():NextNumber(-0.003, 0.003)))

            local ReplicatorATGMPos = game.ReplicatedStorage.ReplicatorATGMPos
            local v15 = Value_4 * 3570
            local gunBrick = shared.gunBrick or a12
            local Attribute_6 = u3200:GetAttribute("XAdd")
            local Attribute_7 = u3200:GetAttribute("YAdd")
            local Attribute_8 = u3200:GetAttribute("uniqueid")
            local v16 = a17 and a17.targetList
            local v17 = a17 and a17.bestpos

            if not a15 then
                v14 = nil
            else
                local v18 = a15.CFrame
                v14 = (v18 * (a16 or CFrame.new())).Position or nil
            end

            ReplicatorATGMPos:FireServer(Time, a3, a2, a4, a5, a12, a6, u3529, v15, a1, a8, a4, a9, a11, Value_10, gunBrick, a13, a15, a16, Attribute_6, Attribute_7, Attribute_8, v16, v17, v14)
        end

        debug.profileend()

        return nil
    end)
end

return u0