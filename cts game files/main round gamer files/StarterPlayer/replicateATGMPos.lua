-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.replicateATGMPos
-- Decompile time: 342.45 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
local ReplicatorATGMPos = game.ReplicatedStorage:WaitForChild("ReplicatorATGMPos", 5)
local Debris = game:GetService("Debris")

game:GetService("PhysicsService")

local RunService = game:GetService("RunService")
local RoPID = require(game:GetService("ReplicatedStorage").RoPID)
local ViewportSize = workspace.CurrentCamera.ViewportSize
local u39 = 0
local u44 = setmetatable(
    {},
    {__mode = "k"}
)
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u73 = require((ReplicatedStorage:WaitForChild("VehicleModuleScripts")):FindFirstChild("MAW") or ((ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("TurretControls")):WaitForChild("MAW"))
local SyncedPhysicsClock = require(ReplicatedStorage:WaitForChild("SyncedPhysicsClock"))
local TrajectoryShared = require((ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("TrajectoryShared"))
local pidMultiplier = TrajectoryShared.pidMultiplier
local sqRtKeepSign = TrajectoryShared.sqRtKeepSign
local segmentRay = TrajectoryShared.segmentRay
local segmentRay2 = TrajectoryShared.segmentRay2
local getPosatTime = TrajectoryShared.getPosatTime
local calculateGForces = TrajectoryShared.calculateGForces
local calcAngle3Pts = TrajectoryShared.calcAngle3Pts
local findPerpendicularPoint = TrajectoryShared.findPerpendicularPoint
local findPointOnLine = TrajectoryShared.findPointOnLine
local raySphereIntersection = TrajectoryShared.raySphereIntersection
local hasLineOfSight = TrajectoryShared.hasLineOfSight
local isInCone = TrajectoryShared.isInCone
local calculateIRCMEffect = TrajectoryShared.calculateIRCMEffect
local checkAPS = TrajectoryShared.checkAPS
local collectProxyTargets = TrajectoryShared.collectProxyTargets
local collectAPSSystems = TrajectoryShared.collectAPSSystems
local collectIRCM = TrajectoryShared.collectIRCM
local checkProxyFuse = TrajectoryShared.checkProxyFuse
local CollectionService = game:GetService("CollectionService")

function findshellfromuid(a1) -- Line: 42
    debug.profilebegin("findshell")

    for k, v in pairs(workspace.Projectiles:GetChildren()) do
        if v:GetAttribute("uid") == a1 then
            debug.profileend()
            return v
        end
    end

    debug.profileend()
end

local aou = ReplicatedStorage:WaitForChild("aou")
local u119 = {}

aou.OnClientEvent:Connect(function(a1, a2, a3) -- Line: 58; upvalues: u119 (val)
    debug.profilebegin("aou")

    local v1 = findshellfromuid(a1)

    if not v1 then
        u119[a1] = {ao = a2, aoo = a3, t = os.clock()}

        for k, v in pairs(u119) do
            if 30 < os.clock() - v.t then
                u119[k] = nil
            end
        end
    elseif not v1:FindFirstChild("aov") then
        u119[a1] = {ao = a2, aoo = a3, t = os.clock()}

        for k2, i in pairs(u119) do
            if 30 < os.clock() - i.t then
                u119[k2] = nil
            end
        end
    elseif not v1:FindFirstChild("aoov") then
        u119[a1] = {ao = a2, aoo = a3, t = os.clock()}

        for k3, j in pairs(u119) do
            if 30 < os.clock() - j.t then
                u119[k3] = nil
            end
        end
    else
        v1.aov.Value = a2
        v1.aoov.Value = a3

        v1:SetAttribute("aouAuthoritative", true)

        if a2 == nil and v1:GetAttribute("SeekerType") == "SARH" then
            v1:SetAttribute("GoneDumb", true)

            if typeof(a3) == "CFrame" and v1:GetAttribute("GoneDumbPose") == nil then
                v1:SetAttribute("GoneDumbPose", a3)
            end
        end
    end

    debug.profileend()
end)

local u139 = require(((ReplicatedStorage:WaitForChild("VehicleModuleScripts")):FindFirstChild("Trajectory")):WaitForChild("IR"))
game.ReplicatedStorage.atgm_d.OnClientEvent:Connect(function(a1, a2, a3) -- Line: 91; upvalues: TrajectoryShared (val)
    debug.profilebegin("atgmd")

    local v1 = nil
    local v2 = nil

    for k, v in pairs(workspace.Projectiles:GetChildren()) do
        if v:IsA("BasePart") then
            if v:GetAttribute("uid") == a1 then
                v1 = v
                break
            end

            if v:GetAttribute("uniqueid") == a1 then
                v2 = true
            end
        end
    end

    if a2 and not v2 then
        TrajectoryShared.interceptPop(v1, not (typeof(a3) ~= "Vector3") and a3 or nil, a1)
    end

    if v1 then
        v1:Destroy()
    end

    debug.profileend()
end)

ReplicatorATGMPos.OnClientEvent:Connect(function(...)
    -- Line: 118
    -- upvalues: Debris (val), getPosatTime (val), pidMultiplier (val), TrajectoryShared (val), sqRtKeepSign (val)
    -- upvalues: calculateGForces (val), u73 (val), LocalPlayer (val), CollectionService (val), SyncedPhysicsClock (val)
    -- upvalues: RoPID (val), u139 (val), u119 (val), collectProxyTargets (val), collectAPSSystems (val)
    -- upvalues: collectIRCM (val), u39 (ref), RunService (val), u44 (val), calculateIRCMEffect (val), segmentRay (val)
    -- upvalues: segmentRay2 (val), checkProxyFuse (val), checkAPS (val)
    local u0 = {}
    u0[1] = ...
    local u2 = u0[1]
    local u3 = false
    local u4 = nil
    local u5 = nil
    local u6 = u2[9]

    local function makeShell(a1, a2) -- Line: 130; upvalues: u2 (val), Debris (upval)
        debug.profilebegin("makeshell")

        local v1 = a2:Clone()
        local v2 = v1:GetAttribute("SizeMult") or 1
        local v3 = Instance.new("ObjectValue", v1)
        local v4 = Instance.new("CFrameValue", v1)
        v3.Name = "aov"
        v4.Name = "aoov"
        v1.CollisionGroup = "1IGNORED"
        v1.Anchored = true
        v1.Size = v1.Size * v2
        v1.CFrame = CFrame.lookAt(u2[3], u2[3] + a1)
        v4 = Instance.new("Attachment", v1)
        v4.Position = Vector3.new(0, 0, v1.Size.Z / 2)
        v1.Fire.Parent = v4
        v1.Shock.Parent = v4
        v1.Smoke.Enabled = false
        v3 = v1:FindFirstChild("MotorFx", true)

        if v3 then
            v3.Enabled = false
        end

        v3 = Instance.new("Attachment", v1)
        v3.Name = "a1"
        local v5 = Instance.new("Attachment", v1)
        v5.Name = "a2"
        v3.Position = Vector3.new(2.3 * v2 * u2[4] / 280, 2.3 * v2 * u2[4] / 280, 2 * v2 * u2[4] / 280)
        v5.Position = Vector3.new(-2.3 * v2 * u2[4] / 280, -2.3 * v2 * u2[4] / 280, 2 * v2 * u2[4] / 280)
        v1.Smoke.Attachment0 = v3
        v1.Smoke.Attachment1 = v5

        if v1:FindFirstChild("Cable") then
            v5 = Instance.new("Attachment", v1)
            v5.Name = "a3"
            v3 = Instance.new("Attachment", v1)
            v3.Name = "a4"
            v5.Position = Vector3.new(-0.02, 0.2, 2 * u2[4] / 280)
            v3.Position = Vector3.new(0.02, 0.2, 2 * u2[4] / 280)
            v1.Cable.Attachment0 = v5
            v1.Cable.Attachment1 = v3
        end

        if v1:FindFirstChild("Flare") then
            v1.Flare.Parent = v4
        end

        if v1:FindFirstChild("FxAttach") then
            v1.FxAttach.Parent = v4
        end

        ;(game:GetService("TweenService")):Create(
            v1.RocketMotor,
            TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false, 0),
            {Volume = 0.8}
        ):Play()

        if v1:GetAttribute("PitchOver") and v1:FindFirstChild("RocketMotor") then
            v1.RocketMotor.Playing = false
        end

        v2 = v1:FindFirstChild("BoostMotor", true)

        if v2 and v2:IsA("Sound") then
            v2.Playing = true
        end

        if shared.GunfireLights.Value then
            v2 = Instance.new("PointLight", v4)
            v2.Shadows = true
            v2.Range = 60
            v2.Color = Color3.fromRGB(255, 238, 217)
            v2.Brightness = 1
            v2.Enabled = false
        end

        v1:AddTag("ATGMShell")

        v1.Parent = workspace.Projectiles
        Debris:AddItem(v1, (v1:GetAttribute("Lifetime")) or 20)
        debug.profileend()

        return v1
    end

    local u8 = nil
    local u9 = nil
    local u10 = nil
    local u11 = 0

    local function getPosatTime_2(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29)
        -- Line: 210
        -- upvalues: getPosatTime (upval), pidMultiplier (upval), u10 (ref), u8 (ref), u9 (ref), u3 (ref)
        -- upvalues: TrajectoryShared (upval), u5 (ref), u6 (val), u2 (val), u11 (ref), sqRtKeepSign (upval)
        -- upvalues: calculateGForces (upval)
        local Attribute, Attribute_10, Attribute_3, Attribute_4, Attribute_5, Attribute_6, Attribute_9, CFrame_7,
            LookVector, LookVector_2, Magnitude, Unit, Value, Value_2, Value_3, Y, Y_2, detProbe, v1, v2, v3, v4, v5,
            v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27,
            v28
        local dispatch = 0

        while true do
            if dispatch < 79 then
                if dispatch < 39 then
                    if dispatch < 19 then
                        if dispatch < 9 then
                            if dispatch < 4 then
                                if dispatch < 2 then
                                    if dispatch < 1 then
                                        debug.profilebegin("getposattime")

                                        v7 = a13 - a19
                                        dispatch = if not (a2 <= a19) then 7 else 1
                                    else
                                        v8 = getPosatTime(a1, a2, a3, a5, a20, workspace.Gravity)
                                        v9 = a3 * a20 * 3.57
                                            + Vector3.new(0, -workspace.Gravity * a2, 0)
                                        dispatch = if a21:GetAttribute("PO_SEED") ~= nil then 3 else 2
                                    end
                                elseif dispatch < 3 then
                                    v10 = a20 * 3.57
                                    dispatch = if not (workspace.Gravity * a19 * 1.5 <= v10) then
                                        5
                                    else
                                        3
                                else
                                    dispatch = if not (0.001 < v9.Magnitude) then 5 else 4
                                end
                            elseif dispatch < 6 then
                                Unit = if dispatch < 5 then v9.Unit else a3
                                dispatch = 6
                            elseif dispatch < 7 then
                                debug.profileend()
                                return v8, nil, nil, Unit, a20, a28, a29
                            elseif dispatch < 8 then
                                dispatch = if not a21:FindFirstChild("Smoke") then 157 else 8
                            else
                                v8 = pidMultiplier(a17, v7, 1, 1)
                                v9 = not a21:GetAttribute("PitchOver")
                                dispatch = if v9 then 12 else 9
                            end
                        elseif dispatch < 14 then
                            if dispatch < 11 then
                                if dispatch < 10 then
                                    dispatch = if a21:GetAttribute("PO_DONE") ~= nil then 11 else 10
                                else
                                    v9 = false
                                    dispatch = 12
                                end
                            elseif dispatch < 12 then
                                v9 = true
                                dispatch = 12
                            elseif dispatch < 13 then
                                a21.Smoke.Enabled = v9
                                dispatch = if u10 then 14 else 13
                            else
                                u10 = true
                                u8 = a21:FindFirstChild("Flare", true)
                                u9 = a21:FindFirstChild("PointLight", true)
                                dispatch = 14
                            end
                        elseif dispatch < 16 then
                            if dispatch < 15 then
                                dispatch = if not u8 then 16 else 15
                            else
                                u8.Enabled = v9
                                dispatch = 16
                            end
                        elseif dispatch < 17 then
                            dispatch = if not u9 then 20 else 17
                        elseif dispatch < 18 then
                            v10 = u9
                            Value = v9
                            dispatch = if not Value then 19 else 18
                        else
                            Value = shared.GunfireLights.Value
                            dispatch = 19
                        end
                    elseif dispatch < 29 then
                        if dispatch < 24 then
                            if dispatch < 21 then
                                if dispatch < 20 then
                                    v10.Enabled = Value
                                    dispatch = 20
                                else
                                    Attribute = a21:GetAttribute("AccelTime")
                                    dispatch = if Attribute then 22 else 21
                                end
                            elseif dispatch < 22 then
                                Attribute = math.sqrt(a6) / 8
                                dispatch = 22
                            elseif dispatch < 23 then
                                v11 = a21:GetAttribute("MaxG") or 4
                                a21:GetAttribute("Nav")

                                Attribute_3 = a21:GetAttribute("PO_T")
                                dispatch = if u3 then 28 else 23
                            else
                                dispatch = if not v9 then 28 else 24
                            end
                        elseif dispatch < 26 then
                            dispatch = if dispatch < 25 then
                                if not (v7 - (Attribute_3 or 0) <= Attribute) then 28 else 25
                            else
                                if not a21:FindFirstChild("Smoke") then 28 else 26
                        elseif dispatch < 27 then
                            dispatch = if not a21:FindFirstChild("Attachment") then 28 else 27
                        elseif dispatch < 28 then
                            a21.Smoke.Enabled = true
                            a21.Attachment.Fire:Emit((math.clamp((math.floor(a2 * 10 - 2)) * shared.ImpactParticles.Value, 0, 5)))
                            a21.Attachment.Shock:Emit((math.clamp((math.floor(a2 * 10 - 2)) * shared.ImpactParticles.Value, 0, 5)))

                            dispatch = 28
                        else
                            Value_2 = a22
                            a11.Gains.kP = v8
                            a12.Gains.kP = v8
                            v9 = (math.sqrt(v8)) / a17.X * a17.Z
                            a11.Gains.kD = v9
                            a12.Gains.kD = v9
                            v13 = true
                            dispatch = if not a21:GetAttribute("DragEnabled") then 36 else 29
                        end
                    elseif dispatch < 34 then
                        if dispatch < 31 then
                            dispatch = if dispatch < 30 then
                                if not (a2 >= 3) then 36 else 30
                            else
                                if not (Attribute < v7) then 36 else 31
                        elseif dispatch < 32 then
                            dispatch = if not a21:GetAttribute("speedreduction") then 34 else 32
                        elseif dispatch < 33 then
                            Attribute_4 = a21:GetAttribute("speedreduction")
                            dispatch = if not (a6 * 0.8 <= Attribute_4) then 34 else 33
                        else
                            v13 = false
                            dispatch = 34
                        end
                    elseif dispatch < 36 then
                        if dispatch < 35 then
                            dispatch = if not v13 then 36 else 35
                        else
                            a21:SetAttribute("speedreduction", (a21:GetAttribute("speedreduction") or 0) + 0.0125 * a9 * 60)

                            dispatch = 36
                        end
                    elseif dispatch < 37 then
                        v27 = a6 - (a21:GetAttribute("speedreduction") or 0)
                        v13 = v7
                        dispatch = if not a21:GetAttribute("PitchOver") then 40 else 37
                    elseif dispatch < 38 then
                        Attribute_5 = a21:GetAttribute("PO_T")
                        dispatch = if Attribute_5 then 39 else 38
                    else
                        Attribute_5 = math.min(v7, (TrajectoryShared.pitchOverHoldCap(a21, a20)))
                        dispatch = 39
                    end
                elseif dispatch < 59 then
                    if dispatch < 49 then
                        if dispatch < 44 then
                            if dispatch < 41 then
                                if dispatch < 40 then
                                    v13 = math.max(v7 - Attribute_5, 0)
                                    dispatch = 40
                                else
                                    v14 = v27
                                        * math.clamp(v13 / math.max(Attribute, 0.01) + (a21:GetAttribute("PO_SEED") or a20) / v27, 0, 1)
                                    Y = a21:GetAttribute("GravLaunchAlt")
                                    dispatch = if Y then 42 else 41
                                end
                            elseif dispatch < 42 then
                                Y = a1.Y
                                dispatch = 42
                            elseif dispatch < 43 then
                                v15 = workspace.Gravity / 3.57
                                v16 = (Y - a8.Y) / 3.57
                                v17 = math.max(v27, 1)
                                v17 = math.clamp(v15 * v16 / v17, -v27 * 0.8, v27 * 1.5)

                                a21:SetAttribute("SpeedGravityAccum", v17)

                                v14 = math.max(v14 + v17, 0)
                                v15 = a21:GetAttribute("Cd") or 0
                                dispatch = if not (v15 > 0) then 44 else 43
                            else
                                v14 = math.max(v14 - v15 / 1000000 * v14 * v14 * a9, 0)
                                dispatch = 44
                            end
                        elseif dispatch < 46 then
                            if dispatch < 45 then
                                dispatch = if not a21:GetAttribute("PP_DECEL") then 47 else 45
                            else
                                Attribute_6 = a21:GetAttribute("PP_VCAP")
                                dispatch = if not Attribute_6 then 47 else 46
                            end
                        elseif dispatch < 47 then
                            v16 = math.max(a21:GetAttribute("SpeedGravityAccum") or 0, 0)
                            v14 = math.min(v14, (math.max(Attribute_6, v27 * TrajectoryShared.TERMINAL_MIN_FRAC)) + v16)
                            dispatch = 47
                        else
                            if not (dispatch < 48) then
                                debug.profileend()
                                return
                            end

                            dispatch = if a18 then 49 else 48
                        end
                    elseif dispatch < 54 then
                        if dispatch < 51 then
                            if dispatch < 50 then
                                v15 = a18.CFrame:ToObjectSpace((CFrame.new(a8))).Position / 300

                                if not a14 then
                                    v1 = a14
                                    dispatch = 53
                                else
                                    dispatch = 50
                                end
                            elseif not a14:HasTag("SmokeObj") then
                                v1 = a14
                                dispatch = 53
                            else
                                dispatch = 51
                            end
                        elseif dispatch < 52 then
                            if not a21:GetAttribute("IgnoreSmoke") then
                                v1 = a14
                                dispatch = 53
                            else
                                dispatch = 52
                            end
                        elseif dispatch < 53 then
                            v1 = nil
                            dispatch = 53
                        else
                            dispatch = if not a21:GetAttribute("RadarCue") then 55 else 54
                        end
                    elseif not (dispatch < 56) then
                        dispatch = if dispatch < 57 then
                            if not a21:GetAttribute("aouAuthoritative") then 60 else 57
                        else
                            if dispatch < 58 then
                                if not a21:FindFirstChild("aov") then 60 else 58
                            else
                                if a21.aov.Value ~= nil then 60 else 59
                    elseif dispatch < 55 then
                        v1 = nil
                        dispatch = 55
                    else
                        dispatch = if a21:GetAttribute("SeekerType") ~= "SARH" then 60 else 56
                    end
                elseif dispatch < 69 then
                    if dispatch < 64 then
                        if dispatch < 61 then
                            if dispatch < 60 then
                                a21:SetAttribute("GoneDumb", true)

                                dispatch = 60
                            else
                                dispatch = if not a21:GetAttribute("GoneDumb") then 62 else 61
                            end
                        elseif dispatch < 62 then
                            Value_2 = nil
                            dispatch = 62
                        elseif dispatch < 63 then
                            if not a21:GetAttribute("ir") then
                                v4 = a23
                                dispatch = 69
                            else
                                dispatch = 63
                            end
                        elseif not u5 then
                            v4 = a23
                            dispatch = 69
                        else
                            dispatch = 64
                        end
                    elseif dispatch < 66 then
                        if not (dispatch < 65) then
                            dispatch = if not u5:preArmSmokeCheck(a21, Value_2, a23, a2) then 67 else 66
                        elseif not (a2 <= (tonumber((a21:GetAttribute("SeekerArm"))) or 4)) then
                            v4 = a23
                            dispatch = 69
                        else
                            dispatch = 65
                        end
                    elseif dispatch < 67 then
                        Value_2 = nil
                        dispatch = 67
                    elseif dispatch < 68 then
                        v16, v17 = u5:preArmFlareCheck(a21, u6)

                        if not v16 then
                            v4 = a23
                            dispatch = 69
                        else
                            dispatch = 68
                        end
                    else
                        Value_2 = v16
                        v4 = v17
                        dispatch = 69
                    end
                elseif dispatch < 74 then
                    if dispatch < 71 then
                        dispatch = if dispatch < 70 then
                            if not a21:GetAttribute("ir") then 97 else 70
                        else
                            if not ((tonumber((a21:GetAttribute("SeekerArm"))) or 4) < a2) then 97 else 71
                    elseif dispatch < 72 then
                        debug.profilebegin("seekerprocess")

                        dispatch = if not a21:GetAttribute("aouAuthoritative") then 78 else 72
                    else
                        dispatch = if dispatch < 73 then
                            if not a21:FindFirstChild("aov") then 78 else 73
                        else
                            if not a21.aov.Value then 78 else 74
                    end
                elseif dispatch < 76 then
                    if dispatch < 75 then
                        Value_2 = a21.aov.Value
                        dispatch = if not a21:FindFirstChild("aoov") then 76 else 75
                    else
                        Value_3 = a21.aoov.Value
                        dispatch = if Value_3 then 77 else 76
                    end
                elseif dispatch < 77 then
                    Value_3 = v4
                    dispatch = 77
                elseif dispatch < 78 then
                    v4 = Value_3
                    dispatch = 96
                else
                    dispatch = if not u5 then 82 else 79
                end
            elseif dispatch < 118 then
                if dispatch < 98 then
                    if dispatch < 88 then
                        if dispatch < 83 then
                            if dispatch < 81 then
                                dispatch = if dispatch < 80 then
                                    if not u5.sunlocked then 82 else 80
                                else
                                    if not workspace:FindFirstChild("SUN") then 82 else 81
                            elseif dispatch < 82 then
                                Value_2 = workspace.SUN
                                v4 = CFrame.new()
                                dispatch = 96
                            else
                                dispatch = if not u5 then 87 else 83
                            end
                        elseif dispatch < 85 then
                            dispatch = if dispatch < 84 then
                                if not u5.seenflare then 87 else 84
                            else
                                if not u5.flaretarget then 87 else 85
                        elseif dispatch < 86 then
                            dispatch = if not u5.flaretarget.Parent then 87 else 86
                        elseif dispatch < 87 then
                            Value_2 = u5.flaretarget
                            v4 = Value_2.CFrame:ToObjectSpace((CFrame.new(u5.flaretarget.Position)))
                            dispatch = 96
                        else
                            dispatch = if not u5 then 93 else 88
                        end
                    elseif dispatch < 93 then
                        if dispatch < 90 then
                            dispatch = if dispatch < 89 then
                                if not u5.seenflare then 93 else 89
                            else
                                if not u5.flaretarget then 91 else 90
                        elseif dispatch < 91 then
                            dispatch = if u5.flaretarget.Parent then 93 else 91
                        elseif dispatch < 92 then
                            u5.seenflare = false
                            u5.flaretarget = nil
                            v16, v17 = u5:seekerprocess(a21, Value_2, a22, u6, u2[5], u5[2], a9, a2)
                            Value_2 = v16
                            v4 = v17
                            dispatch = if not Value_2 then 96 else 92
                        else
                            v4 = Value_2.CFrame:ToObjectSpace((CFrame.new(v4)))
                            dispatch = 96
                        end
                    elseif dispatch < 95 then
                        if dispatch < 94 then
                            dispatch = if not u5 then 96 else 94
                        else
                            v16, v17 = u5:seekerprocess(a21, Value_2, a22, u6, u2[5], u5[2], a9, a2)
                            Value_2 = v16
                            v4 = v17
                            dispatch = if not Value_2 then 96 else 95
                        end
                    elseif dispatch < 96 then
                        v4 = Value_2.CFrame:ToObjectSpace((CFrame.new(v4)))
                        dispatch = 96
                    elseif dispatch < 97 then
                        debug.profileend()

                        dispatch = 97
                    else
                        dispatch = if not v1 then 101 else 98
                    end
                elseif dispatch < 108 then
                    if dispatch < 103 then
                        if dispatch < 100 then
                            dispatch = if dispatch < 99 then
                                if not Value_2 then 101 else 99
                            else
                                if v1:HasTag("SmokeObj") then 101 else 100
                        elseif dispatch < 101 then
                            v1 = nil
                            dispatch = 101
                        elseif dispatch < 102 then
                            Attribute_9 = a21:GetAttribute("SeekerType")
                            dispatch = if not v1 then 107 else 102
                        else
                            dispatch = if not Value_2 then 107 else 103
                        end
                    elseif dispatch < 105 then
                        dispatch = if dispatch < 104 then
                            if Attribute_9 == "ARH" then 106 else 104
                        else
                            if Attribute_9 == "ARM" then 106 else 105
                    elseif dispatch < 106 then
                        dispatch = if Attribute_9 ~= "SARH" then 107 else 106
                    elseif dispatch < 107 then
                        v1 = nil
                        dispatch = 107
                    else
                        dispatch = if Value_2 then 110 else 108
                    end
                elseif dispatch < 113 then
                    if not (dispatch < 110) then
                        dispatch = if dispatch < 111 then
                            if Value_2 then 115 else 111
                        else
                            if dispatch < 112 then
                                if not u5 then 113 else 112
                            else
                                if u5.smokeBroken then 115 else 113
                    elseif dispatch < 109 then
                        dispatch = if not a21:GetAttribute("IOG_X") then 110 else 109
                    else
                        Value_2 = TrajectoryShared.getIOGAimPart(a21)
                        dispatch = 110
                    end
                elseif dispatch < 115 then
                    if dispatch < 114 then
                        Value_2 = TrajectoryShared.getLaunchAimPart(a21)
                        dispatch = if not Value_2 then 115 else 114
                    else
                        v4 = CFrame.new()
                        dispatch = 115
                    end
                elseif dispatch < 116 then
                    if not a21:GetAttribute("GoneDumb") then
                        LookVector = a4
                        dispatch = 119
                    else
                        dispatch = 116
                    end
                elseif dispatch < 117 then
                    Value_2 = nil
                    Attribute_10 = a21:GetAttribute("GoneDumbPose")

                    if not Attribute_10 then
                        LookVector = a4
                        dispatch = 119
                    else
                        dispatch = 117
                    end
                elseif a21:GetAttribute("GoneDumbPoseApplied") then
                    LookVector = a4
                    dispatch = 119
                else
                    dispatch = 118
                end
            elseif dispatch < 138 then
                if dispatch < 128 then
                    if dispatch < 123 then
                        if dispatch < 120 then
                            if dispatch < 119 then
                                a21:SetAttribute("GoneDumbPoseApplied", true)

                                LookVector = Attribute_10.LookVector
                                dispatch = 119
                            else
                                dispatch = if not v1 then 121 else 120
                            end
                        elseif dispatch < 121 then
                            dispatch = if not a21:GetAttribute("ir") then 136 else 121
                        elseif dispatch < 122 then
                            dispatch = if not Value_2 then 131 else 122
                        else
                            a11.Gains.kD = v9 * TrajectoryShared.GUIDANCE_DAMP
                            a12.Gains.kD = v9 * TrajectoryShared.GUIDANCE_DAMP
                            v16 = Value_2.CFrame * v4
                            Magnitude = Vector3.new(v16.Position.X - a8.X, 0, v16.Position.Z - a8.Z).Magnitude
                            v18 = a8.Y - v16.Position.Y
                            v19 = math.min(math.max(v18 * TrajectoryShared.TERMINAL_DECEL_TRIGGER, v27 * TrajectoryShared.TERMINAL_DECEL_MIN_DIST_PER_SPEED), TrajectoryShared.TERMINAL_DECEL_MAX_DIST)
                            dispatch = if not (v27 < TrajectoryShared.DIRECT_ATTACK_MIN_SPEED) then
                                127
                            else
                                123
                        end
                    elseif dispatch < 125 then
                        dispatch = if dispatch < 124 then
                            if a21:GetAttribute("PP_DECEL") then 127 else 124
                        else
                            if not (v18 > 5) then 127 else 125
                    elseif dispatch < 126 then
                        dispatch = if not (Magnitude < v19) then 127 else 126
                    elseif dispatch < 127 then
                        a21:SetAttribute("PP_DECEL", true)

                        dispatch = 127
                    else
                        dispatch = if not a21:GetAttribute("PP_DECEL") then 130 else 128
                    end
                elseif dispatch < 133 then
                    if dispatch < 130 then
                        if dispatch < 129 then
                            v19 = math.sqrt((math.max(TrajectoryShared.TERMINAL_RADIUS_FRAC * Magnitude * v11 * workspace.Gravity, 0)))
                                / 3.57
                            a21:SetAttribute("PP_VCAP", v19)

                            dispatch = if not (v19 < v14) then 130 else 129
                        else
                            v14 = math.max(v19, (math.min(v27 * TrajectoryShared.TERMINAL_MIN_FRAC, v14)))
                            dispatch = 130
                        end
                    elseif dispatch < 131 then
                        v17 = TrajectoryShared.aimVelocity(a21, Value_2)
                        u11 = u11 + 1
                        v18, v19 = TrajectoryShared.atgmAPNStep(a8, v16.Position, v17, LookVector, v14, v27, Attribute, v11, a9, v7, a5, a25, a26, a27, a21)
                        v2 = v18
                        v3 = v19
                        dispatch = 137
                    elseif dispatch < 132 then
                        dispatch = if a21:GetAttribute("ir") then 135 else 132
                    else
                        CFrame.new(a8, a8 + LookVector)

                        v16 = a18.CFrame:ToObjectSpace((CFrame.new(a8))).Position / 300
                        v17 = math.clamp(-a11:Calculate(0, sqRtKeepSign(v16.X), a9) * math.clamp(v7 * 5 - 0.5, 0, 1) / 500, -0.1 * v8, 0.1 * v8)
                            * a27
                            + (1 - a27) * (a25 or 1)
                        v18 = math.clamp((a12:Calculate(0, sqRtKeepSign(v16.Y), a9)) * math.clamp(v7 * 5 - 0.5, 0, 1) / 500, -0.1 * v8, 0.1 * v8)
                            * a27
                            + (1 - a27) * (a26 or 1)
                        v16 = calculateGForces(CFrame.Angles(a28 or 0, a29 or 0, 0), CFrame.Angles(v17 or 0, v18 or 0, 0), v14, a9)
                        dispatch = if not (v11 < v16) then 134 else 133
                    end
                elseif dispatch < 135 then
                    if dispatch < 134 then
                        v19 = v11 / v16
                        v2 = v17 * v19
                        v3 = v18 * v19
                    else
                        v2 = v17
                        v3 = v18
                    end

                    dispatch = 137
                elseif dispatch < 136 or dispatch < 137 then
                    v16, v17 = TrajectoryShared.unguidedDrift(a25, a26, a9)
                    v2 = v16
                    v3 = v17
                    dispatch = 137
                else
                    v5 = v2
                    v6 = v3
                    LookVector_2 = ((CFrame.lookAt(Vector3.new(), LookVector)) * CFrame.Angles(v3 or 0, v2 or 0, 0)).LookVector
                    v16 = math.acos((math.clamp(LookVector:Dot(LookVector_2), -1, 1)))
                    v16 = v14 * 3.57 * (v16 / math.max(a9, 0.0001))

                    a21:SetAttribute("APN_G", v16 / workspace.Gravity)
                    a21:SetAttribute("APN_Accel", v16 / 3.57)
                    TrajectoryShared.dbgMissile("replicate", a21, a24, v7, v14, v27, v11, LookVector_2, a8, a22, v2, v3)

                    detProbe = TrajectoryShared.detProbe
                    v17 = "replica"
                    v18 = a21
                    v19 = v7
                    v20 = a8
                    v21 = LookVector_2
                    v22 = v14
                    v23 = a27
                    v24 = false
                    dispatch = if v1 == nil then 139 else 138
                end
            elseif dispatch < 148 then
                if dispatch < 143 then
                    if dispatch < 140 then
                        if dispatch < 139 then
                            v24 = not a21:GetAttribute("ir")
                            dispatch = 139
                        else
                            dispatch = if Value_2 ~= nil then 141 else 140
                        end
                    elseif dispatch < 141 then
                        v25 = false
                        dispatch = 142
                    elseif dispatch < 142 then
                        v25 = true
                        dispatch = 142
                    else
                        dispatch = if a22 ~= nil then 144 else 143
                    end
                elseif dispatch < 145 then
                    v26 = not (dispatch < 144)
                    dispatch = 145
                elseif dispatch < 146 then
                    dispatch = if not Value_2 then 149 else 146
                elseif dispatch < 147 then
                    CFrame_7 = Value_2.CFrame
                    v28 = v4
                    dispatch = if v28 then 148 else 147
                else
                    v28 = CFrame.new()
                    dispatch = 148
                end
            elseif dispatch < 153 then
                if dispatch < 150 then
                    if dispatch < 149 then
                        Y_2 = (CFrame_7 * v28).Position.Y
                        dispatch = if Y_2 then 150 else 149
                    else
                        Y_2 = nil
                        dispatch = 150
                    end
                elseif dispatch < 151 then
                    detProbe(v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, Y_2)

                    v12 = Vector3.new(0, 0, 0)
                    dispatch = if not a21:GetAttribute("PitchOver") then 156 else 151
                elseif dispatch < 152 then
                    v11 = a21:GetAttribute("PO_T")
                    v10 = v11 or v7
                    dispatch = if not v11 then 153 else 152
                else
                    v16 = math.clamp(1 - (v7 - v11) / 0.5, 0, 1)
                    dispatch = if v16 then 154 else 153
                end
            elseif not (dispatch < 155) then
                if not (dispatch < 156) then
                    if not (dispatch < 157) then
                        debug.profileend()
                        return false
                    end

                    v12 = CFrame.new(a8 + (v14 * 3.57 * LookVector_2 + v12 + a5 * math.clamp(1 - v7 / 2, 0, 1)) * a9, a8)
                    debug.profileend()

                    return v12.Position, v2, v3, LookVector_2, v14, v5, v6
                end

                v12 = Vector3.new(0, -workspace.Gravity * v10 * v16, 0)
                dispatch = 156
            elseif dispatch < 154 then
                v16 = 1
                dispatch = 154
            else
                dispatch = if not (v16 > 0) then 156 else 155
            end
        end
    end

    local function GetVelocityAtTime(a1, a2, a3, a4) -- Line: 532; upvalues: u2 (val)
        return (u2[1] - (a4:GetAttribute("speedreduction") or 0)) * 3.57 * a2 + a3
    end

    local function destroyATGM(a1) -- Line: 536; upvalues: u73 (upval), LocalPlayer (upval)
        debug.profilebegin("destroyatgm")

        task.spawn(function() -- Line: 538; upvalues: a1 (val), u73 (upval), LocalPlayer (upval)
            if not a1:FindFirstChild("Attachment") then
                a1:Destroy()
                return
            end

            a1.Transparency = 1
            local _next = next
            local Children, Children_2 = a1:GetChildren()

            for k, v in _next, Children, Children_2 do
                if not v:IsA("Trail") then
                    v:Destroy()
                end
            end

            a1:SetAttribute("Exploded", true)

            if a1:FindFirstChild("Smoke") then
                local Lifetime = a1.Smoke.Lifetime
                local Cable = a1:FindFirstChild("Cable")

                if Cable then
                    Lifetime = math.max(a1.Smoke.Lifetime, Cable.Lifetime)
                end

                if u73 and u73.shells and table.find(u73.shells, a1) then
                    table.remove(u73.shells, table.find(u73.shells, a1))

                    if a1:FindFirstChild("MAW") then
                        a1.MAW:Destroy()
                    end

                    if #u73.shells == 0 then
                        LocalPlayer.PlayerGui.Warnings.warning.Visible = false

                        if LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND") then
                            LocalPlayer.PlayerGui.Warnings.MAW_SOUND:Destroy()
                        end
                    end
                end

                task.delay(
                    Lifetime,
                    function() -- Line: 570; upvalues: a1 (upval)
                        a1:Destroy()
                    end
                )
            end
        end)

        debug.profileend()
    end

    local u15 = {}
    local u19 = Ray.new(u2[3], u2[2])
    local v1 = {workspace.Projectiles, u2[9], (unpack((CollectionService:GetTagged("SmokeObj"))))}
    local u32 = RaycastParams.new()
    u32.IgnoreWater = true
    u32.ExcludeInstances = v1

    task.defer(function()
        -- Line: 588
        -- upvalues: u2 (val), TrajectoryShared (upval), u0 (val), SyncedPhysicsClock (upval), RoPID (upval)
        -- upvalues: makeShell (val), u5 (ref), u139 (upval), u6 (val), u119 (upval), collectProxyTargets (upval)
        -- upvalues: collectAPSSystems (upval), collectIRCM (upval), CollectionService (upval), u39 (upval), u4 (ref)
        -- upvalues: RunService (upval), u44 (upval), u3 (ref), calculateIRCMEffect (upval), u15 (val)
        -- upvalues: segmentRay (upval), segmentRay2 (upval), getPosatTime_2 (val), u73 (upval), LocalPlayer (upval)
        -- upvalues: u19 (ref), u32 (val), checkProxyFuse (upval), checkAPS (upval)
        local u585, v1
        local u1163 = 0
        local u1192 = 0
        local u1031 = u2[2]
        local u900 = u1031
        local v2 = u2[3]
        local u929 = u2[3]
        local u1450 = u2[3]
        local u1327 = u2[14]
        local u740 = u2[4]
        local u691 = u2[13]
        local u1084 = u2[17]
        local u1107 = u2[18]
        local u1392 = u2[19]
        local u1421 = u2[20]
        local v3 = u2[21]
        local v4 = u2[22]
        local v5 = u2[23]

        debug.profilebegin("gettime")

        local u813 = TrajectoryShared.simTickAt(u0[2])
        local u842 = 0
        local u871 = math.floor(2 / TrajectoryShared.SIM_DT)
        local v6 = math.clamp((SyncedPhysicsClock:GetTime()) - u0[2], 0, 2)

        debug.profileend()

        local Parent = u2[15]

        if Parent and Parent.Parent and not Parent:IsA("BasePart") then
            Parent = Parent.Parent
        end

        local Parent_2 = u2[5]

        if Parent_2 and Parent_2.Parent and not Parent_2:IsA("BasePart") then
            Parent_2 = Parent_2.Parent
        end

        local u958 = 0
        local u987 = 0
        local u1269 = RoPID.new(u1327.X, u1327.Y, u1327.Z)
        local u1298 = RoPID.new(u1327.X, u1327.Y, u1327.Z)
        local u678 = u2[1]
        local u1228 = u2[6]

        if not u691 then
            return
        end

        local ATGMType = u691:FindFirstChild("ATGMType")
        local v7 = ATGMType
            and game.ReplicatedStorage.VehicleModuleScripts.ATGMTypes:FindFirstChild(ATGMType.Value)

        if not v7 then
            return
        end

        local u590 = makeShell(u1031, v7)

        for k, v in pairs(u691:GetAttributes()) do
            if not TrajectoryShared.LOFT_ATTRS_TEMPLATE_ONLY[k] and u590:GetAttribute(k) == nil then
                u590:SetAttribute(k, v)
            end
        end

        if not u590:FindFirstChild("aov") then
            v1 = Instance.new("ObjectValue", u590)
            v1.Name = "aov"
        end

        if not u590:FindFirstChild("aoov") then
            v1 = Instance.new("CFrameValue", u590)
            v1.Name = "aoov"
        end

        if u590:GetAttribute("ir") then
            debug.profilebegin("processir")

            u5 = if not v4 then
                u139.new()
            else
                if not v5 then u139.new() else u139.new(
                    nil,
                    {targetList = v4, bestpos = v5}
                )
            u5.debug = true

            debug.profileend()
        end

        u590.aov.Value = u1084
        local aoov = u590.aoov
        local v8 = u1107 or CFrame.new()
        aoov.Value = v8

        u590:SetAttribute("uid", v3)
        u590:SetAttribute("isatgm", true)
        u590:SetAttribute("InterceptHP", (tonumber(u2[4]) or 0) * TrajectoryShared.INTERCEPT_HP_PER_MM)

        local Name_2 = if not u6 or typeof(u6.Name) ~= "string" then
            nil
        else
            u6:GetAttribute("OnFoot") and u6.Name
                or #u6.Name > 7 and u6.Name:sub(8) or nil
        v4 = Name_2 and game.Players:FindFirstChild(Name_2) or nil

        if v4 and v4.Team then
            u590:SetAttribute("ownerTeam", v4.Team.Name)
        end

        u590:SetAttribute("GravLaunchAlt", u2[3].Y)

        v5 = u2[24]

        if typeof(v5) == "Vector3" then
            u590:SetAttribute("LaunchAim_X", v5.X)
            u590:SetAttribute("LaunchAim_Y", v5.Y)
            u590:SetAttribute("LaunchAim_Z", v5.Z)
        end

        v5 = u119[v3]

        if v5 then
            u119[v3] = nil
            u590.aov.Value = v5.ao
            local aoov_2 = u590.aoov
            local aoo = v5.aoo or CFrame.new()
            aoov_2.Value = aoo

            u590:SetAttribute("aouAuthoritative", true)

            if v5.ao == nil and u590:GetAttribute("SeekerType") == "SARH" then
                u590:SetAttribute("GoneDumb", true)

                if typeof(v5.aoo) == "CFrame" and u590:GetAttribute("GoneDumbPose") == nil then
                    u590:SetAttribute("GoneDumbPose", v5.aoo)
                end
            end
        end

        local u760 = nil
        local u1120 = nil
        local u1024 = nil

        if v7 then
            u760 = v7:GetAttribute("IRCCM")
            u1120 = v7:GetAttribute("IgnoreSmoke")
            u1024 = v7:GetAttribute("SeekerType") == "TV"
        end

        local u1488 = not u590:FindFirstChild("Cable")
        local u1240 = 0
        local u1132 = 0
        local u999 = 0
        local u1011 = 0
        local u1198 = u2[7]
        local u1476 = u2[10]
        local u782 = v6
        local ActivationTime = u691:FindFirstChild("ActivationTime")
        local Value_2 = ActivationTime and ActivationTime.Value or 0
        local v9 = u691:FindFirstChild("LaunchVelocity")
        local Value_3 = v9 and v9.Value or 0
        local v10, v11 = TrajectoryShared.pitchOverEject(u590, Value_3, Value_2, u1031)
        local u615 = v10
        local u619 = v11
        local u500 = nil

        if u590:GetAttribute("PitchOver") then
            u500 = {}

            for i, i2 in ipairs(u590:GetDescendants()) do
                if i2:IsA("Trail") then
                    if i2.Enabled then
                        i2.Enabled = false
                        table.insert(u500, i2)
                    end
                elseif i2:IsA("Beam") and i2.Enabled then
                    i2.Enabled = false
                    table.insert(u500, i2)
                end
            end
        end

        TrajectoryShared.detLaunch("replica", v3, u2[3], u1031, u1198, u615, u619)

        if not v7 then
            u585 = 2
        else
            u585 = v7:GetAttribute("AccelTime")

            if not u585 then
                u585 = 2
            end
        end

        local function burnoutFx() -- Line: 753; upvalues: u590 (val)
            if u590 and u590.Parent then
                local v1
                local MotorFx = u590:FindFirstChild("MotorFx", true)

                if MotorFx then
                    MotorFx.Enabled = false
                end

                for i, v in ipairs({"RocketMotor", "BoostMotor"}) do
                    local u30 = u590:FindFirstChild(v, true)

                    if u30 and u30:IsA("Sound") and u30.Playing then
                        v1 = (game:GetService("TweenService")):Create(
                            u30,
                            TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                            {Volume = 0}
                        )
                        v1:Play()

                        v1.Completed:Connect(function() -- Line: 767; upvalues: u30 (val)
                            if u30.Parent then
                                u30.Playing = false
                            end
                        end)
                    end
                end
            end
        end

        if not u590:GetAttribute("PitchOver") then
            task.delay(
                math.max(u619 - v6, 0),
                function() -- Line: 794; upvalues: u590 (val)
                    if u590 and u590.Parent then
                        local MotorFx = u590:FindFirstChild("MotorFx", true)

                        if MotorFx then
                            MotorFx.Enabled = true
                        end
                    end
                end
            )

            task.delay(math.max(u619 + u585 - v6, 0), burnoutFx)
        else
            local u596 = false

            local function relightFx()
                -- Line: 777
                -- upvalues: u596 (ref), u590 (val), u500 (ref), u585 (val), burnoutFx (val)
                if not u596 and u590.Parent then
                    u596 = true
                    local MotorFx = u590:FindFirstChild("MotorFx", true)

                    if MotorFx then
                        MotorFx.Enabled = true
                    end

                    local RocketMotor = u590:FindFirstChild("RocketMotor", true)

                    if RocketMotor and RocketMotor:IsA("Sound") then
                        RocketMotor.Playing = true
                    end

                    if u500 then
                        for i, v in ipairs(u500) do
                            if v.Parent then
                                v.Enabled = true
                            end
                        end
                    end

                    task.delay(u585, burnoutFx)
                end
            end

            ;(u590:GetAttributeChangedSignal("PO_DONE")):Connect(relightFx)
            task.delay(math.max(u619 + TrajectoryShared.pitchOverHoldCap(u590, u615) - v6, 0), relightFx)
        end

        local u651 = true
        local u710 = {}
        local u680 = u678
        local u682 = u2[16]
        local u683 = nil
        local u696 = u691:GetAttribute("ArmDistance") or 0
        local u701 = u691:GetAttribute("FuseRadius") or 0
        local u766 = {}
        local u705 = false

        if u701 > 0 then
            u710 = collectProxyTargets(u682)
        end

        local v12, v13 = collectAPSSystems(u682, u740, 75)
        local u746 = v12
        local u747 = v13

        if u691.Name == "ATGM" and not u760 then
            u766 = collectIRCM(u682, CollectionService)
        end

        task.defer(function()
            -- Line: 829
            -- upvalues: u39 (upval), u4 (upval), RunService (upval), u590 (val), u44 (upval), u782 (ref), u651 (ref)
            -- upvalues: TrajectoryShared (upval), SyncedPhysicsClock (upval), u813 (ref), u842 (ref), u871 (val)
            -- upvalues: u3 (upval), u900 (ref), u929 (ref), u958 (ref), u987 (ref), u999 (ref), u1011 (ref)
            -- upvalues: u1024 (ref), u760 (ref), calculateIRCMEffect (upval), u1031 (val), u766 (ref), Parent_2 (ref)
            -- upvalues: u15 (upval), u1084 (val), segmentRay (upval), u1107 (val), u1120 (ref), segmentRay2 (upval)
            -- upvalues: CollectionService (upval), u1132 (ref), u680 (ref), u1163 (ref), u1192 (ref)
            -- upvalues: getPosatTime_2 (upval), u2 (upval), u1198 (val), u678 (val), u1228 (val), u1240 (ref)
            -- upvalues: u1269 (val), u1298 (val), u1327 (val), Parent (ref), u619 (ref), u615 (ref), u691 (val)
            -- upvalues: u1392 (val), u1421 (val), u73 (upval), LocalPlayer (upval), u1450 (ref), u19 (upval)
            -- upvalues: u32 (upval), checkProxyFuse (upval), u710 (ref), u701 (val), u696 (val), u682 (val), u683 (ref)
            -- upvalues: u705 (ref), u746 (ref), u747 (ref), checkAPS (upval), u740 (val), u1476 (ref), u1488 (val)
            u39 = u39 + 1
            u4 = RunService.Heartbeat:Connect(function(a1)
                -- Line: 832
                -- upvalues: u590 (upval), u4 (upval), u44 (upval), u782 (upval), u651 (upval), TrajectoryShared (upval)
                -- upvalues: SyncedPhysicsClock (upval), u813 (upval), u842 (upval), u871 (upval), u3 (upval)
                -- upvalues: u900 (upval), u929 (upval), u958 (upval), u987 (upval), u999 (upval), u1011 (upval)
                -- upvalues: u1024 (upval), u760 (upval), calculateIRCMEffect (upval), u1031 (upval), u39 (upval)
                -- upvalues: u766 (upval), Parent_2 (upval), u15 (upval), u1084 (upval), segmentRay (upval)
                -- upvalues: u1107 (upval), u1120 (upval), segmentRay2 (upval), CollectionService (upval), u1132 (upval)
                -- upvalues: u680 (upval), u1163 (upval), u1192 (upval), getPosatTime_2 (upval), u2 (upval)
                -- upvalues: u1198 (upval), u678 (upval), u1228 (upval), u1240 (upval), u1269 (upval), u1298 (upval)
                -- upvalues: u1327 (upval), Parent (upval), u619 (upval), u615 (upval), u691 (upval), u1392 (upval)
                -- upvalues: u1421 (upval), u73 (upval), LocalPlayer (upval), u1450 (upval), u19 (upval), u32 (upval)
                -- upvalues: checkProxyFuse (upval), u710 (upval), u701 (upval), u696 (upval), u682 (upval)
                -- upvalues: u683 (upval), u705 (upval), u746 (upval), u747 (upval), checkAPS (upval), u740 (upval)
                -- upvalues: u1476 (upval), u1488 (upval)
                if u590 and u590.Parent then
                    local SIM_DT, Value, Value_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13

                    if workspace:FindFirstChild("debug2") then
                        workspace.debug2.CFrame = u590.CFrame
                    end

                    u782 = u782 + a1

                    if not u651 then
                        return
                    end

                    local v14 = (TrajectoryShared.simTickAt(SyncedPhysicsClock:GetTime())) - u813
                        - u842

                    if v14 < -TrajectoryShared.SIM_CLOCK_REBASE_TICKS then
                        u813 = (TrajectoryShared.simTickAt(SyncedPhysicsClock:GetTime())) - u842
                        v14 = 0
                    end

                    local v15 = 0
                    local v16 = math.clamp(v14, v15, u842 == 0 and u871 or TrajectoryShared.SIM_MAX_STEPS_PER_FRAME)
                    local v17 = v9 and v16 > 1
                    u3 = v17

                    if v16 <= 0 then
                        if u842 > 0 and u44[u590] then
                            local applyMissileVisuals = TrajectoryShared.applyMissileVisuals
                            v15 = u590
                            v10 = u900
                            v11 = u929
                            v12 = u958
                            v13 = u987
                            v1 = u999
                            local v18 = u1011
                            v2 = u44[u590]

                            applyMissileVisuals(v15, v10, v11, v12, v13, v1, v18, u590:GetAttribute("AccelTime") or 0, v2, a1)
                        end

                        return
                    end

                    if not u1024 then
                        local Attribute_2 = u590:GetAttribute("SeekerType")
                        v17 = if Attribute_2 == "ARH" or Attribute_2 == "ARM" then
                            1
                        else
                            if Attribute_2 ~= "SARH" then
                                if not u760 then
                                    calculateIRCMEffect(u590.Position, u1031, u39, u766, Parent_2, u15)
                                else
                                    1
                            else
                                1
                    else
                        v14 = tonumber((u590:GetAttribute("SeekerArm"))) or 4

                        if not (u1011 <= v14) then
                            local aov = u590:FindFirstChild("aov") and u590.aov.Value
                            v17 = TrajectoryShared.calculateTVLockQuality(u590, aov)
                        else
                            v17 = 1
                        end
                    end

                    if u590 then
                        if not u590:FindFirstChild("aov") then
                            v11 = Instance.new("ObjectValue", u590)
                            v11.Name = "aov"
                        end

                        if not u590:FindFirstChild("aoov") then
                            v11 = Instance.new("CFrameValue", u590)
                            v11.Name = "aoov"
                        end
                    end

                    if not u1084 then
                        if u590:GetAttribute("LaserGuided") then
                            debug.profilebegin("obstruction3")

                            v15 = segmentRay2(u929, Parent_2.Position + Parent_2.CFrame.LookVector * 17850, CollectionService:GetTagged("SmokeObj"), u590:GetAttribute("IgnoreSmoke") or false)
                                or segmentRay2(u929, Parent_2.Position, CollectionService:GetTagged("SmokeObj"), u590:GetAttribute("IgnoreSmoke") or false)
                        else
                            debug.profilebegin("obstruction2")

                            v15 = segmentRay(
                                u929,
                                Parent_2.Position,
                                {workspace.Vehicles, workspace.VehiclesSim},
                                u590:GetAttribute("IgnoreSmoke") or false
                            )
                        end

                        debug.profileend()

                        if not v15 or not v15:HasTag("SmokeObj") then
                            if not v15 then end
                        elseif not u1120 then
                        end
                    else
                        debug.profilebegin("obstruction1")

                        v11 = segmentRay
                        local CFrame_2 = u1084.CFrame
                        local Position = (CFrame_2 * (u1107 or CFrame.new())).Position
                        v1 = {workspace.Vehicles, workspace.VehiclesSim, u1084}
                        v15 = v11(u929, Position, v1, u590:GetAttribute("IgnoreSmoke") or false)

                        if not v15 or not v15:HasTag("SmokeObj") then
                            if not v15 then end
                        elseif not u1120 then
                        end

                        debug.profileend()
                    end

                    if not u590:FindFirstChild("Smoke") then
                        return
                    end

                    local v19 = a1

                    for i = 1, v16 do
                        u842 = u842 + 1
                        u1011 = u842 * TrajectoryShared.SIM_DT
                        u1132 = u1011
                        v2 = getPosatTime_2
                        v3 = u2[3]
                        SIM_DT = TrajectoryShared.SIM_DT
                        Value = u590 and u590:FindFirstChild("aov") and u590.aov.Value or nil
                        Value_2 = u590 and u590:FindFirstChild("aoov") and u590.aoov.Value
                            or CFrame.new()
                        v2, v3, v4, v5, v6, v7, v8 = v2(v3, u1132, u1031, u900, u1198, u678, u1228, u929, SIM_DT, u1240, u1269, u1298, u1011, v15, u958, u987, u1327, Parent, u619, u615, u590, Value, Value_2, u691, u1392, u1421, v17, u1163, u1192)
                        u680 = v6
                        u1163 = v7
                        u1192 = v8
                        v11 = v3
                        v12 = v4
                        v13 = v5

                        if not v2 then
                            break
                        end

                        if v11 then
                            u958 = v11
                        end

                        if v12 then
                            u987 = v12
                        end

                        if v13 then
                            u900 = v13
                        end
                    end

                    u3 = false

                    if not u929 then
                        u4:Disconnect()

                        local u541 = u590
                        debug.profilebegin("destroyatgm")

                        task.spawn(function() -- Line: 538; upvalues: u541 (val), u73 (upval), LocalPlayer (upval)
                            if not u541:FindFirstChild("Attachment") then
                                u541:Destroy()
                                return
                            end

                            u541.Transparency = 1
                            local _next = next
                            local Children, Children_2 = u541:GetChildren()

                            for k, v in _next, Children, Children_2 do
                                if not v:IsA("Trail") then
                                    v:Destroy()
                                end
                            end

                            u541:SetAttribute("Exploded", true)

                            if u541:FindFirstChild("Smoke") then
                                local Lifetime = u541.Smoke.Lifetime
                                local Cable = u541:FindFirstChild("Cable")

                                if Cable then
                                    Lifetime = math.max(u541.Smoke.Lifetime, Cable.Lifetime)
                                end

                                if u73 and u73.shells and table.find(u73.shells, u541) then
                                    table.remove(u73.shells, table.find(u73.shells, u541))

                                    if u541:FindFirstChild("MAW") then
                                        u541.MAW:Destroy()
                                    end

                                    if #u73.shells == 0 then
                                        LocalPlayer.PlayerGui.Warnings.warning.Visible = false

                                        if LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND") then
                                            LocalPlayer.PlayerGui.Warnings.MAW_SOUND:Destroy()
                                        end
                                    end
                                end

                                task.delay(
                                    Lifetime,
                                    function() -- Line: 570; upvalues: u541 (upval)
                                        u541:Destroy()
                                    end
                                )
                            end
                        end)

                        debug.profileend()

                        return
                    end

                    if v9 and v16 > 1 then
                        u1450 = u929
                        u1240 = (u929 - u2[3]).Magnitude
                        u590.CFrame = CFrame.new(u929, u929 + u900)

                        return
                    end

                    v2 = u590
                    v13 = (u2[1] - (v2:GetAttribute("speedreduction") or 0)) * 3.57 * u2[2] + u1198
                    v12 = (u929 - u1450).Unit * v13.Magnitude * v19
                    u590.AssemblyLinearVelocity = v12.Unit * u680
                    u19 = Ray.new(u1450, u929 - u1450)
                    v13 = workspace:Raycast(u1450, u929 - u1450, u32)
                    local Instance_2 = v13 and v13.Instance
                    local Position_4 = v13 and v13.Position or u929
                    u1240 = (Position_4 - u2[3]).Magnitude

                    if (checkProxyFuse(u929, u1450, u710, u701, u1240, u696, u691, u682, Instance_2))
                        and not u683 then
                        u683 = true
                        local u688 = u590

                        debug.profilebegin("destroyatgm")

                        task.spawn(function() -- Line: 538; upvalues: u688 (val), u73 (upval), LocalPlayer (upval)
                            if not u688:FindFirstChild("Attachment") then
                                u688:Destroy()
                                return
                            end

                            u688.Transparency = 1
                            local _next = next
                            local Children, Children_2 = u688:GetChildren()

                            for k, v in _next, Children, Children_2 do
                                if not v:IsA("Trail") then
                                    v:Destroy()
                                end
                            end

                            u688:SetAttribute("Exploded", true)

                            if u688:FindFirstChild("Smoke") then
                                local Lifetime = u688.Smoke.Lifetime
                                local Cable = u688:FindFirstChild("Cable")

                                if Cable then
                                    Lifetime = math.max(u688.Smoke.Lifetime, Cable.Lifetime)
                                end

                                if u73 and u73.shells and table.find(u73.shells, u688) then
                                    table.remove(u73.shells, table.find(u73.shells, u688))

                                    if u688:FindFirstChild("MAW") then
                                        u688.MAW:Destroy()
                                    end

                                    if #u73.shells == 0 then
                                        LocalPlayer.PlayerGui.Warnings.warning.Visible = false

                                        if LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND") then
                                            LocalPlayer.PlayerGui.Warnings.MAW_SOUND:Destroy()
                                        end
                                    end
                                end

                                task.delay(
                                    Lifetime,
                                    function() -- Line: 570; upvalues: u688 (upval)
                                        u688:Destroy()
                                    end
                                )
                            end
                        end)

                        debug.profileend()
                        u4:Disconnect()

                        u651 = false

                        return
                    end

                    if not u705 then
                        local u793, v20, v21, v22
                        debug.profilebegin("aps")

                        for k, v in next, u746 do
                            v13 = u747[k]
                            v4 = checkAPS
                            v6 = u782
                            v7 = u740
                            v20 = u929
                            v21 = u680
                            v22 = u2[11]
                            v4 = v4(v, v6, v7, 75, v20, v21, v12, v13, v22, u590, u691, u701, u19)

                            if v4 then
                                if u691.Name ~= "HE" and u691.Name ~= "HESH" then
                                    if not u590:GetAttribute("Kinetic") and u691.Name == "ATGM" then
                                        u793 = u590
                                        debug.profilebegin("destroyatgm")

                                        task.spawn(function()
                                            -- Line: 538
                                            -- upvalues: u793 (val), u73 (upval), LocalPlayer (upval)
                                            if not u793:FindFirstChild("Attachment") then
                                                u793:Destroy()
                                                return
                                            end

                                            u793.Transparency = 1
                                            local _next = next
                                            local Children, Children_2 = u793:GetChildren()

                                            for k, v in _next, Children, Children_2 do
                                                if not v:IsA("Trail") then
                                                    v:Destroy()
                                                end
                                            end

                                            u793:SetAttribute("Exploded", true)

                                            if u793:FindFirstChild("Smoke") then
                                                local Lifetime = u793.Smoke.Lifetime
                                                local Cable = u793:FindFirstChild("Cable")

                                                if Cable then
                                                    Lifetime = math.max(u793.Smoke.Lifetime, Cable.Lifetime)
                                                end

                                                if u73
                                                    and u73.shells
                                                    and table.find(u73.shells, u793) then
                                                    table.remove(u73.shells, table.find(u73.shells, u793))

                                                    if u793:FindFirstChild("MAW") then
                                                        u793.MAW:Destroy()
                                                    end

                                                    if #u73.shells == 0 then
                                                        LocalPlayer.PlayerGui.Warnings.warning.Visible = false

                                                        if LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND") then
                                                            LocalPlayer.PlayerGui.Warnings.MAW_SOUND:Destroy()
                                                        end
                                                    end
                                                end

                                                task.delay(
                                                    Lifetime,
                                                    function() -- Line: 570; upvalues: u793 (upval)
                                                        u793:Destroy()
                                                    end
                                                )
                                            end
                                        end)

                                        debug.profileend()
                                        u4:Disconnect()

                                        u651 = false
                                        debug.profileend()

                                        return
                                    end

                                    if u691.Name ~= "HEAT" then
                                        u1476 = if u691.Name == "AP" then
                                            math.clamp(u740 / 80 * u1476, 0, u1476)
                                        else
                                            if u691.Name == "APFSDS" or u590:GetAttribute("Kinetic") then
                                                math.clamp(u740 / (u740 + 20) * u1476, 0, u1476)
                                            else
                                                if u691.Name ~= "APDS" then
                                                    math.clamp(u740 / 110 * u1476, 0, u1476)
                                                else
                                                    math.clamp(u740 / (u740 + 20) * u1476, 0, u1476)
                                        u705 = true
                                        break
                                    end
                                end

                                u793 = u590
                                debug.profilebegin("destroyatgm")

                                task.spawn(function()
                                    -- Line: 538
                                    -- upvalues: u793 (val), u73 (upval), LocalPlayer (upval)
                                    if not u793:FindFirstChild("Attachment") then
                                        u793:Destroy()
                                        return
                                    end

                                    u793.Transparency = 1
                                    local _next = next
                                    local Children, Children_2 = u793:GetChildren()

                                    for k, v in _next, Children, Children_2 do
                                        if not v:IsA("Trail") then
                                            v:Destroy()
                                        end
                                    end

                                    u793:SetAttribute("Exploded", true)

                                    if u793:FindFirstChild("Smoke") then
                                        local Lifetime = u793.Smoke.Lifetime
                                        local Cable = u793:FindFirstChild("Cable")

                                        if Cable then
                                            Lifetime = math.max(u793.Smoke.Lifetime, Cable.Lifetime)
                                        end

                                        if u73
                                            and u73.shells
                                            and table.find(u73.shells, u793) then
                                            table.remove(u73.shells, table.find(u73.shells, u793))

                                            if u793:FindFirstChild("MAW") then
                                                u793.MAW:Destroy()
                                            end

                                            if #u73.shells == 0 then
                                                LocalPlayer.PlayerGui.Warnings.warning.Visible = false

                                                if LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND") then
                                                    LocalPlayer.PlayerGui.Warnings.MAW_SOUND:Destroy()
                                                end
                                            end
                                        end

                                        task.delay(
                                            Lifetime,
                                            function() -- Line: 570; upvalues: u793 (upval)
                                                u793:Destroy()
                                            end
                                        )
                                    end
                                end)

                                debug.profileend()
                                u4:Disconnect()

                                u651 = false
                                debug.profileend()

                                return
                            end
                        end

                        debug.profileend()
                    end

                    u1450 = Position_4

                    if u1488 then
                        u999 = u999 + v19 * 2 * 3.141592653589793 * 5
                    end

                    v12 = u44[u590]

                    if not v12 then
                        u44[u590] = {}
                    end

                    v10 = u900
                    TrajectoryShared.applyMissileVisuals(u590, v10, u929, u958, u987, u999, u1011, u590:GetAttribute("AccelTime") or 0, v12, v19)

                    u1450 = u929
                    v1 = u1240

                    if not (u2[8] < v1) and not Instance_2 then
                        return
                    end

                    u651 = false
                    local u874 = u590

                    debug.profilebegin("destroyatgm")

                    task.spawn(function() -- Line: 538; upvalues: u874 (val), u73 (upval), LocalPlayer (upval)
                        if not u874:FindFirstChild("Attachment") then
                            u874:Destroy()
                            return
                        end

                        u874.Transparency = 1
                        local _next = next
                        local Children, Children_2 = u874:GetChildren()

                        for k, v in _next, Children, Children_2 do
                            if not v:IsA("Trail") then
                                v:Destroy()
                            end
                        end

                        u874:SetAttribute("Exploded", true)

                        if u874:FindFirstChild("Smoke") then
                            local Lifetime = u874.Smoke.Lifetime
                            local Cable = u874:FindFirstChild("Cable")

                            if Cable then
                                Lifetime = math.max(u874.Smoke.Lifetime, Cable.Lifetime)
                            end

                            if u73 and u73.shells and table.find(u73.shells, u874) then
                                table.remove(u73.shells, table.find(u73.shells, u874))

                                if u874:FindFirstChild("MAW") then
                                    u874.MAW:Destroy()
                                end

                                if #u73.shells == 0 then
                                    LocalPlayer.PlayerGui.Warnings.warning.Visible = false

                                    if LocalPlayer.PlayerGui.Warnings:FindFirstChild("MAW_SOUND") then
                                        LocalPlayer.PlayerGui.Warnings.MAW_SOUND:Destroy()
                                    end
                                end
                            end

                            task.delay(
                                Lifetime,
                                function() -- Line: 570; upvalues: u874 (upval)
                                    u874:Destroy()
                                end
                            )
                        end
                    end)

                    debug.profileend()
                    u4:Disconnect()

                    u44[u590] = nil

                    return
                end

                u4:Disconnect()

                u44[u590] = nil
            end)

            task.delay(
                u590:GetAttribute("Lifetime") or 20,
                function() -- Line: 1039; upvalues: u4 (upval), u44 (upval), u590 (upval)
                    u4:Disconnect()

                    u44[u590] = nil
                end
            )
        end)
    end)
end)