-- Script path: game:GetService("StarterGui").Freecam.FreecamScript.Modes.Projectile
-- Decompile time: 7.05 ms

local v1 = {Name = "Projectile"}
local u2 = {"Shell", "ATGMShell"}

local function findNearest(a1) -- Line: 8; upvalues: u2 (val)
    local Magnitude, v1
    local Projectiles = workspace:FindFirstChild("Projectiles")

    if not Projectiles then
        return nil
    end

    local v2 = 178500
    local v3 = nil

    for i, v in ipairs(Projectiles:GetChildren()) do
        v1 = false

        for i2, i3 in ipairs(u2) do
            if v:HasTag(i3) then
                v1 = true
                break
            end
        end

        if v1 then
            Magnitude = (v.Position - v4).Magnitude

            if Magnitude < v2 then
                v2 = Magnitude
                v3 = v
            end
        end
    end

    return v3
end

function v1.OnEnter(a1, a2) -- Line: 24
    a1._velocity = Vector3.new()
    a1._projOffset = Vector3.new()
    a1._lastTracked = nil
    a1._locked = false
    a2.state.orbitDistance = a2.state.orbitDistance or 2
end

function v1.OnExit(a1, a2) -- Line: 32
    a1._velocity = Vector3.new()
    a1._projOffset = Vector3.new()
    a1._lastTracked = nil
    a1._locked = false
end

function v1.Lock(a1) -- Line: 39
    if a1._lastTracked then
        a1._locked = true
    end
end

function v1.Unlock(a1) -- Line: 45
    a1._locked = false
end

function v1.Step(a1, a2) -- Line: 49; upvalues: findNearest (val)
    local _lastTracked
    local state = a2.state
    local v1 = CFrame.fromEulerAnglesYXZ(state.cameraRot.x, state.cameraRot.y, state.cameraRoll)
    local v2 = v1:vectorToWorldSpace(a2.vel * a2.NAV_GAIN * a2.dt)
    a1._velocity = a1._velocity + v2

    if not a1._locked or not a1._lastTracked or not a1._lastTracked.Parent then
        a1._locked = false
        _lastTracked = findNearest(workspace.CurrentCamera.CFrame.Position)
    else
        _lastTracked = a1._lastTracked
    end

    if state.turntableMode then
        state.orbitDistance = math.max(state.orbitDistance + a2.vel.Z * a2.dt * a2.NAV_GAIN.Z * 0.1, 0.1)
    else
        a1._projOffset = a1._projOffset + v2
    end

    if not _lastTracked then
        if a1._locked then
            a1._locked = false
        end

        state.cameraPos = workspace.CurrentCamera.CFrame.Position + a1._velocity
    else
        if a1._lastTracked ~= _lastTracked then
            a1._projOffset = _lastTracked.CFrame.LookVector * 2
            a1._lastTracked = _lastTracked
            state.orbitDistance = 2
        end

        if not state.turntableMode then
            state.cameraPos = _lastTracked.Position + a1._projOffset
        else
            state.cameraPos = _lastTracked.Position + v1.LookVector * -state.orbitDistance
        end
    end

    return CFrame.new(state.cameraPos) * v1
end

return v1