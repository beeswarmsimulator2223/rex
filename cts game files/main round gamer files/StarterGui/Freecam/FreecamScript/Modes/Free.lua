-- Script path: game:GetService("StarterGui").Freecam.FreecamScript.Modes.Free
-- Decompile time: 10.29 ms

return {
    Name = "Free",
    OnEnter = function(a1, a2) -- Line: 4
    end,
    OnExit = function(a1, a2) -- Line: 5
    end,
    Step = function(a1, a2) -- Line: 7
        local state = a2.state
        state.cameraPos = state.cameraPos
            + (((CFrame.new(state.cameraPos)) * (CFrame.fromEulerAnglesYXZ(state.cameraRot.x, state.cameraRot.y, state.cameraRoll))):vectorToWorldSpace(a2.vel * a2.NAV_GAIN * a2.dt))

        return (CFrame.new(state.cameraPos))
            * CFrame.fromEulerAnglesYXZ(state.cameraRot.x, state.cameraRot.y, state.cameraRoll)
    end,
}