-- Script path: game:GetService("StarterGui").Freecam.FreecamScript.Modes.Follow
-- Decompile time: 2.41 ms

return {
    Name = "Follow",
    OnEnter = function(a1, a2) -- Line: 4
        a1._offset = Vector3.new()
        a2.state.orbitDistance = a2.state.orbitDistance or 2
    end,
    OnExit = function(a1, a2) -- Line: 9
        a1._offset = Vector3.new()
    end,
    Step = function(a1, a2) -- Line: 13
        local state = a2.state
        local followAttach = a2.followAttach

        if followAttach and followAttach.Parent then
            local v1 = CFrame.fromEulerAnglesYXZ(state.cameraRot.x, state.cameraRot.y, state.cameraRoll)
            local v2 = v1:vectorToWorldSpace(a2.vel * a2.NAV_GAIN * a2.dt)

            if state.turntableMode then
                state.orbitDistance = math.max(state.orbitDistance + a2.vel.Z * a2.dt * a2.NAV_GAIN.Z * 0.1, 0.1)
                state.cameraPos = followAttach.WorldPosition
                    + v1.LookVector * -state.orbitDistance
            else
                a1._offset = a1._offset + v2
                state.cameraPos = followAttach.WorldPosition + a1._offset
            end

            return CFrame.new(state.cameraPos) * v1
        end

        return nil
    end,
}