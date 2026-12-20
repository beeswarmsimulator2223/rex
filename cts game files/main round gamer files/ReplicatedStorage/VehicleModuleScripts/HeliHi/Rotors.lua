-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.Rotors
-- Decompile time: 21.16 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2, a3) -- Line: 4; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.model = a1
    v1.config = a2
    v1.heliModules = a3
    v1.diskArea = a2.DISK_AREA
    v1.bladeChord = a2.BLADE_CHORD
    v1.bladeLiftCoeff = a2.BLADE_LIFT_COEFF
    v1.etlStartSpeed = a2.ETL_START_SPEED
    v1.etlPeakSpeed = a2.ETL_PEAK_SPEED
    v1.etlBonus = a2.ETL_BONUS
    v1.groundEffectHeight = a2.GROUND_EFFECT_HEIGHT
    v1.groundEffectBonus = a2.GROUND_EFFECT_BONUS
    v1.inducedDragFactor = a2.INDUCED_DRAG_FACTOR
    v1.profileDrag = a2.PROFILE_DRAG
    v1.cyclicTiltAngle = a2.CYCLIC_TILT_ANGLE
    v1.rpm = 0
    v1.maxRPM = a2.ROTOR_MAX_RPM
    v1._prevLocalVelY = nil
    v1._smoothedGLoad = 0
    v1.rotorMeshes = {}

    v1:FindRotorMeshes()

    v1.rotorsDestroyed = false
    v1:SetupTouchDetection()

    v1.vrsWarning = nil
    v1.flashTime = 0
    v1.vrsAccumulator = 0

    return v1
end

function u0:FindRotorMeshes() -- Line: 46
    local DestroyedRotor, Rotor

    for k, v in pairs(self.model.Parent:GetDescendants()) do
        if v.Name == "RotorMesh" and v:IsA("MeshPart") then
            Rotor = v:FindFirstChild("Rotor", true)
            DestroyedRotor = v:FindFirstChild("DestroyedRotor")

            if Rotor and Rotor:IsA("Bone") then
                table.insert(
                    self.rotorMeshes,
                    {part = v, bone = Rotor, destroyedRotor = DestroyedRotor}
                )
            end
        end
    end
end

function u0:_isDamageImmune() -- Line: 63
    if self.rotorsDestroyed then
        return true
    end

    local _hullNode = self._hullNode

    if not _hullNode or not _hullNode.Parent then
        self._hullNode = self.model.Parent and self.model.Parent:FindFirstChild("HullNode")
    end

    if _hullNode and _hullNode:GetAttribute("waaa") == "grrr" then
        return true
    end

    if os.clock() < (self._damageGraceUntil or 0) then
        return true
    end

    return false
end

function u0:SetupTouchDetection() -- Line: 85
    if self.heliModules and self.heliModules.Rotors then
        for k, v in pairs(self.heliModules.Rotors) do
            v.Touched:Connect(function(a1) -- Line: 91; upvalues: self (val), v (val)
                if a1:IsDescendantOf(self.model.Parent)
                    or a1.CollisionGroup ~= "2MAP"
                    or self:_isDamageImmune()
                    or self.model.AssemblyLinearVelocity.Magnitude
                        < 2 * (self.config and self.config.STUDS_PER_METER or 3.57) then
                    return
                end

                game.ReplicatedStorage.damageown:FireServer(v, 0)

                self.rotorsDestroyed = true
                self:UpdateRotorVisuals()
            end)
        end
    end
end

function u0:_refreshDestroyedState() -- Line: 116
    if self.heliModules and self.heliModules.Rotors then
        local Attribute, v1
        local _rotorDead = self._rotorDead or {}
        self._rotorDead = _rotorDead
        local v2 = false
        local v3 = self

        for k, v in pairs(self.heliModules.Rotors) do
            Attribute = v:GetAttribute("Health")
            v1 = false

            if Attribute ~= nil then
                v1 = Attribute <= 0
            end

            if v3._rotorDead[v] and not v1 then
                v3._damageGraceUntil = os.clock() + 10
            end

            v3._rotorDead[v] = v1

            if not v1 then
                v2 = true
            end
        end

        local v4 = not v2

        if v4 ~= v3.rotorsDestroyed then
            v3.rotorsDestroyed = v4
            v3:UpdateRotorVisuals()
        end

        local heliModules = v3.heliModules and v3.heliModules.Rotors

        if heliModules then
            v2 = not v3:_isDamageImmune()

            if v2 ~= v3._rotorCanTouch then
                v3._rotorCanTouch = v2

                for k2, i in pairs(heliModules) do
                    if i:IsA("BasePart") then
                        i.CanTouch = v2
                    end
                end
            end
        end
    end
end

function u0:UpdateRotorVisuals() -- Line: 153
    for k, v in pairs(self.rotorMeshes) do
        if not self.rotorsDestroyed then
            v.part.Transparency = 0

            if v.destroyedRotor then
                v.destroyedRotor.Transparency = 1
            end
        else
            v.part.Transparency = 1

            if v.destroyedRotor then
                v.destroyedRotor.Transparency = 0
            end
        end
    end
end

function u0:CreateVRSWarning() -- Line: 169
    local v1 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    local VRSWarning = v1:FindFirstChild("VRSWarning")

    if VRSWarning then
        VRSWarning:Destroy()
    end

    local v2 = Instance.new("ScreenGui")
    v2.Name = "VRSWarning"
    v2.ResetOnSpawn = false
    v2.Parent = v1
    v1 = Instance.new("TextLabel")
    v1.Size = UDim2.new(0, 200, 0, 50)
    v1.Position = UDim2.new(0.5, -100, 0.3, 0)
    v1.BackgroundTransparency = 1
    v1.Text = "Vortex Ring State"
    v1.TextColor3 = Color3.fromRGB(255, 0, 0)
    v1.TextSize = 36
    v1.Font = Enum.Font.GothamBold
    v1.TextStrokeTransparency = 0.5
    v1.Parent = v2
    self.vrsWarning = v1
end

function u0.UpdateVRSWarning(a1, a2, a3) -- Line: 198
    if not a2 then
        if a1.vrsWarning then
            a1.vrsWarning.Parent:Destroy()

            a1.vrsWarning = nil
        end

        a1.flashTime = 0

        return
    end

    if not a1.vrsWarning then
        a1:CreateVRSWarning()
    end

    a1.flashTime = a1.flashTime + a3
    local v1 = math.floor(a1.flashTime * 4) % 2 == 0
    a1.vrsWarning.Visible = v1
end

function u0:UpdateConing(a2, a3, a4, a5, a6) -- Line: 216
    local Y, v1, v2, v3
    local v4 = a4 / (self.model:GetMass() * self.config.GRAVITY)

    if not (a3 < 0.3) then
        v3 = if not (v4 < 1) then
            math.min((v4 - 1) / 0.5, 1) * 1.2 + a2 * 0.8
        else
            a2 * 0.8
        local v5 = a5 or 0

        if v5 > 0 then
            v3 = v3 + v5 * 0.015 * a3
        end

        v5 = a6 or 0

        if v5 > 0 then
            v3 = v3 + v5 * 0.6 * a3
        end

        v3 = math.min(v3, 2.5)
    else
        v3 = -1.4 * (1 - a3 / 0.3)
    end

    v4 = {}

    for k, v in pairs(self.rotorMeshes) do
        Y = v.bone.Transform.Position.Y
        v1 = Y + (v3 - Y) * 0.1
        v.bone.Transform = CFrame.new(0, v1, 0)
        v2 = {v.bone, v1}
        v4[k] = v2
    end

    self.last_set = v4
end

function u0:GetHealthPercent() -- Line: 267
    if self.heliModules and self.heliModules.Rotors then
        local Attribute, Attribute_2
        local v1 = 0
        local v2 = 0
        local v3 = 0

        for k, v in pairs(self.heliModules.Rotors) do
            Attribute = v:GetAttribute("Health")
            Attribute_2 = v:GetAttribute("TotalHealth")

            if Attribute and Attribute_2 then
                v2 = v2 + Attribute
                v1 = v1 + Attribute_2
                v3 = v3 + 1
            end
        end

        if v3 ~= 0 and v1 ~= 0 then
            return v2 / v1
        end

        return 1
    end

    return 1
end

function u0:CheckVortexRingState(a2, a3, a4, a5) -- Line: 294
    local v1 = a5 or 0.016666666666666666

    if a2 >= -0.5 then
        self.vrsAccumulator = math.max(0, self.vrsAccumulator - 36 * v1)
        return 0
    end

    local v2 = math.abs(a2)

    if not (v2 < 3.5) and not (v2 > 20) then
        if a3 > 12 then
            self.vrsAccumulator = math.max(0, self.vrsAccumulator - 36 * v1)
            return 0
        end

        if a4 < 0.25 then
            self.vrsAccumulator = math.max(0, self.vrsAccumulator - 18 * v1)
            return 0
        end

        local v3 = (math.clamp(1 - (math.abs(v2 - 7)) / 13, 0, 1)) ^ 1.5
        v2 = math.clamp(1 - a3 / 12, 0, 1) ^ 1.8
        local v4 = math.sin((math.clamp((a4 - 0.25) / 0.55, 0, 1)) * 3.141592653589793 * 0.5)
        v4 = v3 * v2 * v4
        self.vrsAccumulator = math.min(5, self.vrsAccumulator + v4 * 1.8 * v1)

        return v4 * (0.05 + self.vrsAccumulator / 5 * 0.95)
    end

    self.vrsAccumulator = math.max(0, self.vrsAccumulator - 18 * v1)

    return 0
end

function u0:GetInducedVelocity(a2, a3, a4) -- Line: 352
    if a2 <= 0 then
        return 0
    end

    local v1 = math.sqrt(a2 / (2 * a3 * self.diskArea))

    if not (a4 > 0.1) then
        return v1
    end

    local v2 = a4 / (v1 + 0.1)

    return v1 / (1 + v2 * v2)
end

function u0:GetTranslationalLift(a2) -- Line: 365
    if a2 < self.etlStartSpeed then
        return 0
    end

    if not (a2 < self.etlPeakSpeed) then
        return self.etlBonus
    end

    local v1 = (a2 - self.etlStartSpeed) / (self.etlPeakSpeed - self.etlStartSpeed)

    return self.etlBonus * (3 * v1 * v1 - 2 * v1 * v1 * v1)
end

function u0.GetETLFactor(a1, a2) -- Line: 376
    if a1.etlBonus <= 0 then
        return 0
    end

    return (a1:GetTranslationalLift(a2)) / a1.etlBonus
end

function u0:GetGroundEffect(a2) -- Line: 381
    if self.groundEffectHeight < a2 then
        return 0
    end

    local v1 = a2 / self.groundEffectHeight

    return self.groundEffectBonus * (1 - v1 * v1)
end

function u0.CalculateThrust(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10) -- Line: 390
    a1:_refreshDestroyedState()

    if a1.rotorsDestroyed then
        return 0, false, false, false
    end

    local v1 = 0.5 + a1:GetHealthPercent() * 0.5
    local v2 = a1.rpm / a1.maxRPM
    v2 = v2 * v2
    local v3 = (a2 + 0.33333333333333337) * v2 * a3 * a4 * 1.2 * v1 * a5
    local Y = a8.Y

    if Y > 1 then
        v3 = v3
            + math.atan2(-Y, (math.max(a8.Magnitude, 0.1))) * v2 * a3 * a4
                * 0.8
                * v1
                * a5
    elseif Y < -1 then
        local v4 = 0.0005 * (a1.bladeLiftCoeff or 6)
        local STUDS_PER_METER = a1.config.STUDS_PER_METER
        v3 = v3
            + math.min(-Y / STUDS_PER_METER * (a6 / STUDS_PER_METER) * v4, 0.8) * v2
                * a3
                * a4
                * v1
                * a5
    end

    v1 = a1:GetTranslationalLift(a6)
    local GroundEffect = a1:GetGroundEffect(a7)
    local v5 = a1:CheckVortexRingState(Y / a1.config.STUDS_PER_METER, a6 / a1.config.STUDS_PER_METER, a2, a10)
    local v6 = 0

    if v5 > 0 then
        v6 = math.sin(v5 * 3.141592653589793 * 0.5) * 0.45
    end

    local v7 = v3 * (1 + v1 * 0.25 + GroundEffect) * (1 - v6)
    v6 = math.max(0, Y)
    v3 = 0

    if a10 and a10 > 0 and a1._prevLocalVelY then
        a1._smoothedGLoad = a1._smoothedGLoad
            + ((a8.Y - a1._prevLocalVelY) / a10 / a4 - a1._smoothedGLoad) * 0.15
        v3 = math.max(0, a1._smoothedGLoad)
    end

    a1._prevLocalVelY = a8.Y
    a1:UpdateConing(a2, v2, v7, v6, v3)

    return v7, v1 > 0, GroundEffect > 0, v5 > 0
end

function u0.CalculateDrag(a1, a2, a3, a4, a5) -- Line: 455
    local Magnitude = a2.Magnitude

    if Magnitude < 0.1 then
        return (Vector3.new(0, 0, 0))
    end

    local v1 = a1.inducedDragFactor * (a1:GetInducedVelocity(a3, a4, Magnitude)) * Magnitude
        + a1.profileDrag * (a1.rpm / 100) * Magnitude

    if a5 then
        v1 = v1 * a1.config.AUTOROT_DRAG_MULT
    end

    return -a2.Unit * v1
end

function u0.GetTiltedLiftDirection(a1, a2) -- Line: 473
    return (CFrame.Angles(a2 * (math.rad(a1.cyclicTiltAngle)), 0, 0))
        * Vector3.new(0, 1, 0)
end

function u0.SetRPM(a1, a2) -- Line: 479
    a1.rpm = a2
end

function u0.IsDestroyed(a1) -- Line: 483
    a1:_refreshDestroyedState()
    return a1.rotorsDestroyed == true
end

function u0.GetRPM(a1) -- Line: 488
    return a1.rpm
end

return u0