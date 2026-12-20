-- Script path: game:GetService("StarterGui").Freecam.FreecamScript.Modes.GoPro
-- Decompile time: 2.68 ms

return {
    Name = "GoPro",
    ToggleLock = function(a1) -- Line: 4
        a1._locked = not a1._locked
    end,
    Serialize = function(a1) -- Line: 8
        return {locked = not not a1._locked}
    end,
    Deserialize = function(a1, a2) -- Line: 12
        a1._pendingLocked = a2 and a2.locked or false
    end,
    OnEnter = function(a1, a2) -- Line: 17
        local state = a2.state
        local followAttach = a2.followAttach
        a1._locked = a1._pendingLocked or false
        a1._pendingLocked = nil
        a1._savedLocalPanning = state.useLocalPanning
        state.useLocalPanning = false

        if followAttach and followAttach.Parent then
            a1._localCF = followAttach.WorldCFrame:ToObjectSpace((CFrame.new(state.cameraPos)) * CFrame.fromEulerAnglesYXZ(state.cameraRot.X, state.cameraRot.Y, state.cameraRoll))
            a1._lastWorldRot = Vector2.new(state.cameraRot.X, state.cameraRot.Y)
            a1._lastWorldRoll = state.cameraRoll

            return
        end

        a1._localCF = nil
    end,
    OnExit = function(a1, a2) -- Line: 38
        a2.state.useLocalPanning = true
        a1._savedLocalPanning = nil
        a1._localCF = nil
        a1._lastWorldRot = nil
        a1._lastWorldRoll = nil
    end,
    Step = function(a1, a2) -- Line: 47
        local state = a2.state
        local followAttach = a2.followAttach

        if followAttach and followAttach.Parent and a1._localCF then
            local v1 = CFrame.fromEulerAnglesYXZ(state.cameraRot.X - a1._lastWorldRot.X, state.cameraRot.Y - a1._lastWorldRot.Y, state.cameraRoll - a1._lastWorldRoll)
            a1._localCF = a1._localCF
                * CFrame.new(a1._locked and Vector3.new() or a2.vel * a2.NAV_GAIN * a2.dt)
                * v1
            v1 = followAttach.WorldCFrame * a1._localCF
            state.cameraPos = v1.Position
            local v2, v3, v4 = v1:ToEulerAnglesYXZ()
            state.cameraRot = Vector2.new(v2, v3)
            state.cameraRoll = v4
            a1._lastWorldRot = state.cameraRot
            a1._lastWorldRoll = state.cameraRoll

            return v1
        end

        return nil
    end,
}