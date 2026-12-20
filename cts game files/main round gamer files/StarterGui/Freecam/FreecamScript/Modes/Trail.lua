-- Script path: game:GetService("StarterGui").Freecam.FreecamScript.Modes.Trail
-- Decompile time: 18.93 ms

local v1 = {Name = "Trail"}

local function springNew(a1, a2) -- Line: 4
    return {f = a1, p = a2, v = a2 * 0}
end

local function springStep(a1, a2, a3) -- Line: 7
    local v1 = a1.f * 2 * 3.141592653589793
    local v2 = a3 - a1.p
    local v3 = math.exp(-v1 * a2)
    local v4 = a3 + (a1.v * a2 - v2 * (v1 * a2 + 1)) * v3
    local v5 = (v1 * a2 * (v2 * v1 - a1.v) + a1.v) * v3
    a1.p = v4
    a1.v = v5

    return v4
end

function v1.OnEnter(a1, a2) -- Line: 17
    local followAttach = a2.followAttach
    local v1 = Vector3.new()
    a1._spring = {f = 0.4, p = v1, v = v1 * 0}
    a1._basePos = workspace.CurrentCamera.CFrame.Position
    a1._velocity = Vector3.new()
    local v2 = followAttach
        and followAttach.Parent
            and followAttach.Parent.CFrame:PointToObjectSpace(workspace.CurrentCamera.CFrame.Position)
        or Vector3.new()
    a1._offset = v2

    if a1._pendingRestore then
        local _pendingRestore = a1._pendingRestore
        a1._pendingRestore = nil
        a1._spring.f = _pendingRestore.springFreq
        a1._offset = _pendingRestore.offset
        a1._velocity = _pendingRestore.velocity
        a1._basePos = _pendingRestore.basePos
    end
end

function v1.OnExit(a1, a2) -- Line: 36
    a2.state.positionOffset = nil
end

function v1.Step(a1, a2) -- Line: 40
    local state = a2.state
    local followAttach = a2.followAttach

    if followAttach and followAttach.Parent then
        local UserInputService = game:GetService("UserInputService")

        if UserInputService:IsKeyDown(Enum.KeyCode.Minus) then
            a1._spring.f = math.min(a1._spring.f + a2.dt * 0.5, 3)
        elseif UserInputService:IsKeyDown(Enum.KeyCode.Equals)
            or UserInputService:IsKeyDown(Enum.KeyCode.Plus) then
            a1._spring.f = math.max(a1._spring.f - a2.dt * 0.5, 0.1)
        end

        local v1 = CFrame.fromEulerAnglesYXZ(state.cameraRot.X, state.cameraRot.Y, state.cameraRoll)
        a1._velocity = a1._velocity
            + (v1:VectorToWorldSpace(a2.vel * a2.NAV_GAIN * a2.dt))
        local v2 = a1._basePos + a1._velocity
        local v3 = followAttach.Parent.CFrame:PointToWorldSpace(a1._offset)
        local _spring_3 = a1._spring
        local dt_2 = a2.dt
        local v4 = v3 - v2
        local v5 = _spring_3.f * 2 * 3.141592653589793
        local v6 = v4 - _spring_3.p
        local v7 = math.exp(-v5 * dt_2)
        local v8 = v4 + (_spring_3.v * dt_2 - v6 * (v5 * dt_2 + 1)) * v7
        local v9 = (v5 * dt_2 * (v6 * v5 - _spring_3.v) + _spring_3.v) * v7
        _spring_3.p = v8
        _spring_3.v = v9
        state.cameraPos = v2 + v8

        return CFrame.new(state.cameraPos) * v1
    end

    return nil
end

function v1.Serialize(a1) -- Line: 64
    local v1 = {springFreq = a1._spring and a1._spring.f or 0.4}
    local _offset = a1._offset or Vector3.new()
    v1.offset = _offset
    local _velocity = a1._velocity or Vector3.new()
    v1.velocity = _velocity
    local _basePos = a1._basePos or Vector3.new()
    v1.basePos = _basePos

    return v1
end

function v1.Deserialize(a1, a2) -- Line: 73
    a1._pendingRestore = a2
end

return v1