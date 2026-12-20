-- Script path: game:GetService("ReplicatedStorage").PlaneHi.Engine
-- Decompile time: 45.82 ms

local PropDrive = require(script.Parent.PropDrive)
local JetDrive = require(script.Parent.JetDrive)
local u10 = {}
u10.__index = u10

function u10.new(a1, a2, a3) -- Line: 12; upvalues: u10 (val)
    local Attribute, Attribute_2, Size, _pairs_2, v1
    local v2 = setmetatable(
        {},
        u10
    )
    v2.model = a1
    v2.config = a2
    v2.heliModules = a3
    v2.engineType = a2.ENGINE_TYPE or "jet"
    v2.isProp = v2.engineType == "prop"
    v2.maxRPM = a2.ENGINE_MAX_RPM or 6000
    v2.idleRPM = a2.ENGINE_IDLE_RPM or 0.7
    v2.spoolUpRate = a2.ENGINE_SPOOL_UP or 0.18
    v2.spoolDownRate = a2.ENGINE_SPOOL_DOWN or 0.08
    v2.shutdownRate = a2.ENGINE_SHUTDOWN_RATE or 0.08
    v2.maxThrust = a2.ENGINE_MAX_THRUST
    v2.fuelBurnBase = a2.FUEL_BURN_RATE or 0.35
    v2.abThrustMult = a2.AB_THRUST_MULT or 1.5
    v2.abFuelMult = a2.AB_FUEL_MULT or 3.2
    v2.abReheatTime = a2.AB_REHEAT_TIME or 1.2
    v2.abFullTime = a2.AB_FULL_TIME or 0.8
    v2.abCooldownRate = a2.AB_COOLDOWN_RATE or 2
    v2.maxOperatingTemp = a2.ENGINE_MAX_TEMP or 650
    v2.criticalTemp = a2.ENGINE_CRITICAL_TEMP or 950
    v2.ambientTemp = 15
    v2.propCoolStatic = a2.PROP_COOL_STATIC or 0.3
    v2.propCoolRef = a2.PROP_COOL_REF_SPEED or 50
    v2.isOn = false
    v2.throttle = 0
    v2.targetThrottle = 0
    v2._engines = {}
    v2._abStage = 0
    v2._abProgress = 0
    v2._abActive = false
    v2.propDiameterM = a2.PROP_DIAMETER_M
    local v3 = {}
    local v4 = a2.STUDS_PER_METER or 3.57
    local v5 = 0
    local _pairs = pairs
    local Prop = a3 and a3.Prop or {}
    local v6 = a3

    for k, v in _pairs(Prop) do
        if v:IsA("BasePart") then
            Size = v.Size
            v5 = math.max(v5, Size.X, Size.Y, Size.Z)
            v1 = {
                part = v,
                area = math.max(Size.X * Size.Y, Size.Y * Size.Z, Size.X * Size.Z),
            }
            Attribute_2 = v:GetAttribute("TotalHealth") or v:GetAttribute("Health")
            v1.ref = Attribute_2

            table.insert(v3, v1)
        end
    end

    if v2.isProp and not v2.propDiameterM and v5 > 0 then
        v2.propDiameterM = v5 / v4
    end

    v2._propParts = v3
    local PROP_REVERSE = nil

    for i, i2 in ipairs({"Prop", "Engine"}) do
        _pairs_2 = pairs

        for k2, j in _pairs_2(
            v6 and v6[i2] or {}
        ) do
            Attribute = j:GetAttribute("Reverse")

            if PROP_REVERSE == nil and Attribute ~= nil and Attribute ~= false then
                PROP_REVERSE = Attribute
            end
        end
    end

    if PROP_REVERSE == nil and v2.config and v2.config.PROP_REVERSE then
        PROP_REVERSE = v2.config.PROP_REVERSE
    end

    v2.reverseSpec = PROP_REVERSE
    v2:_initEngines()

    return v2
end

function u10:_initEngines() -- Line: 133; upvalues: PropDrive (val), JetDrive (val)
    if self.heliModules and self.heliModules.Engine then
        local Attribute, Magnitude, v1, v2
        local v3 = {}
        local v4 = self

        for k, v in pairs(self.heliModules.Engine) do
            Attribute = v:GetAttribute("PartRef") or tostring(v)

            if not v3[Attribute] then
                v3[Attribute] = true
                v2 = {
                    rpm = 0,
                    onFire = false,
                    failed = false,
                    part = v,
                    ref = Attribute,
                    temperature = v4.ambientTemp,
                }

                if not v4.isProp then
                    v2.jet = JetDrive.new(v4.config)
                else
                    v2.prop = PropDrive.new(v4.config, v4.propDiameterM)
                    v2.prop:SetReverseCapable(v4.reverseSpec)
                end

                table.insert(v4._engines, v2)
            end
        end

        v4._propEngine = {}
        local _ipairs = ipairs
        local _propParts = v4._propParts or {}

        for i, i2 in _ipairs(_propParts) do
            v1 = nil
            v2 = (1 / 0)

            for i3, j in ipairs(v4._engines) do
                Magnitude = (j.part.Position - i2.part.Position).Magnitude

                if Magnitude < v2 then
                    v1 = j
                    v2 = Magnitude
                end
            end

            v4._propEngine[i2.part] = v1
        end
    end
end

function u10.SetOn(a1, a2) -- Line: 173
    local prop
    a1.isOn = a2

    if a2 then
        a1.targetThrottle = a1.isProp and a1.idleRPM or 0
    else
        a1._abStage = 0
        a1._abProgress = 0
        a1._abActive = false
        a1.targetThrottle = 0
    end

    for i, v in ipairs(a1._engines) do
        prop = v.prop or v.jet

        if prop then
            prop:SetCommanded(a2 and not v.failed)
        end
    end
end

function u10:HotStart() -- Line: 196
    local prop
    self.isOn = true

    for i, v in ipairs(self._engines) do
        prop = v.prop or v.jet

        if prop then
            prop:HotStart()
        end
    end
end

function u10.SetThrottle(a1, a2) -- Line: 204
    a1.targetThrottle = math.clamp(a2, 0, 1)
end

function u10.SetAfterburnerEnabled(a1, a2) -- Line: 208
    if a1.isProp then
        return
    end

    if a2 and not a1._abActive then
        a1._abActive = true
        a1._abStage = 1
        a1._abProgress = 0

        return
    end

    if not a2 and a1._abActive then
        a1._abActive = false
        a1._abStage = 0
        a1._abProgress = 0
    end
end

function u10.IsAfterburnerActive(a1) -- Line: 224
    return a1._abStage == 2
end

function u10.IsAfterburnerLighting(a1) -- Line: 228
    return a1._abStage == 1
end

function u10._getHealthPercent(a1, a2) -- Line: 232
    local part = a2.part
    local Attribute = part:GetAttribute("Health")
    local Attribute_2 = part:GetAttribute("TotalHealth")

    if Attribute and Attribute_2 and Attribute_2 ~= 0 then
        return Attribute / Attribute_2
    end

    return 1
end

local function damageScale(a1) -- Line: 264
    return math.clamp(a1, 0, 1) ^ 2
end

function u10:_propHealth(a2) -- Line: 296
    local _propParts = self._propParts

    if _propParts and #_propParts ~= 0 then
        local Attribute, Attribute_2
        local v1 = 0
        local v2 = 0
        local v3, v4 = a2, self

        for i, v in ipairs(_propParts) do
            if not v3 or not v4._propEngine or v4._propEngine[v.part] == v3 then
                v1 = v1 + v.area

                if v.part.Parent then
                    Attribute = v.part:GetAttribute("Health")
                    Attribute_2 = v.part:GetAttribute("TotalHealth") or v.ref

                    if Attribute == nil or not (Attribute <= 0) then
                        v2 = if Attribute == nil or not Attribute_2 then
                            v2 + v.area
                        else
                            if not (Attribute_2 <= 0) then
                                v2 + v.area * math.clamp(Attribute / Attribute_2, 0, 1)
                            else
                                v2 + v.area
                    end
                end
            end
        end

        if v1 <= 0 then
            return 1
        end

        return v2 / v1
    end

    return 1
end

function u10:_updateThermal(a2, a3, a4, a5, a6) -- Line: 329
    local ENGINE_HEAT_RATE = self.config and self.config.ENGINE_HEAT_RATE or 85
    local ENGINE_COOL_RATE = self.config and self.config.ENGINE_COOL_RATE or 0.3
    local v1 = ENGINE_HEAT_RATE * (math.clamp(a5, 0, 1.2) * 0.85 + 0.15) * a3
    local v2 = self.propCoolStatic
        + (1 - self.propCoolStatic) * (math.clamp((a6 or 0) / self.propCoolRef, 0, 1))
    local v3 = (a2.temperature - self.ambientTemp) * ENGINE_COOL_RATE * a4 * v2 * a3
    a2.temperature = math.clamp(a2.temperature + v1 - v3, self.ambientTemp, self.criticalTemp)

    self:_applyOvertempDamage(a2, a3)
end

function u10:_applyOvertempDamage(a2, a3) -- Line: 352
    if a2.temperature <= self.maxOperatingTemp then
        return
    end

    local v1 = (a2.temperature - self.maxOperatingTemp)
        / (self.criticalTemp - self.maxOperatingTemp)
        * 12
        * a3
    local v2 = a2.part:GetAttribute("Health")

    if v2 and v2 > 0 then
        game.ReplicatedStorage.damageown:FireServer(a2.part, (math.max(0, v2 - v1)))
    end
end

function u10:_abFraction() -- Line: 365
    if self._abStage == 1 then
        return 0.3 * self._abProgress
    end

    if self._abStage == 2 then
        return self._abProgress
    end

    return 0
end

function u10:_updateJetEngine(a2, a3, a4, a5, a6) -- Line: 374
    local v1 = math.clamp(self:_getHealthPercent(a2), 0, 1) ^ 2
    local v2 = self:_abFraction()
    local v3 = a2.jet:Update(a3, self.targetThrottle, a5, a6, v1, v2, a4)
    a2.rpm = a2.jet:GetRPMFraction()
    a2.temperature = math.clamp(a2.jet:GetEGT(), self.ambientTemp, self.criticalTemp)

    self:_applyOvertempDamage(a2, a3)

    if v3 > 0 and a2.jet:IsCombusting() and v2 > 0 then
        v3 = v3 * (1 + (self.abThrustMult * a2.jet:GetWetDryRatio() - 1) * v2)
    end

    return v3
end

function u10:_updatePropEngine(a2, a3, a4, a5, a6) -- Line: 406
    local v1 = a2.prop:Update(a3, self.targetThrottle, a5, a6, math.clamp(self:_getHealthPercent(a2), 0, 1) ^ 2, (math.clamp(self:_propHealth(a2), 0, 1)) ^ 2)
    a2.rpm = a2.prop:GetRPMFraction()
    local v2 = a2.prop:GetOverspeed()

    if v2 > 0 then
        local v3 = a2.part:GetAttribute("Health")

        if v3 and v3 > 0 then
            game.ReplicatedStorage.damageown:FireServer(a2.part, (math.max(0, v3 - v2 * (self.config and self.config.PROP_OVERSPEED_DAMAGE or 25) * a3)))
        end
    end

    self:_updateThermal(a2, a3, a4, a2.prop:GetPowerFraction(), a5)

    return v1
end

function u10:_updateEngineState(a2, a3, a4, a5, a6) -- Line: 438
    local v1 = self:_getHealthPercent(a2)

    if v1 <= 0 then
        local v2

        if not a2.failed then
            a2.failed = true

            if a2.prop then
                a2.prop:SetSeized(true)
            end

            if a2.jet then
                a2.jet:SetSeized(true)
            end
        end

        if a2.prop then
            v2 = a2.prop:Update(a3, 0, a5, a6, 0)
            a2.rpm = a2.prop:GetRPMFraction()
            a2.temperature = math.max(self.ambientTemp, a2.temperature - 30 * a3)

            return v2
        end

        if not a2.jet then
            a2.rpm = math.max(0, a2.rpm - self.shutdownRate * a3)
            a2.temperature = math.max(self.ambientTemp, a2.temperature - 30 * a3)

            return 0
        end

        v2 = a2.jet:Update(a3, 0, a5, a6, 0, 0, a4)
        a2.rpm = a2.jet:GetRPMFraction()
        a2.temperature = math.clamp(a2.jet:GetEGT(), self.ambientTemp, self.criticalTemp)

        return v2
    end

    if a2.failed then
        a2.failed = false

        if a2.prop then
            a2.prop:SetSeized(false)
        end

        if a2.jet then
            a2.jet:SetSeized(false)
        end

        local prop = a2.prop or a2.jet

        if prop then
            prop:SetCommanded(not not self.isOn)
        end
    end

    if a2.onFire then
        if a2.onFire and v1 >= 0.25 then
            a2.onFire = false
            a2.part:SetAttribute("OnFire", false)
        end
    elseif v1 < 0.25 then
        a2.onFire = true
        a2.part:SetAttribute("OnFire", true)
    elseif a2.onFire and v1 >= 0.25 then
        a2.onFire = false
        a2.part:SetAttribute("OnFire", false)
    end

    if a2.prop then
        return self:_updatePropEngine(a2, a3, a4, a5, a6)
    end

    return self:_updateJetEngine(a2, a3, a4, a5, a6)
end

function u10:_updateAfterburner(a2) -- Line: 515
    if self._abActive and self.isOn then
        if self._abStage ~= 1 then
            if self._abStage == 2 then
                self._abProgress = math.min(1, self._abProgress + a2 / self.abFullTime)
            end

            return
        end

        self._abProgress = self._abProgress + a2 / self.abReheatTime

        if not (1 <= self._abProgress) then
            return
        end

        self._abProgress = 0
        self._abStage = 2

        return
    end

    if 0 < self._abProgress then
        self._abProgress = math.max(0, self._abProgress - self.abCooldownRate * a2)

        if self._abProgress <= 0 then
            self._abStage = 0
        end
    end
end

function u10:SetAir(a2, a3, a4) -- Line: 539
    local _ipairs = ipairs
    local _engines = self._engines or {}

    for i, v in _ipairs(_engines) do
        if v.jet then
            v.jet:SetAir(a2, a3, a4)
        end
    end
end

function u10:Update(a2, a3, a4, a5) -- Line: 545
    local v1, v2, v3
    debug.profilebegin("Plane.Engine:Update")

    local v4 = a3 or 1
    local v5 = a4 or 0
    local v6 = a5 or 1

    if self.isOn then
        v3 = self.targetThrottle - self.throttle

        if not (v3 > 0) then
            self.throttle = self.throttle + v3 * self.spoolDownRate * a2
        else
            self.throttle = self.throttle + v3 * self.spoolUpRate * a2
        end

        self.throttle = math.clamp(self.throttle, 0, 1)
    else
        self.throttle = math.max(0, self.throttle - self.shutdownRate * a2)
    end

    self:_updateAfterburner(a2)

    v3 = 0
    local v7 = 0

    for i, v in ipairs(self._engines) do
        v1 = self:_updateEngineState(v, a2, v4, v5, v6)

        if not v.failed then
            v3 = v3 + 1
        end

        v2 = self:_surgeFactor(v, a2)
        v1 = v1
            * (v2
                * (1
                    - (self.config and self.config.ICE_THRUST_LOSS or 0.12)
                        * (self._ice or 0)))
        v.lastThrust = v1
        v7 = v7 + v1
    end

    debug.profileend()

    return v7, v3
end

function u10.GetFuelBurnRate(a1) -- Line: 601
    local State, v1

    if not a1.isOn then
        return 0
    end

    if not a1.isProp then
        v1 = 0

        for i, v in ipairs(a1._engines) do
            if not v.failed and v.jet then
                v1 = v1 + a1.fuelBurnBase * v.jet:GetFuelFlow()
            end
        end

        local v2 = a1:_abFraction()

        return v1 * (1 + (a1.abFuelMult - 1) * v2)
    end

    v1 = 0
    local v3 = a1

    for i2, i3 in ipairs(a1._engines) do
        if not i3.failed and i3.prop then
            State = i3.prop:GetState()

            if not i3.prop.IsTurbine then
                if State == "RUN" or State == "START" then
                    v1 = v1
                        + v3.fuelBurnBase
                            * (math.clamp(i3.prop:GetPowerFraction(), 0, 1.2) * 0.92 + 0.08)
                elseif State == "CRANK" then
                    v1 = v1 + v3.fuelBurnBase * 0.05
                end
            elseif i3.prop:IsTurbine() then
                v1 = v1 + v3.fuelBurnBase * i3.prop:GetFuelFlow()
            elseif State == "RUN" or State == "START" then
                v1 = v1
                    + v3.fuelBurnBase
                        * (math.clamp(i3.prop:GetPowerFraction(), 0, 1.2) * 0.92 + 0.08)
            elseif State == "CRANK" then
                v1 = v1 + v3.fuelBurnBase * 0.05
            end
        end
    end

    return v1
end

function u10.GetIdleBurnRate(a1) -- Line: 659
    local v1 = math.max(#a1._engines, 1)

    if not a1.isProp then
        local fuelBurnBase_2 = a1.fuelBurnBase
        return fuelBurnBase_2 * (a1.config and a1.config.JET_IDLE_BURN or 0.1) * v1
    end

    local prop = a1._engines[1] and a1._engines[1].prop

    if prop and prop.IsTurbine and prop:IsTurbine() then
        return a1.fuelBurnBase
            * (prop.fuelIdle
                + (1 - prop.fuelIdle) * prop:_ggFrac(prop.ngIdle) * prop.thermo)
            * v1
    end

    return a1.fuelBurnBase * 0.08 * v1
end

function u10.GetMaxRPM(a1) -- Line: 677
    local v1 = 0

    for i, v in ipairs(a1._engines) do
        v1 = math.max(v1, v.rpm)
    end

    return v1
end

function u10.GetPropRPM(a1, a2) -- Line: 684
    local _propEngine = a1._propEngine and a1._propEngine[a2]

    if _propEngine then
        return _propEngine.rpm
    end

    return a1:GetAverageRPM()
end

function u10:GetAverageRPM() -- Line: 690
    if #self._engines == 0 then
        return 0
    end

    local v1 = 0

    for i, v in ipairs(self._engines) do
        v1 = v1 + v.rpm
    end

    return v1 / #self._engines
end

function u10.GetYawMoment(a1, a2, a3) -- Line: 712
    local X

    if #a1._engines < 2 then
        return 0
    end

    local v1 = 0
    local v2, v3 = a2, a3

    for i, v in ipairs(a1._engines) do
        if v.part and v.lastThrust and v.lastThrust ~= 0 then
            X = v2:PointToObjectSpace(v.part.Position).X
            v1 = v1 + (X - (v3 and v3.X or 0)) * v.lastThrust
        end
    end

    return v1
end

function u10.GetEngineThrusts(a1, a2) -- Line: 758
    local LookVector, Position, Size, _engineProp, part, v1, v2
    local v3 = a2 or a1._dbgThrusts or {}
    a1._dbgThrusts = a1._dbgThrusts or v3

    if not a1.isProp or a1._engineProp then
        v1 = a1
    else
        local v4
        a1._engineProp = {}
        local _pairs = pairs
        local _propEngine = a1._propEngine or {}
        v1 = a1

        for k, v in _pairs(_propEngine) do
            v4 = v1._engineProp[v]

            if not v4
                or (k.Position - v.part.Position).Magnitude
                    < (v4.Position - v.part.Position).Magnitude then
                v1._engineProp[v] = k
            end
        end
    end

    local model = v1.model
    local CFrame_2 = model and model.CFrame or CFrame.identity
    local v5 = 0

    for i, i2 in ipairs(v1._engines) do
        part = i2.part

        if part and part.Parent then
            v5 = v5 + 1
            v2 = v3[v5]

            if not v2 then
                v3[v5] = {}
            end

            _engineProp = v1._engineProp and v1._engineProp[i2]

            if not _engineProp or not _engineProp.Parent then
                LookVector = CFrame_2.LookVector
                Position = part:GetPivot().Position
            else
                Size = _engineProp.Size
                LookVector = _engineProp.CFrame:VectorToWorldSpace(if not (Size.X < Size.Y) then if not (Size.Y < Size.Z) then Vector3.new(0, 0, 1) else Vector3.new(0, 1, 0) else if not (Size.X < Size.Z) then if not (Size.Y < Size.Z) then Vector3.new(0, 0, 1) else Vector3.new(0, 1, 0) else Vector3.new(1, 0, 0))

                if -CFrame_2:VectorToObjectSpace(LookVector).Z < -0.05 then
                    LookVector = -LookVector
                end

                Position = _engineProp:GetPivot().Position
            end

            v2.part = part
            v2.pos = Position
            v2.dir = LookVector
            v2.thrust = i2.lastThrust or 0
            v2.failed = i2.failed == true
            v2.isProp = i2.prop ~= nil
        end
    end

    local v6 = v5 + 1
    local v7 = #v3

    for j = v6, v7 do
        v3[j] = nil
    end

    return v3
end

function u10.GetAverageTemp(a1) -- Line: 812
    if #a1._engines == 0 then
        return a1.ambientTemp
    end

    local v1 = 0

    for i, v in ipairs(a1._engines) do
        v1 = v1 + v.temperature
    end

    return v1 / #a1._engines
end

function u10.IsOverheating(a1) -- Line: 819
    for i, v in ipairs(a1._engines) do
        if a1.maxOperatingTemp < v.temperature then
            return true
        end
    end

    return false
end

function u10.IsRunning(a1) -- Line: 826
    return a1.isOn
end

function u10.GetEngineCount(a1) -- Line: 830
    return #a1._engines
end

function u10.GetLiveEngineCount(a1) -- Line: 834
    local v1 = 0

    for i, v in ipairs(a1._engines) do
        if not v.failed then
            v1 = v1 + 1
        end
    end

    return v1
end

function u10.GetThrottle(a1) -- Line: 842
    return a1.throttle
end

function u10.IsPropDriven(a1) -- Line: 849
    return a1.isProp
end

function u10:HasReverse() -- Line: 856
    if not self.isProp then
        return false
    end

    for i, v in ipairs(self._engines) do
        if v.prop and v.prop:HasReverse() then
            return true
        end
    end

    return false
end

function u10:SetReverse(a2) -- Line: 866
    if not self.isProp then
        return
    end

    for i, v in ipairs(self._engines) do
        if v.prop then
            v.prop:SetReverse(a2)
        end
    end
end

function u10:GetReverse() -- Line: 873
    local v1 = self:_firstProp()
    return v1 and v1:GetReverse() or 0
end

function u10.ModelsPropDrag(a1) -- Line: 880
    return a1.isProp
end

function u10:_firstProp() -- Line: 884
    for i, v in ipairs(self._engines) do
        if v.prop then
            return v.prop
        end
    end

    return nil
end

function u10:_firstJet() -- Line: 891
    for i, v in ipairs(self._engines) do
        if v.jet then
            return v.jet
        end
    end

    return nil
end

function u10:_leadDrive() -- Line: 902
    local prop
    local v1 = nil

    for i, v in ipairs(self._engines) do
        prop = v.prop or v.jet

        if prop then
            v1 = v1 or prop

            if not v.failed then
                return prop
            end
        end
    end

    return v1
end

function u10.GetDisplayRPM(a1) -- Line: 917
    local isProp = a1.isProp and a1:_leadDrive()

    if isProp then
        return isProp:GetRPM()
    end

    return (a1:GetAverageRPM()) * (a1.maxRPM or 0)
end

function u10.GetStartState(a1) -- Line: 927
    local prop

    for i, v in ipairs(a1._engines) do
        prop = v.prop or v.jet

        if prop and prop:IsStarting() then
            return prop:GetState()
        end
    end

    local v1 = a1:_leadDrive()

    return v1 and v1:GetState() or nil
end

function u10:IsStarting() -- Line: 936
    local prop

    for i, v in ipairs(self._engines) do
        prop = v.prop or v.jet

        if prop and prop:IsStarting() then
            return true
        end
    end

    return false
end

function u10:IsCombusting() -- Line: 946
    local prop

    if #self._engines == 0 then
        return self.isOn
    end

    for i, v in ipairs(self._engines) do
        prop = v.prop or v.jet

        if prop and prop:IsCombusting() then
            return true
        end
    end

    return false
end

function u10:IsOverspeeding() -- Line: 955
    for i, v in ipairs(self._engines) do
        if v.prop and v.prop:IsOverspeeding() then
            return true
        end
    end

    return false
end

function u10.IsTurboprop(a1) -- Line: 963
    local v1 = if not a1.isProp then nil else a1:_leadDrive()
    local v2 = false

    if v1 ~= nil then
        v2 = false

        if v1.IsTurbine ~= nil then
            v2 = v1:IsTurbine()
        end
    end

    return v2
end

function u10:GetNgFraction() -- Line: 969
    local isProp = self.isProp and self:_leadDrive()
    return isProp and isProp.GetNgFraction and isProp:GetNgFraction() or nil
end

function u10:GetITT() -- Line: 973
    local isProp = self.isProp and self:_leadDrive()
    return isProp and isProp.GetITT and isProp:GetITT() or nil
end

function u10:GetTorqueFraction() -- Line: 977
    local isProp = self.isProp and self:_leadDrive()
    return isProp and isProp.GetTorqueFraction and isProp:GetTorqueFraction() or nil
end

function u10:GetManifoldPressure(a2, a3) -- Line: 982
    local isProp = self.isProp and self:_leadDrive()

    if not isProp then
        return nil
    end

    return isProp:GetManifoldPressure(a2, self.targetThrottle, a3)
end

function u10.GetPropDebug(a1) -- Line: 988
    local isProp = a1.isProp and a1:_leadDrive()

    if not isProp then
        return nil
    end

    local v1 = {
        state = isProp:GetState(),
        rpm = isProp:GetRPM(),
        beta = isProp:GetBladePitch(),
        power = isProp:GetPowerFraction(),
        absorbed = isProp.absorbed,
        eta = isProp:GetEfficiency(),
        J = isProp:GetAdvanceRatio(),
    }
    v1.ng = isProp.GetNgFraction and isProp:GetNgFraction() or nil
    v1.itt = isProp.GetITT and isProp:GetITT() or nil
    v1.tq = isProp.GetTorqueFraction and isProp:GetTorqueFraction() or nil
    v1.feather = isProp.GetFeather and isProp:GetFeather() or nil

    return v1
end

function u10:GetN1Fraction() -- Line: 1012
    local v1 = 0
    local v2 = 0

    for i, v in ipairs(self._engines) do
        if v.jet then
            v1 = v1 + v.jet:GetN1Fraction()
            v2 = v2 + 1
        end
    end

    return v2 > 0 and v1 / v2 or 0
end

function u10:GetN2Fraction() -- Line: 1020
    local v1 = 0
    local v2 = 0

    for i, v in ipairs(self._engines) do
        if v.jet then
            v1 = v1 + v.jet:GetN2Fraction()
            v2 = v2 + 1
        end
    end

    return v2 > 0 and v1 / v2 or 0
end

function u10.GetJetDebug(a1) -- Line: 1028
    local v1 = not a1.isProp and a1:_leadDrive()
    return v1 and v1:GetDebug() or nil
end

function u10.GetOutputFraction(a1) -- Line: 1033
    local isProp = a1.isProp and a1:_leadDrive()

    if isProp then
        return isProp:GetPowerFraction()
    end

    if a1:_firstJet() then
        return a1:GetN1Fraction()
    end

    return a1.throttle
end

function u10:GetEngineStates(a2) -- Line: 1048
    local prop, v1, v2
    local v3 = a2 or {}

    for i, v in ipairs(self._engines) do
        v1 = v3[i]

        if not v1 then
            v3[i] = {}
        end

        prop = v.prop or v.jet
        v1.output = if not prop then
            0
        else
            v.prop and prop:GetPowerFraction() or prop:GetN1Fraction() or 0
        v1.rpm = v.rpm
        v1.failed = v.failed == true
        v1.fire = v.onFire == true
        v1.ref = v.ref
        v1.part = v.part
        v1.core = if not prop then
            0
        else
            if not v.prop then
                prop:GetN2Fraction() or 0
            else
                prop:GetNgFraction() or v.rpm or prop:GetN2Fraction() or 0
        v1.load = v.prop and prop:GetPowerFraction() or nil
        v2 = false

        if prop ~= nil then
            v2 = prop:IsCombusting() or prop:IsStarting()
        end

        v1.live = v2
    end

    local v4 = #v3
    local v5 = #self._engines + 1

    for i2 = v4, v5, -1 do
        v3[i2] = nil
    end

    return v3
end

function u10.SetIce(a1, a2) -- Line: 1071
    a1._ice = math.clamp(a2 or 0, 0, 1)
end

function u10.GetIdleStates(a1, a2) -- Line: 1075
    local idleN, idleN2, prop, rpm, v1
    local v2 = a1:GetEngineStates(a2)

    for i, v in ipairs(a1._engines) do
        v1 = v2[i]
        prop = v.prop or v.jet

        if v1 and prop and not v.failed and v1.live then
            if not v.prop then
                idleN2 = prop.idleN2 or v1.core or 0
                v1.core = idleN2
                rpm = prop._n1Steady and prop:_n1Steady(idleN2) or v1.rpm
                v1.rpm = rpm
            else
                idleN = prop.idleN or v1.rpm or 0
                v1.rpm = idleN
                v1.core = if not prop.turbine then
                    idleN
                else
                    prop.ngIdle or v1.core or idleN
                v1.load = 0.05
            end
        end
    end

    return v2
end

function u10:_surgeFactor(a2, a3) -- Line: 1110
    local part = a2.part

    if not part then
        return 1
    end

    local v1 = part:GetAttribute("BirdStrike") or 0

    if a2._birdN == nil then
        a2._birdN = v1
    end

    if v1 ~= a2._birdN then
        a2._birdN = v1

        if self.onSurgePop then
            self.onSurgePop(a2, 1 + (part:GetAttribute("BirdStrikeSev") or 0.5), "strike")
        end
    end

    local Attribute = part:GetAttribute("SurgeUntil")

    if not a2.failed and Attribute and not (Attribute < workspace:GetServerTimeNow()) then
        a2._surgePh = (a2._surgePh or (1 / 0)) + a3
        local _surgePh = a2._surgePh

        if (a2._surgePeriod or 0) <= _surgePh then
            a2._surgePh = 0
            a2._surgePeriod = 0.35 + math.random() * 0.35

            if self.onSurgePop then
                self.onSurgePop(a2, 1, "surge")
            end
        end

        return (1 - math.exp(-a2._surgePh / 0.15)) * 0.8 + 0.2
    end

    a2._surgePh = nil

    return 1
end

function u10.DescribePowerplant(a1) -- Line: 1135
    local v1 = a1:_firstProp() or a1:_firstJet()
    return v1 and v1:Describe() or nil
end

return u10