-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.MouseYayHeliTest.INDIController
-- Decompile time: 14.66 ms

local u0 = {}
u0.__index = u0

function u0.new(a1) -- Line: 23; upvalues: u0 (val); types: a1: table?
    local v1 = setmetatable(
        {},
        u0
    )
    local v2 = a1 or {}
    v1._filterAlpha = 0
    v1._filterCutoff = v2.filterCutoff or 15
    v1._effectivenessPitch = v2.effectivenessPitch or 8
    v1._effectivenessRoll = v2.effectivenessRoll or 10
    v1._effectivenessYaw = v2.effectivenessYaw or 4
    v1._pitchClamp = v2.pitchClamp or 1
    v1._rollClamp = v2.rollClamp or 1
    v1._yawClamp = v2.yawClamp or 1
    v1._desiredGainPitch = v2.desiredGainPitch or 6
    v1._desiredGainRoll = v2.desiredGainRoll or 8
    v1._desiredGainYaw = v2.desiredGainYaw or 3
    v1._desiredDampPitch = v2.desiredDampPitch or 4
    v1._desiredDampRoll = v2.desiredDampRoll or 5
    v1._desiredDampYaw = v2.desiredDampYaw or 3
    v1._rollEnableSpeed = v2.rollEnableSpeed or 10
    v1._autoLevelStrength = v2.autoLevelStrength or 1
    v1._incrementalBlend = v2.incrementalBlend or 0.92
    v1._prevAngVel = Vector3.new(0, 0, 0)
    v1._filteredAngAccel = Vector3.new(0, 0, 0)
    v1._lastOutput = Vector3.new(0, 0, 0)
    v1._initialized = false

    return v1
end

function u0:_updateFilter(a2) -- Line: 58; types: self: table, a2: number
    self._filterAlpha = a2 / (1 / (6.283185307179586 * self._filterCutoff) + a2)
end

function u0:_filterAngularAcceleration(a2) -- Line: 63; types: self: table, a2: vector
    local _filterAlpha = self._filterAlpha
    self._filteredAngAccel = Vector3.new(self._filteredAngAccel.X + _filterAlpha * (a2.X - self._filteredAngAccel.X), self._filteredAngAccel.Y + _filterAlpha * (a2.Y - self._filteredAngAccel.Y), self._filteredAngAccel.Z + _filterAlpha * (a2.Z - self._filteredAngAccel.Z))

    return self._filteredAngAccel
end

function u0._getBankAngle(a1, a2) -- Line: 73; types: a1: table, a2: userdata
    local RightVector = a2.RightVector
    return (math.atan2(RightVector.Y, (math.sqrt(RightVector.X ^ 2 + RightVector.Z ^ 2))))
end

function u0:_computeDesiredAngAccel(a2, a3, a4) -- Line: 78; types: self: table, a2: userdata, a3: vector, a4: number
    local CFrame = a2.CFrame
    local v1 = a3 - a2.Position
    local v2 = CFrame:VectorToObjectSpace(if not (v1.Magnitude < 0.001) then v1.Unit else CFrame.LookVector)
    v1 = math.asin((math.clamp(v2.Y, -1, 1)))
    local v3 = math.asin((math.clamp(-v2.X, -1, 1)))
    local v4 = CFrame:VectorToObjectSpace(a2.AssemblyAngularVelocity)
    local v5 = self._desiredGainPitch * v1 - self._desiredDampPitch * v4.X
    v1 = self._desiredGainYaw * v3 - self._desiredDampYaw * v4.Y
    local v6 = math.abs((CFrame:VectorToObjectSpace(a2.AssemblyLinearVelocity)).Z) / 3.57
        * 1.94384
    local v7 = math.clamp(v6 / self._rollEnableSpeed, 0, 1)
    v7 = self._desiredGainRoll * v3 * v7
    local v8 = self:_getBankAngle(CFrame)
    v3 = math.abs(v2.X)
    v2 = 0

    if v3 < 0.3 and self._rollEnableSpeed < v6 then
        local v9 = a4 * (math.clamp((v6 - self._rollEnableSpeed) / 100, 0, 1) * 0.5 + 1)
        local v10 = (math.abs(v8)) * 2 + 1
        v2 = math.clamp(-v8 * v9 * v10, -1, 1)
    end

    return (Vector3.new(v5, v1, v7 - self._desiredDampRoll * v4.Z)), v2
end

function u0.Update(a1, a2, a3, a4, a5, a6)
    -- Line: 127
    -- types: a1: table, a2: number, a3: userdata, a4: vector, a5: number?
    if a2 <= 0 then
        return a1._lastOutput
    end

    if a6 then
        if a6.INDI_EFFECTIVENESS_PITCH then
            a1._effectivenessPitch = a6.INDI_EFFECTIVENESS_PITCH
        end

        if a6.INDI_EFFECTIVENESS_ROLL then
            a1._effectivenessRoll = a6.INDI_EFFECTIVENESS_ROLL
        end

        if a6.INDI_EFFECTIVENESS_YAW then
            a1._effectivenessYaw = a6.INDI_EFFECTIVENESS_YAW
        end

        if a6.INDI_GAIN_PITCH then
            a1._desiredGainPitch = a6.INDI_GAIN_PITCH
        end

        if a6.INDI_GAIN_ROLL then
            a1._desiredGainRoll = a6.INDI_GAIN_ROLL
        end

        if a6.INDI_GAIN_YAW then
            a1._desiredGainYaw = a6.INDI_GAIN_YAW
        end

        if a6.INDI_DAMP_PITCH then
            a1._desiredDampPitch = a6.INDI_DAMP_PITCH
        end

        if a6.INDI_DAMP_ROLL then
            a1._desiredDampRoll = a6.INDI_DAMP_ROLL
        end

        if a6.INDI_DAMP_YAW then
            a1._desiredDampYaw = a6.INDI_DAMP_YAW
        end

        if a6.INDI_FILTER_CUTOFF then
            a1._filterCutoff = a6.INDI_FILTER_CUTOFF
        end

        if a6.INDI_BLEND then
            a1._incrementalBlend = a6.INDI_BLEND
        end

        if a6.PITCH_CLAMP then
            a1._pitchClamp = a6.PITCH_CLAMP
        end

        if a6.ROLL_CLAMP then
            a1._rollClamp = a6.ROLL_CLAMP
        end

        if a6.YAW_CLAMP then
            a1._yawClamp = a6.YAW_CLAMP
        end
    end

    a1:_updateFilter(a2)

    local v1 = a3.CFrame:VectorToObjectSpace(a3.AssemblyAngularVelocity)

    if not a1._initialized then
        a1._prevAngVel = v1
        a1._filteredAngAccel = Vector3.new(0, 0, 0)
        a1._initialized = true

        return a1._lastOutput
    end

    local v2 = (v1 - a1._prevAngVel) / a2
    a1._prevAngVel = v1
    v1 = a1:_filterAngularAcceleration(v2)
    local v3, v4 = a1:_computeDesiredAngAccel(a3, a4, a5 or a1._autoLevelStrength)
    v2 = v3 - v1
    v3 = v2.X / a1._effectivenessPitch
    v1 = v2.Y / a1._effectivenessYaw
    local v5 = v2.Z / a1._effectivenessRoll
    local _incrementalBlend = a1._incrementalBlend
    local v6 = a1._lastOutput.X * _incrementalBlend + v3
    v3 = a1._lastOutput.Y * _incrementalBlend + v1
    v1 = a1._lastOutput.Z * _incrementalBlend + v5 + v4
    v5 = Vector3.new(math.clamp(v6, -a1._pitchClamp, a1._pitchClamp), math.clamp(v3, -a1._yawClamp, a1._yawClamp), (math.clamp(v1, -a1._rollClamp, a1._rollClamp)))
    a1._lastOutput = v5

    return v5
end

function u0.Reset(a1) -- Line: 196
    a1._prevAngVel = Vector3.new(0, 0, 0)
    a1._filteredAngAccel = Vector3.new(0, 0, 0)
    a1._lastOutput = Vector3.new(0, 0, 0)
    a1._initialized = false
end

function u0.GetLastOutput(a1) -- Line: 203
    return a1._lastOutput
end

function u0.GetFilteredAngAccel(a1) -- Line: 207
    return a1._filteredAngAccel
end

return u0