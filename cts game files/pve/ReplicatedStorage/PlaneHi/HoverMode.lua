-- Script path: game:GetService("ReplicatedStorage").PlaneHi.HoverMode
-- Decompile time: 14.03 ms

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
    v1.altitudeKp = 0.04
    v1.altitudeKi = 0.021
    v1.altitudeKd = 0.25
    v1.altitudeIntegral = 0
    v1.lastAltitudeError = 0
    v1.maxCollectiveChangeRate = 0.7
    v1.lastCollectiveOutput = 0
    v1.maxVerticalSpeedMPS = 8
    v1.vsCheckInterval = 0.5
    v1.vsCheckTimer = 0
    v1.minAvionicsHealth = 0.5
    v1._targetPosX = 0
    v1._targetPosZ = 0
    v1.posNudgeScale = 8
    v1.inputDeadzone = 0.05
    v1.posKp = 1
    v1._posIntX = 0
    v1._posIntZ = 0
    v1._lastPosErrX = 0
    v1._lastPosErrZ = 0
    v1.velKp = 0.08
    v1.velKi = 0.004
    v1.velKd = 0.06
    v1._velIntX = 0
    v1._velIntZ = 0
    v1._lastVelErrX = 0
    v1._lastVelErrZ = 0
    v1.maxDesiredVel = 12
    v1.maxLateralCorrection = 0.07
    v1.velIntClamp = 2
    v1.commandedVerticalRate = 0
    v1.maxCommandRate = 6
    v1.rateAcceleration = 4

    return v1
end

function u0.Toggle(a1, a2, a3, a4) -- Line: 65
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

function u0:_enableAltHold(a2) -- Line: 105
    self.mode = 1
    self.enabled = true
    self.targetAltitude = a2
    self.altitudeIntegral = 0
    self.lastAltitudeError = 0
    self.vsCheckTimer = 0
    self.lastCollectiveOutput = 0.5
end

function u0:_enableAutoHover(a2, a3, a4) -- Line: 115
    self.mode = 2
    self.enabled = true
    self.targetAltitude = a2
    self._targetPosX = a3 or 0
    self._targetPosZ = a4 or 0
    self._posIntX = 0
    self._posIntZ = 0
    self._lastPosErrX = 0
    self._lastPosErrZ = 0
    self._velIntX = 0
    self._velIntZ = 0
    self._lastVelErrX = 0
    self._lastVelErrZ = 0
end

function u0:_disable() -- Line: 131
    self.mode = 0
    self.enabled = false
end

function u0.IsEnabled(a1) -- Line: 136
    return a1.enabled
end

function u0.GetMode(a1) -- Line: 140
    return a1.mode
end

function u0.IsAutoHover(a1) -- Line: 144
    return a1.mode == 2
end

function u0.AdjustTargetAltitude(a1, a2) -- Line: 148
end

function u0.UpdateVerticalCommand(a1, a2, a3, a4) -- Line: 151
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

function u0:_checkHealth() -- Line: 172
    if self.avionics and (self.avionics:GetHealthPercent()) < self.minAvionicsHealth then
        self:_disable()
        return false
    end

    return true
end

function u0.CalculateCollective(a1, a2, a3, a4) -- Line: 183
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

    if (math.abs(a1.commandedVerticalRate)) < 0.05 then
        a1.targetAltitude = a1.targetAltitude + a3 * v1
    end

    local v2 = a1.commandedVerticalRate
        + math.clamp((a1.targetAltitude - a2) * a1.altitudeKp, -2, 2)
        - a3
    a1.altitudeIntegral = math.clamp(a1.altitudeIntegral + v2 * v1, -10, 10)
    local v3 = (v2 - a1.lastAltitudeError) / v1
    a1.lastAltitudeError = v2
    local v4 = v2 * 0.06 + a1.altitudeIntegral * a1.altitudeKi + v3 * 0.02
    v3 = -a3 * 0.03
    v2 = 0.5 + v4 + v3
    v3 = a1.maxCollectiveChangeRate * v1
    v4 = v2 - a1.lastCollectiveOutput

    if v3 < math.abs(v4) then
        v4 = v3 * (if not (v4 > 0) then -1 else 1)
    end

    v3 = math.clamp(a1.lastCollectiveOutput + v4, 0, 1)
    a1.lastCollectiveOutput = v3

    return v3
end

function u0.CalculateLateralCorrection(a1, a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 220
    local v1

    if a1.mode ~= 2 then
        return nil, nil
    end

    local v2 = math.max(a9, 0.001)

    if not a1:_checkHealth() then
        return nil, nil
    end

    local Unit = Vector3.new(a8.RightVector.X, 0, a8.RightVector.Z).Unit
    local Unit_2 = Vector3.new(a8.LookVector.X, 0, a8.LookVector.Z).Unit

    if a1.inputDeadzone < (math.sqrt(a2 * a2 + a3 * a3)) then
        local v3 = Unit.X * a2 - Unit_2.X * a3
        v1 = Unit.Z * a2 - Unit_2.Z * a3
        a1._targetPosX = a1._targetPosX + v3 * a1.posNudgeScale * v2
        a1._targetPosZ = a1._targetPosZ + v1 * a1.posNudgeScale * v2
        a1._velIntX = 0
        a1._velIntZ = 0
    end

    local v4 = a1._targetPosX - a4
    v1 = a1._targetPosZ - a5
    local v5 = math.clamp(v4 * a1.posKp, -a1.maxDesiredVel, a1.maxDesiredVel)
    local v6 = math.clamp(v1 * a1.posKp, -a1.maxDesiredVel, a1.maxDesiredVel)
    v1 = v5 - a6
    v5 = v6 - a7
    a1._velIntX = math.clamp(a1._velIntX + v1 * v2, -a1.velIntClamp, a1.velIntClamp)
    a1._velIntZ = math.clamp(a1._velIntZ + v5 * v2, -a1.velIntClamp, a1.velIntClamp)
    v4 = (v1 - a1._lastVelErrX) / v2
    v6 = (v5 - a1._lastVelErrZ) / v2
    a1._lastVelErrX = v1
    a1._lastVelErrZ = v5
    v6 = Vector3.new(v1 * a1.velKp + a1._velIntX * a1.velKi + v4 * a1.velKd, 0, v5 * a1.velKp + a1._velIntZ * a1.velKi + v6 * a1.velKd)
    local v7 = -v6:Dot(Unit)
    v5 = -v6:Dot(Unit_2)
    v7 = math.clamp(v7, -a1.maxLateralCorrection, a1.maxLateralCorrection)

    return v7, (math.clamp(v5, -a1.maxLateralCorrection, a1.maxLateralCorrection))
end

return u0