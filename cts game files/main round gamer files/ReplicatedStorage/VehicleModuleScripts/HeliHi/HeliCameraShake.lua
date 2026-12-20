-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.HeliCameraShake
-- Decompile time: 31.50 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CameraShaker = require(script.Parent.CameraShaker)
local CameraShakeInstance = CameraShaker.CameraShakeInstance
local CameraShakeState = CameraShakeInstance.CameraShakeState

local function shakeMult() -- Line: 7
    local CameraShake = shared.CameraShake

    if CameraShake == nil then
        CameraShake = 1
    end

    local CameraShakeHeli = shared.CameraShakeHeli

    if CameraShakeHeli == nil then
        CameraShakeHeli = 1
    end

    return CameraShake * CameraShakeHeli
end

local u13 = {}
u13.__index = u13

function u13.new() -- Line: 18; upvalues: u13 (val), CameraShaker (val), ReplicatedStorage (val)
    local u3 = setmetatable(
        {},
        u13
    )
    u3.camera = workspace.CurrentCamera
    u3._destroyed = false
    u3._shakeOffset = CFrame.new()
    u3._headOffset = CFrame.new()
    u3._shakeCF = CFrame.new()
    u3._headRotOffset = CFrame.new()
    u3._headWorldPos = Vector3.new(0, 0, 0)
    u3._swayWorldPos = Vector3.new(0, 0, 0)
    u3._swayCamPush = Vector3.new(0, 0, 0)
    u3._firstPerson = false
    u3._firstPersonExternalShakeScale = 0.05
    u3._headPitch = 0
    u3._headPitchVel = 0
    u3._headYaw = 0
    u3._headYawVel = 0
    u3._headRoll = 0
    u3._headRollVel = 0
    u3._headPos = Vector3.new(0, 0, 0)
    u3._headPosVel = Vector3.new(0, 0, 0)
    u3._prevAircraftCF = nil
    u3._prevVelocity = nil
    u3._headStiffness = 40
    u3._headDamping = 8
    u3._headRotResponse = 0.2
    u3._headPosResponse = 0.25
    u3._headMaxRotDeg = 5
    u3._headMaxPos = 0.6
    u3._swayPos = Vector3.new(0, 0, 0)
    u3._swayPosVel = Vector3.new(0, 0, 0)
    u3._swayOffset = CFrame.new()
    u3._prevSwayVelocity = nil
    u3._swayBobPhase = 0
    u3._swayStiffness = 4
    u3._swayDamping = 3
    u3._swayAccelResponse = 0.35
    u3._swaySwayAmplitude = 1.6
    u3._swaySwayAmplitudeY = 0.3
    u3._swaySwayAmplitudeIdle = 0
    u3._swaySwayCurveExp = 1.3
    u3._swaySwayFreqBase = 0.45
    u3._swaySwayFreqVneGain = 0.35
    u3._swayPushbackPerStud = 0.025
    u3._swayPushbackMax = 4
    u3._swayMaxPos = 6
    u3._shaker = CameraShaker.new(
        Enum.RenderPriority.Camera.Value - 1,
        function(a1) -- Line: 71; upvalues: u3 (val)
            local CameraShake = shared.CameraShake

            if CameraShake == nil then
                CameraShake = 1
            end

            local CameraShakeHeli = shared.CameraShakeHeli

            if CameraShakeHeli == nil then
                CameraShakeHeli = 1
            end

            local v1 = CameraShake * CameraShakeHeli
            local v2 = if v1 == 1 then a1 else CFrame.new():Lerp(a1, v1)
            u3._shakeCF = v2
            u3._shakeOffset = v2 * u3._headOffset * u3._swayOffset
        end
    )

    u3._shaker:Start()

    u3._sustained = {}
    u3._shakeConn = (ReplicatedStorage:WaitForChild("FreeCamShake")).Event:Connect(function(a1, a2, a3, a4)
        -- Line: 85
        -- upvalues: u3 (val)
        if u3._destroyed then
            return
        end

        u3._shaker:ShakeOnce(a1 * (u3._firstPerson and u3._firstPersonExternalShakeScale or 1), a2 * 1.8, a3 * 0.25, a4 * 0.5)
    end)

    return u3
end

function u13.SetFirstPerson(a1, a2) -- Line: 94; types: a1: table, a2: boolean
    a1._firstPerson = a2
end

function u13.GetOffset(a1, a2) -- Line: 98; types: a1: table, a2: userdata?
    if not a2 then
        return a1._shakeOffset
    end

    return (CFrame.new((a2:VectorToObjectSpace(a1._headWorldPos + a1._swayWorldPos)) + a1._swayCamPush))
        * a1._shakeCF
        * a1._headRotOffset
end

function u13:_getOrCreateSustained(a2, a3)
    -- Line: 107
    -- upvalues: CameraShakeState (val)
    -- types: self: table, a2: string
    local v1 = self._sustained[a2]

    if v1 and (v1:GetState()) ~= CameraShakeState.Inactive then
        return v1
    end

    v1 = a3()
    self._sustained[a2] = (self._shaker:ShakeSustain(v1))

    return self._sustained[a2]
end

function u13:_stopSustained(a2, a3) -- Line: 117; types: self: table, a2: string, a3: number?
    local v1 = self._sustained[a2]

    if v1 then
        v1:StartFadeOut(a3 or 0.4)

        self._sustained[a2] = nil
    end
end

function u13.UpdateVNE(a1, a2) -- Line: 125; upvalues: CameraShakeInstance (val); types: a1: table, a2: number
    if a1._destroyed then
        return
    end

    local v1 = math.max(a2, 0)

    if v1 <= 0 then
        a1:_stopSustained("vne", 0.4)
        return
    end

    local v2 = a1:_getOrCreateSustained(
        "vne",
        function() -- Line: 132; upvalues: CameraShakeInstance (upval)
            local v1 = CameraShakeInstance.new(0.2, 18, 0.4, 0.6)
            v1.PositionInfluence = Vector3.new(0.029999999329447746, 0.10000000149011612, 0.029999999329447746)
            v1.RotationInfluence = Vector3.new(0.6000000238418579, 0, 0.5)

            return v1
        end
    )
    v2.Magnitude = v1 * 0.7
end

function u13.UpdateStartup(a1, a2) -- Line: 141; upvalues: CameraShakeInstance (val); types: a1: table, a2: number
    if a1._destroyed then
        return
    end

    local v1 = math.clamp(a2, 0, 1)

    if v1 <= 0 then
        a1:_stopSustained("startup", 3)
        return
    end

    local v2 = a1:_getOrCreateSustained(
        "startup",
        function() -- Line: 148; upvalues: CameraShakeInstance (upval)
            local v1 = CameraShakeInstance.new(0.15, 14, 1, 3)
            v1.PositionInfluence = Vector3.new(0.029999999329447746, 0.07999999821186066, 0.029999999329447746)
            v1.RotationInfluence = Vector3.new(0.4000000059604645, 0.15000000596046448, 0.30000001192092896)

            return v1
        end
    )
    v2.Magnitude = v1 * 0.4 + 0.1
end

function u13.UpdateInertia(a1, a2) -- Line: 157; upvalues: CameraShakeInstance (val); types: a1: table, a2: number
    if a1._destroyed then
        return
    end

    local v1 = math.max(0, (math.abs(a2)) - 1.5)

    if v1 <= 0 then
        a1:_stopSustained("inertia", 0.6)
        return
    end

    local v2 = a1:_getOrCreateSustained(
        "inertia",
        function() -- Line: 164; upvalues: CameraShakeInstance (upval)
            local v1 = CameraShakeInstance.new(0.4, 6, 0.2, 0.5)
            v1.PositionInfluence = Vector3.new(0.10000000149011612, 0.20000000298023224, 0.10000000149011612)
            v1.RotationInfluence = Vector3.new(1.5, 0.30000001192092896, 1)

            return v1
        end
    )
    v2.Magnitude = math.min(v1 * 0.4 + 0.3, 2.5)
end

function u13.UpdateVRS(a1, a2) -- Line: 173; upvalues: CameraShakeInstance (val); types: a1: table, a2: number
    if a1._destroyed then
        return
    end

    local v1 = math.clamp(a2, 0, 1)

    if v1 <= 0 then
        a1:_stopSustained("vrs", 1.5)
        return
    end

    local v2 = a1:_getOrCreateSustained(
        "vrs",
        function() -- Line: 180; upvalues: CameraShakeInstance (upval)
            local v1 = CameraShakeInstance.new(0.2, 14, 0.5, 1.5)
            v1.PositionInfluence = Vector3.new(0.03999999910593033, 0.11999999731779099, 0.03999999910593033)
            v1.RotationInfluence = Vector3.new(0.5, 0.20000000298023224, 0.4000000059604645)

            return v1
        end
    )
    v2.Magnitude = v1 * 0.5 + 0.15
end

function u13.UpdateConfigBuffet(a1, a2)
    -- Line: 189
    -- upvalues: CameraShakeInstance (val)
    -- types: a1: table, a2: number
    if a1._destroyed then
        return
    end

    local v1 = math.clamp(a2, 0, 1.5)

    if v1 <= 0 then
        a1:_stopSustained("configbuffet", 0.5)
        return
    end

    local v2 = a1:_getOrCreateSustained(
        "configbuffet",
        function() -- Line: 196; upvalues: CameraShakeInstance (upval)
            local v1 = CameraShakeInstance.new(0.2, 16, 0.35, 0.8)
            v1.PositionInfluence = Vector3.new(0.03999999910593033, 0.10000000149011612, 0.029999999329447746)
            v1.RotationInfluence = Vector3.new(0.44999998807907104, 0.10000000149011612, 0.3499999940395355)

            return v1
        end
    )
    v2.Magnitude = v1 * 0.5 + 0.12
end

local function springStep(a1, a2, a3, a4, a5, a6) -- Line: 205
    local v1 = a2 + (-a4 * (a1 - a3) - a5 * a2) * a6
    return a1 + v1 * a6, v1
end

function u13.UpdateHeadInertia(a1, a2, a3) -- Line: 212
    if a1._destroyed then
        return
    end

    if a1._firstPerson and a2 then
        if a3 <= 0 then
            return
        end

        local CFrame_2 = a2.CFrame

        if not a1._prevAircraftCF then
            a1._prevAircraftCF = CFrame_2
            a1._prevVelocity = a2.AssemblyLinearVelocity

            return
        end

        local v1, v2, v3 = (a1._prevAircraftCF:Inverse() * CFrame_2):ToEulerAnglesYXZ()
        a1._prevAircraftCF = CFrame_2
        a1._headPitchVel = a1._headPitchVel - v1 * a1._headRotResponse * 60
        a1._headYawVel = a1._headYawVel - v2 * a1._headRotResponse * 60
        a1._headRollVel = a1._headRollVel - v3 * a1._headRotResponse * 60
        local _headPitch = a1._headPitch
        local _headPitchVel = a1._headPitchVel
        local _headStiffness = a1._headStiffness
        local _headDamping = a1._headDamping
        local v4 = _headPitchVel
            + (-_headStiffness * (_headPitch - 0) - _headDamping * _headPitchVel) * a3
        a1._headPitch = _headPitch + v4 * a3
        a1._headPitchVel = v4
        local _headYaw = a1._headYaw
        local _headYawVel = a1._headYawVel
        local _headStiffness_2 = a1._headStiffness
        local _headDamping_2 = a1._headDamping
        v4 = _headYawVel
            + (-_headStiffness_2 * (_headYaw - 0) - _headDamping_2 * _headYawVel) * a3
        a1._headYaw = _headYaw + v4 * a3
        a1._headYawVel = v4
        local _headRoll = a1._headRoll
        local _headRollVel = a1._headRollVel
        local _headStiffness_3 = a1._headStiffness
        local _headDamping_3 = a1._headDamping
        v4 = _headRollVel
            + (-_headStiffness_3 * (_headRoll - 0) - _headDamping_3 * _headRollVel) * a3
        a1._headRoll = _headRoll + v4 * a3
        a1._headRollVel = v4
        local v5 = math.rad(a1._headMaxRotDeg)
        a1._headPitch = math.clamp(a1._headPitch, -v5, v5)
        a1._headYaw = math.clamp(a1._headYaw, -v5, v5)
        a1._headRoll = math.clamp(a1._headRoll, -v5, v5)
        local AssemblyLinearVelocity = a2.AssemblyLinearVelocity
        local v6 = (AssemblyLinearVelocity - a1._prevVelocity) / a3
        a1._prevVelocity = AssemblyLinearVelocity
        a1._headPosVel = a1._headPosVel
            - (CFrame_2:VectorToObjectSpace(v6)) * a1._headPosResponse * a3
        local _headPos = a1._headPos
        local _headPosVel = a1._headPosVel
        local _headStiffness_4 = a1._headStiffness
        local _headDamping_4 = a1._headDamping
        local v7 = _headPosVel
            + (-_headStiffness_4 * (_headPos - Vector3.new(0, 0, 0))
                - _headDamping_4 * _headPosVel)
                * a3
        a1._headPos = _headPos + v7 * a3
        a1._headPosVel = v7

        if a1._headMaxPos < a1._headPos.Magnitude then
            a1._headPos = a1._headPos.Unit * a1._headMaxPos
        end

        local CameraShake = shared.CameraShake

        if CameraShake == nil then
            CameraShake = 1
        end

        local CameraShakeHeli = shared.CameraShakeHeli

        if CameraShakeHeli == nil then
            CameraShakeHeli = 1
        end

        v5 = CameraShake * CameraShakeHeli
        a1._headRotOffset = CFrame.fromEulerAnglesYXZ(a1._headPitch * v5, a1._headYaw * v5, a1._headRoll * v5)
        a1._headOffset = (CFrame.new(a1._headPos * v5)) * a1._headRotOffset
        a1._headWorldPos = CFrame_2:VectorToWorldSpace(a1._headPos * v5)

        return
    end

    a1._prevAircraftCF = nil
    a1._prevVelocity = nil
    a1._headPitch = 0
    a1._headPitchVel = 0
    a1._headYaw = 0
    a1._headYawVel = 0
    a1._headRoll = 0
    a1._headRollVel = 0
    a1._headPos = Vector3.new(0, 0, 0)
    a1._headPosVel = Vector3.new(0, 0, 0)
    a1._headOffset = CFrame.new()
    a1._headRotOffset = CFrame.new()
    a1._headWorldPos = Vector3.new(0, 0, 0)
end

function u13.UpdateExternalSway(a1, a2, a3, a4) -- Line: 273
    if a1._destroyed then
        return
    end

    if not a1._firstPerson and a2 then
        if a3 <= 0 then
            return
        end

        local CFrame_2 = a2.CFrame
        local AssemblyLinearVelocity = a2.AssemblyLinearVelocity

        if not a1._prevSwayVelocity then
            a1._prevSwayVelocity = AssemblyLinearVelocity
            return
        end

        local v1 = (AssemblyLinearVelocity - a1._prevSwayVelocity) / a3
        a1._prevSwayVelocity = AssemblyLinearVelocity
        local v2 = CFrame_2:VectorToObjectSpace(v1)
        local Magnitude = AssemblyLinearVelocity.Magnitude
        a1._swayPosVel = a1._swayPosVel - v2 * a1._swayAccelResponse * a3
        local _swayPos = a1._swayPos
        local _swayPosVel = a1._swayPosVel
        local _swayStiffness = a1._swayStiffness
        local _swayDamping = a1._swayDamping
        local v3 = _swayPosVel
            + (-_swayStiffness * (_swayPos - Vector3.new(0, 0, 0)) - _swayDamping * _swayPosVel)
                * a3
        a1._swayPos = _swayPos + v3 * a3
        a1._swayPosVel = v3
        local v4 = math.clamp(a4 or 0, 0, 1.4) ^ a1._swaySwayCurveExp
        a1._swayBobPhase = (a1._swayBobPhase
            + a3 * (a1._swaySwayFreqBase + v4 * a1._swaySwayFreqVneGain))
            % 6.283185307179586
        local v5 = a1._swaySwayAmplitudeIdle + v4 * (1 - a1._swaySwayAmplitudeIdle)
        v4 = (math.sin(a1._swayBobPhase)) * a1._swaySwayAmplitude * v5
        local v6 = (math.sin(a1._swayBobPhase * 2)) * a1._swaySwayAmplitudeY * v5
        v5 = math.min(Magnitude * a1._swayPushbackPerStud, a1._swayPushbackMax)
        local CameraShake = shared.CameraShake

        if CameraShake == nil then
            CameraShake = 1
        end

        local CameraShakeHeli = shared.CameraShakeHeli

        if CameraShakeHeli == nil then
            CameraShakeHeli = 1
        end

        v1 = CameraShake * CameraShakeHeli
        local v7 = (a1._swayPos + Vector3.new(v4, v6, 0)) * v1
        v6 = Vector3.new(0, 0, v5)
        v4 = v7 + v6
        local Magnitude_2 = v4.Magnitude

        if a1._swayMaxPos < Magnitude_2 then
            v5 = a1._swayMaxPos / Magnitude_2
            v7 = v7 * v5
            v6 = v6 * v5
            v4 = v4.Unit * a1._swayMaxPos
        end

        a1._swayOffset = CFrame.new(v4)
        a1._swayWorldPos = CFrame_2:VectorToWorldSpace(v7)
        a1._swayCamPush = v6

        return
    end

    a1._prevSwayVelocity = nil
    a1._swayPos = Vector3.new(0, 0, 0)
    a1._swayPosVel = Vector3.new(0, 0, 0)
    a1._swayBobPhase = 0
    a1._swayOffset = CFrame.new()
    a1._swayWorldPos = Vector3.new(0, 0, 0)
    a1._swayCamPush = Vector3.new(0, 0, 0)
end

function u13.Destroy(a1) -- Line: 327
    a1._destroyed = true

    if a1._shakeConn then
        a1._shakeConn:Disconnect()

        a1._shakeConn = nil
    end

    if a1._shaker then
        a1._shaker:Stop()

        if a1._shaker._camShakeInstances then
            table.clear(a1._shaker._camShakeInstances)
        end
    end

    table.clear(a1._sustained)

    a1._shakeOffset = CFrame.new()
    a1._headOffset = CFrame.new()
    a1._shakeCF = CFrame.new()
    a1._headRotOffset = CFrame.new()
    a1._headWorldPos = Vector3.new(0, 0, 0)
    a1._swayWorldPos = Vector3.new(0, 0, 0)
    a1._swayCamPush = Vector3.new(0, 0, 0)
end

return u13