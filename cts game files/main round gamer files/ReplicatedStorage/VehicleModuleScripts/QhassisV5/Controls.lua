-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.QhassisV5.Controls
-- Decompile time: 47.49 ms

local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")

local function repairingAlly() -- Line: 4; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer
    local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
    local v1 = PlayerGui and PlayerGui:FindFirstChild("ownNotif")
    local v2 = false

    if v1 ~= nil then
        v2 = v1:FindFirstChild("UnOtherRepairLabel") ~= nil
    end

    return v2
end

local u11 = {}
u11.__index = u11

function u11.new() -- Line: 16; upvalues: u11 (val)
    local v1 = setmetatable(
        {},
        u11
    )
    v1.targetSpd = 0
    v1.maxSpd = 999
    v1.minSpd = -999
    v1._body = nil
    v1._chassis = nil
    v1.speedControlled = {}
    v1._processedBail = false
    v1._bailConn = nil
    v1._ccImg = nil
    v1._prevThrottle = 0
    v1._physics = nil
    v1._cruiseThrottle = 0
    v1._cruiseBrake = 0
    v1.inWater = false
    v1._baseMinSpd = -999
    v1._baseMaxSpd = 999
    v1.hullAimSupported = false
    v1.trueHullAim = false
    v1.hullAimActive = false
    v1.hullAimFrozen = false
    v1.outputTurn = 0
    v1.frozenElevation = nil
    v1.elevLimits = {-0.08726646259971647, 0.08726646259971647}
    v1._gyroBrickVt = nil
    v1._gyroBrickHz = nil
    v1._hullAimGui = nil
    v1._elevAO = nil
    v1._elevAttach = nil

    return v1
end

function u11.setup(a1, a2, a3) -- Line: 52; types: a1: table, a2: userdata, a3: userdata
    a1._body = a3
    a1._chassis = a2

    a1:initBailFailsafe()
    a1:initSpeedControlled()
end

function u11:initSpeedControlled() -- Line: 59
    self.speedControlled = {}
end

function u11.stepSpeedControlled(a1) -- Line: 63
end

function u11:initBailFailsafe() -- Line: 66
    local _chassis = self._chassis

    if not _chassis then
        return
    end

    local RunService = game:GetService("RunService")

    if not RunService:IsClient() then
        return
    end

    local v1 = RunService.RenderStepped:Connect(function() -- Line: 73; upvalues: self (val), _chassis (val)
        if self._processedBail or not _chassis.Parent then
            return
        end

        local _body = self._body or _chassis.PrimaryPart

        if not _body or -375 < _body.Position.Y then
            return
        end

        self._processedBail = true

        for i, v in ipairs(_chassis:GetDescendants()) do
            if v:IsA("BasePart") then
                v.Anchored = true
            end
        end

        if _chassis:GetAttribute("Dead") ~= true then
            if shared.fkeyhb then
                shared.fkeyhb:Disconnect()
            end

            if shared.fkeyhb2 then
                shared.fkeyhb2:Disconnect()
            end

            if shared.jkeyhb then
                shared.jkeyhb:Disconnect()
            end

            local Bail = game.ReplicatedStorage:FindFirstChild("Bail")

            if Bail then
                Bail:FireServer()
            end
        end
    end)

    if shared.chassisConns then
        table.insert(shared.chassisConns, v1)
    end

    self._bailConn = v1
end

function u11.initCruise(a1, a2) -- Line: 103
    a1._physics = a2

    if a2 then
        a1.minSpd = -a2.MAX_SPEED
        a1.maxSpd = a2.MAX_REVERSE_SPEED
    end

    a1._baseMinSpd = a1.minSpd
    a1._baseMaxSpd = a1.maxSpd
    local spdlbl = shared.spdlbl

    if spdlbl then
        a1._ccImg = spdlbl:FindFirstChildWhichIsA("ImageLabel")
    end

    local __G = _G

    function __G.cruisecontrolup() -- Line: 118; upvalues: a1 (val)
        if _G.controllingdrone then
            return
        end

        if shared.zoomed and shared.zoomed.Value then
            return
        end

        if a1.targetSpd == 0 then
            a1.targetSpd = math.clamp(-(a1:_getForwardSpeed()), a1.minSpd, a1.maxSpd)
        end

        while _G.keybindSystem do
            if not _G.keybindSystem:isActionActive("cruisecontrolup") then
                break
            end

            if a1._chassis and a1._chassis:IsDescendantOf(workspace) then
                a1.targetSpd = math.floor((math.clamp(a1.targetSpd - 1, a1.minSpd, a1.maxSpd)) + 0.5)
                a1:_updateCCGui()
                task.wait(0.02)
                continue
            end

            return
        end
    end

    local __G_2 = _G

    function __G_2.cruisecontroldown() -- Line: 133; upvalues: a1 (val)
        if _G.controllingdrone then
            return
        end

        if shared.zoomed and shared.zoomed.Value then
            return
        end

        if a1.targetSpd == 0 then
            a1.targetSpd = math.clamp(-(a1:_getForwardSpeed()), a1.minSpd, a1.maxSpd)
        end

        while _G.keybindSystem do
            if not _G.keybindSystem:isActionActive("cruisecontroldown") then
                break
            end

            if a1._chassis and a1._chassis:IsDescendantOf(workspace) then
                a1.targetSpd = math.floor((math.clamp(a1.targetSpd + 1, a1.minSpd, a1.maxSpd)) + 0.5)
                a1:_updateCCGui()
                task.wait(0.02)
                continue
            end

            return
        end
    end

    local function roundToNearest50(a1) -- Line: 148
        return math.floor((a1 + 25) / 50) * 50
    end

    local __G_3 = _G

    function __G_3.sightrangeup() -- Line: 152; upvalues: a1 (val)
        if shared.zoomed and shared.zoomed.Value and shared.sightVal then
            local sightVal_3
            local sightVal = shared.sightVal
            sightVal.Value = math.clamp(math.floor((shared.sightVal.Value + 50 + 25) / 50) * 50, 0, 5000)

            task.wait(0.1)

            while _G.keybindSystem do
                if not _G.keybindSystem:isActionActive("sightrangeup") then
                    break
                end

                if a1._chassis and a1._chassis:IsDescendantOf(workspace) then
                    sightVal_3 = shared.sightVal
                    sightVal_3.Value = math.clamp(math.floor((shared.sightVal.Value + 50 + 25) / 50) * 50, 0, 5000)

                    task.wait(0.02)
                    continue
                end

                return
            end
        end
    end

    local __G_4 = _G

    function __G_4.sightrangedown() -- Line: 164; upvalues: a1 (val)
        if shared.zoomed and shared.zoomed.Value and shared.sightVal then
            local sightVal_3
            local sightVal = shared.sightVal
            sightVal.Value = math.clamp(math.floor((shared.sightVal.Value + -50 + 25) / 50) * 50, 0, 5000)

            task.wait(0.1)

            while _G.keybindSystem do
                if not _G.keybindSystem:isActionActive("sightrangedown") then
                    break
                end

                if a1._chassis and a1._chassis:IsDescendantOf(workspace) then
                    sightVal_3 = shared.sightVal
                    sightVal_3.Value = math.clamp(math.floor((shared.sightVal.Value + -50 + 25) / 50) * 50, 0, 5000)

                    task.wait(0.02)
                    continue
                end

                return
            end
        end
    end
end

function u11.initHullAim(a1) -- Line: 177
    local v1
    local _chassis = a1._chassis

    if not _chassis then
        return
    end

    local HullStr = _chassis:FindFirstChild("HullStr")
    local v2 = nil

    if HullStr and HullStr:IsA("StringValue") and HullStr.Value ~= "" then
        local Hull = _chassis:FindFirstChild("Hull")

        if Hull then
            v2 = Hull:FindFirstChild(HullStr.Value)
        end
    end

    if not v2 then
        return
    end

    if not (v2:GetAttribute("HullAim") == true) then
        return
    end

    a1.hullAimSupported = true
    shared.isHullAim = true
    local v3 = v2:GetAttribute("TD") == true
    v2 = 999
    local TurretStr = _chassis:FindFirstChild("TurretStr")

    if TurretStr then
        local Turret = _chassis:FindFirstChild("Turret")

        if Turret then
            v1 = Turret:FindFirstChild(TurretStr.Value)

            if v1 then
                local Config = v1:FindFirstChild("Config")

                if Config then
                    local HzLimits = Config:FindFirstChild("HzLimits")

                    if HzLimits and HzLimits:IsA("StringValue") then
                        v2 = tonumber((string.split(HzLimits.Value, ","))[2]) or 999
                    end

                    local VtLimits = Config:FindFirstChild("VtLimits")

                    if VtLimits and VtLimits:IsA("StringValue") then
                        local v4 = string.split(VtLimits.Value, ",")
                        local v5 = tonumber(v4[1])
                        local v6 = tonumber(v4[2])

                        if v5 and v6 then
                            a1.elevLimits = {math.rad(v5), (math.rad(v6))}
                        end
                    end
                end
            end
        end
    end

    a1.trueHullAim = v3 and v2 < 70
    a1.elevLimits = {
        math.max(a1.elevLimits[1], -0.08726646259971647),
        (math.min(a1.elevLimits[2], 0.08726646259971647)),
    }
    local Turret_2 = _chassis:FindFirstChild("Turret")

    if Turret_2 then
        a1._gyroBrickVt = Turret_2:FindFirstChild("GyroPartVt")
        a1._gyroBrickHz = Turret_2:FindFirstChild("GyroPartHz")
    end

    local _body = a1._body

    if _body then
        v2 = _body:FindFirstChild("HullAimAtt")

        if not v2 then
            v2 = Instance.new("Attachment")
            v2.Name = "HullAimAtt"
            v2.Parent = _body
        end

        v3 = Instance.new("AlignOrientation")
        v3.Name = "HullAimAO"
        v3.MaxTorque = 0
        v3.MaxAngularVelocity = 0.17453292519943295
        v3.Responsiveness = 20
        v3.Mode = Enum.OrientationAlignmentMode.OneAttachment
        v3.AlignType = Enum.AlignType.PrimaryAxisPerpendicular
        v3.PrimaryAxis = Vector3.new(0, 1, 0)
        v3.CFrame = _body.CFrame * CFrame.Angles(-1.5707963267948966, 0, 0)
        v3.Attachment0 = v2
        v3.Parent = _body
        a1._elevAO = v3
        a1._elevAttach = v2
        a1._elevAOTorque = 0
    end

    local GuiCreator = require(game.ReplicatedStorage.VehicleModuleScripts.GuiCreator)
    local SSG = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("SSG")

    if SSG then
        local v7 = SSG:FindFirstChild("FrameBox")

        if v7 then
            GuiCreator.createHullAimGui(v7)

            a1._hullAimGui = shared.barTile(v7, "HullAim")

            if a1._hullAimGui then
                v1 = a1._hullAimGui.MouseButton1Click:Connect(function() -- Line: 271
                    shared.BQToggle = not shared.BQToggle
                    require(game.ReplicatedStorage.VehicleModuleScripts.Inputs).toggleHullAimFX()
                end)

                if shared.chassisConns then
                    table.insert(shared.chassisConns, v1)
                end
            end
        end
    end

    print("[QhassisV5] Hull aim initialized:", if not a1.trueHullAim then "vertical only" else "full (traverse+tilt)")

    a1._pidP = 1.33
    a1._pidI = 10
    a1._pidD = 0.1
    a1._aziP = 3
    a1._aziI = 2
    a1._aziD = 0.15
    a1._aziIntegral = 0
    a1._prevDiffAzi = 0
end

function u11.stepHullAim(a1, a2) -- Line: 297; upvalues: Players (val); types: a1: table, a2: number
    local v1
    a1._stepDt = a2

    if not a1.hullAimSupported then
        return
    end

    a1.hullAimActive = shared.BQToggle == true
    a1.hullAimFrozen = shared.hullAimFrozen == true
    local v2 = (shared.leftTrackDestroyedMult or 1) + (shared.rightTrackDestroyedMult or 1)
    local v3 = false

    if a1._chassis then
        local EngineOn = a1._chassis:FindFirstChild("EngineOn")

        if EngineOn and EngineOn:IsA("BoolValue") and not EngineOn.Value then
            v3 = true
        end
    end

    local repairing = true

    if shared.engineMult ~= 0 then
        repairing = true

        if shared.driverMult ~= 0 then
            repairing = true

            if shared.transMult ~= 0 then
                repairing = true

                if v2 ~= 0 then
                    repairing = shared.repairing

                    if not repairing then
                        repairing = true
                        v1 = shared.otherRepairing or 0

                        if not (v1 > 0) then
                            local LocalPlayer = Players.LocalPlayer
                            local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
                            v1 = PlayerGui and PlayerGui:FindFirstChild("ownNotif")
                            repairing = false

                            if v1 ~= nil then
                                repairing = v1:FindFirstChild("UnOtherRepairLabel") ~= nil
                            end

                            if not repairing then
                                repairing = v3 or shared.qfly
                            end
                        end
                    end
                end
            end
        end
    end

    if a1.hullAimActive and not repairing then
        local frozenElevation, v4, v5, v6
        local _body = a1._body

        if not _body then
            return
        end

        v3 = 0
        v2 = 0

        if a1._physics and a1._physics.suspension then
            for i, v in ipairs(a1._physics.suspension.wheels) do
                if not v.fixedWheel then
                    v2 = v2 + 1

                    if v._grounded then
                        v3 = v3 + 1
                    end
                end
            end
        end

        v1 = false

        if v2 > 0 then
            v1 = v3 < v2 / 2
        end

        v3 = 0
        v2 = 0

        if a1._gyroBrickVt then
            local LookVector = _body.CFrame:ToObjectSpace(a1._gyroBrickVt.CFrame).LookVector
            v3 = math.asin((math.clamp(LookVector.Y, -1, 1)))
            v5 = math.sqrt(LookVector.X * LookVector.X + LookVector.Z * LookVector.Z)

            if v5 > 0.0001 then
                v3 = v3 * (-LookVector.Z / v5)
            end
        end

        if a1._gyroBrickHz and a1.trueHullAim then
            local LookVector_2 = a1._gyroBrickHz.BodyGyro
                and a1._gyroBrickHz.BodyGyro.CFrame.LookVector
                or a1._gyroBrickHz.CFrame.LookVector
            local LookVector_3 = _body.CFrame.LookVector
            v5 = math.sqrt(LookVector_3.X * LookVector_3.X + LookVector_3.Z * LookVector_3.Z)
            v6 = math.sqrt(LookVector_2.X * LookVector_2.X + LookVector_2.Z * LookVector_2.Z)

            if v5 > 1e-06 and v6 > 1e-06 then
                v2 = (LookVector_3.Z * LookVector_2.X
                    - LookVector_3.X * LookVector_2.Z)
                    / (v5 * v6)
            end
        end

        local v7 = a1._pidP or 1.33
        v5 = a1._pidI or 10
        v6 = a1._pidD or 0.1
        local v8 = math.min(a2, 0.05)
        a1._elevIntegral = a1._elevIntegral or 0
        a1._prevDiffElev = a1._prevDiffElev or 0

        if a1.hullAimFrozen then
            if not a1.frozenElevation then
                a1.frozenElevation = a1._elevIntegral
            end

            a1._prevDiffElev = v3
            frozenElevation = a1.frozenElevation
        else
            a1._elevIntegral = a1._elevIntegral + v3 * v5 * v8
            a1._elevIntegral = math.clamp(a1._elevIntegral, a1.elevLimits[1], a1.elevLimits[2])
            v4 = (v3 - a1._prevDiffElev) / math.max(v8, 0.004166666666666667)
            a1._prevDiffElev = v3
            a1._dbgDerTerm = v4 * v6
            local v9 = math.clamp(v3 * v7 + a1._elevIntegral + v4 * v6, a1.elevLimits[1], a1.elevLimits[2])
            a1._prevElevToUse = a1._prevElevToUse or 0
            v4 = v8 * 0.17453292519943295
            frozenElevation = a1._prevElevToUse
                + math.clamp(v9 - a1._prevElevToUse, -v4, v4)
            a1._prevElevToUse = frozenElevation
            v4 = v9 - frozenElevation

            if v4 ~= 0 then
                a1._elevIntegral = a1._elevIntegral - v4
                a1._elevIntegral = math.clamp(a1._elevIntegral, a1.elevLimits[1], a1.elevLimits[2])
            end

            a1.frozenElevation = nil
        end

        if a1._physics and a1._physics.suspension then
            a1._physics.suspension.hullAimElevation = frozenElevation
        end

        if a1._elevAO and a1._elevAttach and not v1 and not a1.hullAimFrozen then
            a1._elevAttach.CFrame = (CFrame.Angles(0, 1.5707963267948966, 0))
                * CFrame.Angles(0, 0, -v3)
            a1._elevAO.CFrame = _body.CFrame * CFrame.Angles(0, 0, 1.5707963267948966)
            local vehicleMass = a1._physics and a1._physics.vehicleMass
                or _body.AssemblyMass
            v6 = vehicleMass * 80
            v8 = v6 / 0.3
            a1._elevAOTorque = a1._elevAOTorque or 0

            if a1._elevAOTorque < v6 then
                a1._elevAOTorque = a1._elevAOTorque
                    + math.min(v6 - a1._elevAOTorque, v8 * a2)
            end

            a1._elevAO.MaxTorque = a1._elevAOTorque
        end

        if not a1.trueHullAim then
            if a1._physics then
                a1._physics.hullAimTurn = nil
                a1._physics.hullAimAzi = nil
            end

            return
        end

        v7 = shared.steer or 0
        v1 = not (_G.keybindSystem == nil) and _G.keybindSystem:isActionActive("unlockcamera")
            or shared.cLatch == true
        v4 = math.abs(v7)

        if not (v4 < 0.01) or v1 then
            a1.outputTurn = 0
            a1._aziIntegral = 0
            a1._prevDiffAzi = 0
        else
            local v10 = math.min(a2, 0.05)
            v4 = math.abs(v2)

            if not (v4 < 0.17453292519943295) then
                a1._aziIntegral = a1._aziIntegral + v2 * a1._aziI * v10
                a1._aziIntegral = math.clamp(a1._aziIntegral, -1, 1)
                v4 = (v2 - a1._prevDiffAzi) / math.max(v10, 0.004166666666666667)
                a1._prevDiffAzi = v2
                a1.outputTurn = math.clamp(v2 * a1._aziP + a1._aziIntegral + v4 * a1._aziD, -1, 1)
            else
                a1._aziIntegral = a1._aziIntegral * math.max(0, 1 - v10 * 4)
                a1._prevDiffAzi = v2
                a1.outputTurn = 0
            end
        end

        if not a1._physics then
            return
        end

        if v1 then
            a1._physics.hullAimTurn = nil
            a1._physics.hullAimAzi = nil

            return
        end

        v7 = ((shared.leftTrackDestroyedMult or 1) + (shared.rightTrackDestroyedMult or 1)) / 2
        a1._physics.hullAimTurn = -a1.outputTurn * v7 * v7
        a1._physics.hullAimAzi = v2

        return
    end

    a1.outputTurn = 0
    a1._elevIntegral = 0
    a1._prevDiffElev = 0
    a1._aziIntegral = 0
    a1._prevDiffAzi = 0
    a1._prevElevToUse = nil

    if a1._physics and a1._physics.suspension then
        a1._physics.suspension.hullAimElevation = 0
    end

    if a1._physics then
        a1._physics.hullAimTurn = nil
        a1._physics.hullAimAzi = nil
    end

    if a1._elevAO then
        a1._elevAO.MaxTorque = 0
        a1._elevAOTorque = 0
    end

    if a1._elevAttach then
        a1._elevAttach.CFrame = CFrame.identity
    end
end

function u11._logHullAimDebug(a1, a2, a3, a4) -- Line: 505; types: a1: table, a2: number, a3: number, a4: number
    local v1, v2, v3, v4
    a1._dbgT = (a1._dbgT or 0) + a2

    if a1._dbgT < 0.022222222222222223 then
        return
    end

    a1._dbgT = 0
    local _body = a1._body

    if not _body then
        return
    end

    if not a1._dbgHeader then
        a1._dbgHeader = true
        print("HULLAIM,t,spd,elev,diff,meanLen,pitchR,dTerm,integ,vY,aoTq,air,dSpr,predMag")
    end

    local CFrame_2 = _body.CFrame
    local v5 = a1:_getForwardSpeed()
    local Y = _body.AssemblyLinearVelocity.Y
    local v6 = _body.AssemblyAngularVelocity:Dot(CFrame_2.RightVector)
    local v7 = 0
    local v8 = 0
    local v9 = 0
    local v10 = 0
    local v11 = 0
    local v12 = 0
    local v13 = 0

    if not a1._physics or not a1._physics.suspension then
        v2, v4, v3, v1 = a2, a4, a3, a1
    else
        v2, v4, v3, v1 = a2, a4, a3, a1

        for i, v in ipairs(a1._physics.suspension.wheels) do
            if not v.fixedWheel then
                v8 = v8 + 1
                v13 = v13 + v.currentLen

                if v._grounded then
                    v7 = v7 + 1
                end

                if v.localOffset.Z < 0 then
                    v9 = v9 + v.currentLen
                    v10 = v10 + 1
                elseif 0 < v.localOffset.Z then
                    v11 = v11 + v.currentLen
                    v12 = v12 + 1
                end
            end
        end
    end

    v12 = (if not (v10 > 0) then 0 else v9 / v10) - (if not (v12 > 0) then 0 else v11 / v12)
    local Magnitude = (_body.AssemblyLinearVelocity * ((math.min(v2, 0.05)) * 0.5)).Magnitude
    local _print = print
    local format = string.format
    local v14 = os.clock()
    local v15 = v1._dbgDerTerm or 0
    local v16 = v1._elevIntegral or 0
    local v17 = v1._elevAOTorque or 0

    _print(format("HULLAIM,%.3f,%.2f,%.4f,%.4f,%.4f,%.4f,%.4f,%.4f,%.4f,%.0f,%d,%.4f,%.3f", v14, v5, v4, v3, if not (v8 > 0) then 0 else v13 / v8, v6, v15, v16, Y, v17, if not (v8 > 0) then 0 else if not (v7 < v8 / 2) then 0 else 1, v12, Magnitude))
end

function u11:_getForwardSpeed() -- Line: 558
    if not self._body then
        return 0
    end

    return self._body.AssemblyLinearVelocity:Dot(self._body.CFrame.LookVector)
end

function u11:_updateCCGui() -- Line: 563; upvalues: TweenService (val)
    local _ccImg = self._ccImg

    if not _ccImg then
        return
    end

    local v1 = TweenService
    local v2 = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

    if self.targetSpd < 0 then
        v1:Create(
            _ccImg,
            v2,
            {Size = UDim2.new(1, 0, 1, 0)}
        ):Play()

        v1:Create(
            _ccImg,
            v2,
            {Rotation = -180}
        ):Play()

        v1:Create(
            _ccImg,
            v2,
            {ImageColor3 = Color3.fromRGB(0, 255, 0)}
        ):Play()

        return
    end

    if not (0 < self.targetSpd) then
        v1:Create(
            _ccImg,
            v2,
            {Size = UDim2.new(1, 0, 0, 0)}
        ):Play()

        v1:Create(
            _ccImg,
            v2,
            {Rotation = -90}
        ):Play()

        v1:Create(
            _ccImg,
            v2,
            {ImageColor3 = Color3.fromRGB(200, 200, 200)}
        ):Play()

        return
    end

    v1:Create(
        _ccImg,
        v2,
        {Size = UDim2.new(1, 0, 1, 0)}
    ):Play()

    v1:Create(
        _ccImg,
        v2,
        {Rotation = 0}
    ):Play()

    local THEME = game.ReplicatedStorage:FindFirstChild("THEME")
    local v3 = {}
    local Value = THEME and THEME.Value or Color3.fromRGB(0, 170, 255)
    v3.ImageColor3 = Value

    v1:Create(_ccImg, v2, v3):Play()
end

function u11:_applyWaterCruiseLimits() -- Line: 588
    local _physics = self._physics and self._physics.float

    if _physics and _physics.active and _physics.waterActivated then
        local _maxSwimSpeed = _physics._maxSwimSpeed
        self.inWater = true
        self.minSpd = -_maxSwimSpeed
        self.maxSpd = _maxSwimSpeed

        if self.targetSpd == 0 then
            return
        end

        self.targetSpd = math.clamp(self.targetSpd, -_maxSwimSpeed, _maxSwimSpeed)

        return
    end

    self.inWater = false
    self.minSpd = self._baseMinSpd
    self.maxSpd = self._baseMaxSpd
end

function u11.getInput(a1) -- Line: 605
    a1:_applyWaterCruiseLimits()

    local v1 = shared.throttle or 0
    local v2 = shared.steer or 0

    if v1 ~= 0 then
        if a1._prevThrottle == 0 and a1.targetSpd ~= 0 then
            a1.targetSpd = 0
            a1._cruiseThrottle = 0
            a1._cruiseBrake = 0

            if a1._physics then
                a1._physics.cruiseActive = false
            end

            a1:_updateCCGui()
        end

        a1._prevThrottle = v1

        return v1, v2
    end

    a1._prevThrottle = v1

    if a1.targetSpd == 0 then
        if a1._physics then
            a1._physics.cruiseSpeedLimit = nil
            a1._physics.cruiseActive = false
        end

        a1._cruiseThrottle = 0
        a1._cruiseBrake = 0

        return v1, v2
    end

    local v3 = a1:_getForwardSpeed()
    local v4 = -a1.targetSpd

    if a1._physics then
        a1._physics.cruiseSpeedLimit = nil
        a1._physics.cruiseActive = true
    end

    local v5 = v4 - v3
    v3 = math.sign(v4)
    local v6 = v5 * v3
    v5 = a1._cruiseThrottle or 0
    local v7 = a1._cruiseBrake or 0

    if a1.inWater and 0 < a1.maxSpd then
        a1._cruiseThrottle = 0
        a1._cruiseBrake = 0

        return (math.clamp(v4 / a1.maxSpd, -1, 1)), v2
    end

    v4 = math.clamp((a1._stepDt or 0.004166666666666667) * 240, 0, 32)

    if v6 > 3 then
        v5 = 1
        v7 = 0
    elseif v6 > 0.5 then
        v5 = math.min(v5 + v4 * 0.02, 1)
        v7 = math.max(v7 - v4 * 0.08, 0)
    elseif not (v6 < -2) then
        v5 = math.max(v5 - v4 * 0.005, 0)
        v7 = math.max(v7 - v4 * 0.08, 0)
    else
        v5 = 0
        v7 = v7
            + math.clamp((math.clamp((-v6 - 2) / 10, 0, 0.45)) - v7, v4 * -0.08, v4 * 0.03)
    end

    a1._cruiseThrottle = v5
    a1._cruiseBrake = v7

    return v3 * v5 - v3 * v7, v2
end

return u11