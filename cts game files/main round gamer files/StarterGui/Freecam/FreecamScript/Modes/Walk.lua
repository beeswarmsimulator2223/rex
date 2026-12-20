-- Script path: game:GetService("StarterGui").Freecam.FreecamScript.Modes.Walk
-- Decompile time: 12.02 ms

local v1 = {Name = "Walk"}
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local function eyeHeight(a1) -- Line: 24
    local minHeight = a1.minHeight

    if minHeight and not (minHeight <= 0) then
        return minHeight
    end

    return 5.3549999999999995
end

local function buildRaycastParams() -- Line: 30; upvalues: Workspace (val)
    local v1 = RaycastParams.new()
    v1.FilterType = Enum.RaycastFilterType.Exclude
    local v2 = {Workspace.CurrentCamera}
    local FreecamMarkers = Workspace:FindFirstChild("FreecamMarkers")

    if FreecamMarkers then
        table.insert(v2, FreecamMarkers)
    end

    v1.FilterDescendantsInstances = v2
    v1.IgnoreWater = true

    return v1
end

local function approach(a1, a2, a3, a4) -- Line: 41
    if a3 <= 0 then
        return a2
    end

    local v1 = 1 - (math.exp(-a4 / a3))

    return a1 + (a2 - a1) * v1
end

function v1.OnEnter(a1, a2) -- Line: 47; upvalues: buildRaycastParams (val)
    a1._verticalVel = 0
    a1._grounded = false
    a1._params = buildRaycastParams()
    a1._horizVel = Vector3.new()
    a1._runBlend = 0
end

function v1.OnExit(a1, a2) -- Line: 55
    a1._verticalVel = 0
    a1._horizVel = Vector3.new()
end

function v1.Step(a1, a2) -- Line: 60; upvalues: UserInputService (val), Workspace (val)
    local v1, v2
    local state = a2.state
    local dt = a2.dt

    if dt <= 0 then
        dt = 0.016666666666666666
    end

    local v3 = 0
    local v4 = 0

    if UserInputService:IsKeyDown(Enum.KeyCode.W) then
        v3 = v3 + 1
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.S) then
        v3 = v3 - 1
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.D) then
        v4 = v4 + 1
    end

    if UserInputService:IsKeyDown(Enum.KeyCode.A) then
        v4 = v4 - 1
    end

    local v5 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
    local v6 = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
        or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
    local _runBlend = a1._runBlend
    local v7 = 1 - (math.exp(-dt / 0.45))
    a1._runBlend = _runBlend + ((if not v5 then 0 else 1) - _runBlend) * v7
    v5 = (if not v6 then 18 + 14 * a1._runBlend else 7) * state.navSpeed
    local Y = state.cameraRot.Y
    local v8 = Vector3.new(-math.sin(Y), 0, -(math.cos(Y)))
    local v9 = Vector3.new(math.cos(Y), 0, -(math.sin(Y)))
    v6 = v8 * v3 + v9 * v4
    v6 = if not (0.001 < v6.Magnitude) then Vector3.new() else v6.Unit * v5
    v9 = true

    if v3 == 0 then
        v9 = v4 ~= 0
    end

    v8 = if not v9 then 0.28 else 0.12
    local _horizVel = a1._horizVel
    local X = _horizVel.X
    local X_2 = v6.X

    if not (v8 <= 0) then
        v5 = 1 - (math.exp(-dt / v8))
        v1 = X + (X_2 - X) * v5
    else
        v1 = X_2
    end

    local Z = _horizVel.Z
    local Z_2 = v6.Z

    if not (v8 <= 0) then
        v4 = 1 - (math.exp(-dt / v8))
        v2 = Z + (Z_2 - Z) * v4
    else
        v2 = Z_2
    end

    a1._horizVel = Vector3.new(v1, 0, v2)
    v9 = state.cameraPos
        + Vector3.new(a1._horizVel.X * dt, 0, a1._horizVel.Z * dt)
    local minHeight = state.minHeight
    local v10 = Vector3.new(v9.X, state.cameraPos.Y - (if not minHeight then 5.3549999999999995 else if not (minHeight <= 0) then minHeight else 5.3549999999999995) + 1, v9.Z)
    local _params = a1._params
    v3 = Workspace:Raycast(v10, Vector3.new(0, -4097, 0), _params)
    v3 = (v3 and v3.Position.Y or (-1 / 0)) + v8

    if a1._grounded and UserInputService:IsKeyDown(Enum.KeyCode.Space) then
        a1._verticalVel = 16
        a1._grounded = false
    end

    a1._verticalVel = a1._verticalVel - 35 * dt
    v10 = state.cameraPos.Y + a1._verticalVel * dt

    if not (v10 <= v3) then
        a1._grounded = false
    else
        if v10 < state.cameraPos.Y then
            v10 = v3
        elseif not (a1._verticalVel < 0) then
            local Y_4 = state.cameraPos.Y
            v8 = 1 - (math.exp(-dt / 0.1))
            v10 = Y_4 + (v3 - Y_4) * v8
        else
            v10 = v3
        end

        a1._verticalVel = 0
        a1._grounded = true
    end

    state.cameraPos = Vector3.new(v9.X, v10, v9.Z)

    return (CFrame.new(state.cameraPos))
        * CFrame.fromEulerAnglesYXZ(state.cameraRot.X, state.cameraRot.Y, state.cameraRoll)
end

return v1