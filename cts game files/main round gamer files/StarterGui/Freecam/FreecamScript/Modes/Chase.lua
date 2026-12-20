-- Script path: game:GetService("StarterGui").Freecam.FreecamScript.Modes.Chase
-- Decompile time: 31.46 ms

local v1 = {Name = "Chase"}
local UserInputService = game:GetService("UserInputService")

local function springNew(a1, a2) -- Line: 6
    return {f = a1, p = a2, v = a2 * 0}
end

local function springStep(a1, a2, a3) -- Line: 9
    local v1 = a1.f * 2 * 3.141592653589793
    local v2 = a3 - a1.p
    local v3 = math.exp(-v1 * a2)
    local v4 = a3 + (a1.v * a2 - v2 * (v1 * a2 + 1)) * v3
    local v5 = (v1 * a2 * (v2 * v1 - a1.v) + a1.v) * v3
    a1.p = v4
    a1.v = v5

    return v4
end

local function wrapAngle(a1, a2) -- Line: 19
    local v1 = (a1 - a2) % 6.283185307179586

    if v1 > 3.141592653589793 then
        v1 = v1 - 6.283185307179586
    end

    if v1 < -3.141592653589793 then
        v1 = v1 + 6.283185307179586
    end

    return a2 + v1
end

function v1.OnEnter(a1, a2) -- Line: 32
    local followAttach = a2.followAttach
    local CurrentCamera = workspace.CurrentCamera
    local v1, v2 = CurrentCamera.CFrame:ToEulerAnglesYXZ()
    local Position_2 = followAttach
        and followAttach.Parent
            and followAttach.Parent.CFrame:PointToObjectSpace(CurrentCamera.CFrame.Position)
        or CurrentCamera.CFrame.Position
    a1._offset = Position_2
    local LookVector = CurrentCamera.CFrame.LookVector
    local v3 = Vector3.new(-LookVector.X, 0, -LookVector.Z)
    a1._chaseBack = 0.001 < v3.Magnitude and v3.Unit or Vector3.new(0, 0, 1)
    a1._backDist = math.clamp((CurrentCamera.CFrame.Position - (followAttach and followAttach.Parent and followAttach.WorldPosition or CurrentCamera.CFrame.Position)):Dot(a1._chaseBack), 2, 60)
    local v4 = Vector3.new()
    a1._spring = {f = 3, p = v4, v = v4 * 0}
    a1._basePos = CurrentCamera.CFrame.Position
    a1._velocity = Vector3.new()
    a1._pitchSpring = {f = 2, p = v1, v = v1 * 0}
    a1._yawSpring = {f = 2, p = v2, v = v2 * 0}
end

function v1.OnExit(a1, a2) -- Line: 59
    a1._offset = Vector3.new()
end

function v1.Step(a1, a2) -- Line: 63; upvalues: UserInputService (val)
    local state = a2.state
    local followAttach = a2.followAttach

    if followAttach and followAttach.Parent then
        local v1
        local v2 = 0

        if UserInputService:IsKeyDown(Enum.KeyCode.Up) then
            v2 = -1
        end

        if UserInputService:IsKeyDown(Enum.KeyCode.Down) then
            v2 = 1
        end

        if v2 ~= 0 then
            a1._backDist = math.clamp(a1._backDist + v2 * 20 * a2.dt, 2, 60)
            local WorldPosition = followAttach.WorldPosition
            v1 = WorldPosition + a1._chaseBack * a1._backDist
                + Vector3.new(0, (a1._basePos + a1._velocity - WorldPosition).Y, 0)
            a1._offset = followAttach.Parent.CFrame:PointToObjectSpace(v1)
            a1._basePos = v1
            a1._velocity = Vector3.new()
            a1._spring.p = Vector3.new()
            a1._spring.v = Vector3.new()
        end

        v2 = CFrame.fromEulerAnglesYXZ(a1._pitchSpring.p, a1._yawSpring.p, state.cameraRoll)
        a1._velocity = a1._velocity
            + (v2:VectorToWorldSpace(a2.vel * a2.NAV_GAIN * a2.dt))
        local v3 = a1._basePos + a1._velocity
        v1 = followAttach.Parent.CFrame:PointToWorldSpace(a1._offset)
        local _spring = a1._spring
        local dt_2 = a2.dt
        local v4 = v1 - v3
        local v5 = _spring.f * 2 * 3.141592653589793
        local v6 = v4 - _spring.p
        local v7 = math.exp(-v5 * dt_2)
        local v8 = v4 + (_spring.v * dt_2 - v6 * (v5 * dt_2 + 1)) * v7
        local v9 = (v5 * dt_2 * (v6 * v5 - _spring.v) + _spring.v) * v7
        _spring.p = v8
        _spring.v = v9
        v1 = v3 + v8
        v3 = followAttach.WorldPosition - v1
        local Magnitude = v3.Magnitude

        if Magnitude < 0.01 then
            state.cameraPos = v1
            state.cameraRot = Vector2.new(a1._pitchSpring.p, a1._yawSpring.p)

            return CFrame.new(v1) * v2
        end

        v3 = v3 / Magnitude
        v8 = math.atan2(-v3.X, -v3.Z)
        v2 = math.asin((math.clamp(v3.Y, -1, 1)))
        local p = a1._yawSpring.p
        local v10 = (v8 - p) % 6.283185307179586

        if v10 > 3.141592653589793 then
            v10 = v10 - 6.283185307179586
        end

        if v10 < -3.141592653589793 then
            v10 = v10 + 6.283185307179586
        end

        v3 = p + v10
        local _pitchSpring = a1._pitchSpring
        local dt_3 = a2.dt
        v4 = _pitchSpring.f * 2 * 3.141592653589793
        v5 = v2 - _pitchSpring.p
        v6 = math.exp(-v4 * dt_3)
        v8 = v2 + (_pitchSpring.v * dt_3 - v5 * (v4 * dt_3 + 1)) * v6
        v7 = (v4 * dt_3 * (v5 * v4 - _pitchSpring.v) + _pitchSpring.v) * v6
        _pitchSpring.p = v8
        _pitchSpring.v = v7
        local _yawSpring = a1._yawSpring
        local dt_4 = a2.dt
        v4 = _yawSpring.f * 2 * 3.141592653589793
        v5 = v3 - _yawSpring.p
        v6 = math.exp(-v4 * dt_4)
        v2 = v3 + (_yawSpring.v * dt_4 - v5 * (v4 * dt_4 + 1)) * v6
        v7 = (v4 * dt_4 * (v5 * v4 - _yawSpring.v) + _yawSpring.v) * v6
        _yawSpring.p = v2
        _yawSpring.v = v7
        state.cameraPos = v1
        state.cameraRot = Vector2.new(v8, v2)

        return (CFrame.new(v1)) * CFrame.fromEulerAnglesYXZ(v8, v2, state.cameraRoll)
    end

    return nil
end

return v1