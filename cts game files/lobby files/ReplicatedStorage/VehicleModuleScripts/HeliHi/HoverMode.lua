-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.HoverMode
-- Decompile time: 13.30 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2) -- Line: 8; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.config = a1
    v1.avionics = a2
    v1.enabled = false
    v1.mode = 0
    v1.targetAltitude = 0
    v1._lastHTapTime = 0
    v1._doubleTapWindow = 0.35
    v1.altitudeKp = a1.HOVER_ALT_P or 0.25
    v1.vsKp = a1.HOVER_VS_P or 0.08
    v1.altitudeKi = a1.HOVER_VS_I or 0.04
    v1.altitudeKd = a1.HOVER_VS_D or 0.25
    v1.maxHoldVS = a1.HOVER_MAX_HOLD_VS or 3
    v1.altitudeIntegral = 0
    v1.lastAltitudeError = 0
    v1.maxCollectiveChangeRate = 1.2
    v1.lastCollectiveOutput = 0
    v1.maxVerticalSpeedMPS = 8
    v1.vsCheckInterval = 0.5
    v1.vsCheckTimer = 0
    v1.minAvionicsHealth = 0.5
    v1._targetPosX = 0
    v1._targetPosZ = 0
    v1.posP = a1.HOVER_POS_P or 0.6
    v1.velP = a1.HOVER_VEL_P or 1.8
    v1.brakeVelP = a1.HOVER_BRAKE_VEL_P or 3
    v1.latchSpeed = a1.HOVER_LATCH_SPEED or 3
    v1.maxApproachVel = a1.HOVER_MAX_APPROACH_VEL or 22
    v1.maxBankDeg = a1.HOVER_MAX_BANK_DEG or 18
    v1.maxPitchDeg = a1.HOVER_MAX_PITCH_DEG or 18
    v1.tiltLead = a1.HOVER_TILT_LEAD or 0.35
    v1.commandedVerticalRate = 0
    v1.maxCommandRate = 6
    v1.rateAcceleration = 4

    return v1
end

function u0.Toggle(a1, a2, a3, a4) -- Line: 56
    if a1.avionics and (a1.avionics:GetHealthPercent()) < a1.minAvionicsHealth then
        if a1.mode == 0 then
            return false, nil
        end

        local lastCollectiveOutput = a1.lastCollectiveOutput
        a1:_disable()

        return false, lastCollectiveOutput
    end

    local v1 = tick()
    local v2 = v1 - a1._lastHTapTime <= a1._doubleTapWindow
    a1._lastHTapTime = v1

    if a1.mode == 0 then
        a1:_enableAltHold(a2)
        return true, nil
    end

    if a1.mode ~= 1 then
        if a1.mode == 2 then
            local lastCollectiveOutput_3 = a1.lastCollectiveOutput
            a1:_disable()

            return false, lastCollectiveOutput_3
        end

        return false, nil
    end

    if v2 then
        a1:_enableAutoHover(a2, a3, a4)
        return true, nil
    end

    local lastCollectiveOutput_2 = a1.lastCollectiveOutput
    a1:_disable()

    return false, lastCollectiveOutput_2
end

function u0.CycleMode(a1, a2, a3, a4) -- Line: 96
    if a1.avionics and (a1.avionics:GetHealthPercent()) < a1.minAvionicsHealth then
        if a1.mode == 0 then
            return false, nil
        end

        local lastCollectiveOutput = a1.lastCollectiveOutput
        a1:_disable()

        return false, lastCollectiveOutput
    end

    if a1.mode == 0 then
        a1:_enableAltHold(a2)
        return true, nil
    end

    if a1.mode == 1 then
        a1:_enableAutoHover(a2, a3, a4)
        return true, nil
    end

    local lastCollectiveOutput_2 = a1.lastCollectiveOutput
    a1:_disable()

    return false, lastCollectiveOutput_2
end

function u0:_enableAltHold(a2) -- Line: 119
    self.mode = 1
    self.enabled = true
    self.targetAltitude = a2
    self.altitudeIntegral = 0
    self.lastAltitudeError = 0
    self.vsCheckTimer = 0
    self.lastCollectiveOutput = 0.5
end

function u0:_enableAutoHover(a2, a3, a4) -- Line: 129
    self.mode = 2
    self.enabled = true
    self.targetAltitude = a2
    self._targetPosX = a3 or 0
    self._targetPosZ = a4 or 0
    self._posHoldActive = false
end

function u0.SetTargetPosition(a1, a2, a3) -- Line: 138
    a1._targetPosX = a2
    a1._targetPosZ = a3
    a1._posHoldActive = true
end

function u0.ReleaseHold(a1) -- Line: 144
    a1._posHoldActive = false
end

function u0:_disable() -- Line: 148
    self.mode = 0
    self.enabled = false
end

function u0.IsEnabled(a1) -- Line: 153
    return a1.enabled
end

function u0.GetMode(a1) -- Line: 157
    return a1.mode
end

function u0.IsAutoHover(a1) -- Line: 161
    return a1.mode == 2
end

function u0.AdjustTargetAltitude(a1, a2) -- Line: 165
end

function u0.UpdateVerticalCommand(a1, a2, a3, a4) -- Line: 168
    if not a1.enabled then
        return
    end

    if a2 then
        a1.commandedVerticalRate = math.min(a1.commandedVerticalRate + a1.rateAcceleration * a4, a1.maxCommandRate)
        return
    end

    if a3 then
        a1.commandedVerticalRate = math.max(a1.commandedVerticalRate - a1.rateAcceleration * a4, -a1.maxCommandRate)
        return
    end

    a1.commandedVerticalRate = a1.commandedVerticalRate * (1 - 8 * a4)

    if (math.abs(a1.commandedVerticalRate)) < 0.05 then
        a1.commandedVerticalRate = 0
    end
end

function u0:_checkHealth() -- Line: 189
    if self.avionics and (self.avionics:GetHealthPercent()) < self.minAvionicsHealth then
        self:_disable()
        return false
    end

    return true
end

function u0.CalculateCollective(a1, a2, a3, a4) -- Line: 199
    if not a1.enabled then
        return nil
    end

    local v1 = math.max(a4, 0.001)

    if not a1:_checkHealth() then
        return nil
    end

    a1.vsCheckTimer = a1.vsCheckTimer + v1

    if a1.vsCheckInterval <= a1.vsCheckTimer then
        a1.vsCheckTimer = 0

        if a1.maxVerticalSpeedMPS < (math.abs(a3)) then
            a1:_disable()
            return nil
        end
    end

    if 0.05 <= (math.abs(a1.commandedVerticalRate)) then
        a1.targetAltitude = a2
    end

    local commandedVerticalRate_2 = a1.commandedVerticalRate
    local v2 = (a1.targetAltitude - a2) * a1.altitudeKp
    local v3 = math.clamp(v2, -a1.maxHoldVS, a1.maxHoldVS)
    local v4 = v2 ~= v3
    v2 = commandedVerticalRate_2 + v3 - a3

    if not v4 then
        a1.altitudeIntegral = math.clamp(a1.altitudeIntegral + v2 * v1, -10, 10)
    end

    v4 = (v2 - a1.lastAltitudeError) / v1
    a1.lastAltitudeError = v2
    v4 = 0.5
        + (v2 * a1.vsKp + a1.altitudeIntegral * a1.altitudeKi
            + v4 * a1.altitudeKd)
    v2 = a1.maxCollectiveChangeRate * v1
    v3 = v4 - a1.lastCollectiveOutput

    if v2 < math.abs(v3) then
        v3 = v2 * (if not (v3 > 0) then -1 else 1)
    end

    v4 = math.clamp(a1.lastCollectiveOutput + v3, 0, 1)
    a1.lastCollectiveOutput = v4

    return v4
end

function u0.CalculateTargetTilt(a1, a2, a3, a4, a5, a6) -- Line: 239
    local v1, v2

    if a1.mode ~= 2 or not a1:_checkHealth() then
        return nil, nil
    end

    local Gravity = workspace.Gravity
    local RightVector = a6.RightVector
    local LookVector = a6.LookVector
    local v3 = Vector3.new(RightVector.X, 0, RightVector.Z)
    local v4 = Vector3.new(LookVector.X, 0, LookVector.Z)
    local Unit = 0.01 < v3.Magnitude and v3.Unit or Vector3.new(1, 0, 0)
    local Unit_2 = 0.01 < v4.Magnitude and v4.Unit or Vector3.new(0, 0, -1)
    local v5 = math.atan2(RightVector.Y, v3.Magnitude)
    v3 = math.atan2(LookVector.Y, v4.Magnitude)
    v4 = math.tan((math.clamp(v5, -0.785, 0.785)))
    v5 = math.tan((math.clamp(v3, -0.785, 0.785)))
    v3 = -Gravity * (v4 * Unit.X + v5 * Unit_2.X)
    local v6 = -Gravity * (v4 * Unit.Z + v5 * Unit_2.Z)
    v5 = a4 + v3 * a1.tiltLead
    v4 = a5 + v6 * a1.tiltLead
    v3 = math.sqrt(a4 * a4 + a5 * a5)

    if not a1._posHoldActive and v3 <= a1.latchSpeed then
        a1._posHoldActive = true
        a1._targetPosX = a2
        a1._targetPosZ = a3
    end

    if not a1._posHoldActive then
        v1 = -v5 * a1.brakeVelP
        v2 = -v4 * a1.brakeVelP
    else
        v3 = a1._targetPosX - a2
        v6 = a1._targetPosZ - a3
        local v7 = math.clamp(v3 * a1.posP, -a1.maxApproachVel, a1.maxApproachVel)
        v3 = math.clamp(v6 * a1.posP, -a1.maxApproachVel, a1.maxApproachVel)
        v1 = (v7 - v5) * a1.velP
        v2 = (v3 - v4) * a1.velP
    end

    v5 = v1 * Unit.X + v2 * Unit.Z
    local v8 = v1 * Unit_2.X + v2 * Unit_2.Z

    return (math.clamp(-math.atan(v5 / Gravity), -math.rad(a1.maxBankDeg), (math.rad(a1.maxBankDeg)))),
        (math.clamp(-math.atan(v8 / Gravity), -math.rad(a1.maxPitchDeg), (math.rad(a1.maxPitchDeg))))
end

return u0