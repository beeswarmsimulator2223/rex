-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.FCS
-- Decompile time: 1.76 ms

return {
    computeLead = function(a1) -- Line: 6
        local gunPos = a1.gunPos
        local gunVel = a1.gunVel
        local hitPos = a1.hitPos
        local hitPart = a1.hitPart
        local shellSpeed = a1.shellSpeed
        local shellGravity = a1.shellGravity
        local elevationAngle = a1.elevationAngle
        local anticipateSlew = a1.anticipateSlew
        local v1 = a1.slewLag or 0.1
        local v2 = shellSpeed * math.cos(elevationAngle)
        local v3 = hitPart.AssemblyLinearVelocity - gunVel
        local v4 = hitPos
        local v5 = nil
        local Magnitude = nil
        local v6 = nil

        for i = 1, 10 do
            Magnitude = (gunPos - v4).Magnitude
            v5 = Magnitude / v2
            v4 = hitPos + v3 * (anticipateSlew and v5 + v1 or v5)
            v6 = Vector3.new(v4.X, v4.Y + 0.5 * (shellGravity * workspace.Gravity / 35) * v5 ^ 2, v4.Z)
        end

        return v6, v5, Magnitude
    end,
}