-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.testdriveclient.FreecamNormal.CameraShaker.ShakeConfig
-- Decompile time: 7.15 ms

return {
    calculateShakeGunFX = function(a1, a2) -- Line: 3
        local v1 = math.abs((workspace.CurrentCamera.CFrame.Position - a2).Magnitude)
            / 3.57
        return {
            fadeIn = 0.3,
            intensity = (math.clamp(a1 ^ 2 / 200, 0.05, 10)) * (a1 / math.max(v1 ^ 2, 11)),
            roughness = math.clamp(a1 ^ 2 / 500, 0.01, 6),
            fadeOut = math.clamp(a1 ^ 2 / 800, 0.3, 0.8),
        }
    end,
    calculateShakeImpact = function(a1, a2) -- Line: 18
        local v1 = math.abs((workspace.CurrentCamera.CFrame.Position - a2).Magnitude)
            / 3.57
        return {
            fadeIn = 0.4,
            intensity = (math.clamp(a1 ^ 1.73 / 700, 0.1, 10)) * (30 / math.max(v1 ^ 1.4, 11)),
            roughness = math.clamp(a1 ^ 1.65 / 500, 0.1, 4),
            fadeOut = math.clamp(a1 ^ 1.25 / 500, 2, 5),
        }
    end,
    calculateShakeTankDeath = function(a1, a2) -- Line: 34
        local v1 = math.abs((workspace.CurrentCamera.CFrame.Position - a1).Magnitude)
            / 3.57
        return {
            fadeIn = 0.3,
            intensity = (math.clamp(a2 ^ 1.73 / 300, 1, 10)) * (30 / math.max(v1 ^ 1.4, 20)),
            roughness = math.clamp(a2 ^ 1.65 / 500, 3, 3),
            fadeOut = math.clamp(a2 ^ 1.25 / 300, 3, 8),
        }
    end,
    calculateShakeFlyBy = function(a1, a2) -- Line: 50
        local v1 = math.abs((workspace.CurrentCamera.CFrame.Position - a2).Magnitude)
            / 3.57
        return {
            fadeIn = 0.25,
            intensity = (math.clamp(a1 ^ 2 / 1000, 0.1, 2.3)) * (30 / math.max(v1 ^ 1.1, 10)),
            roughness = math.clamp(a1 ^ 1.65 / 500, 0.1, 0.5),
            fadeOut = math.clamp(a1 ^ 1.7 / 500, 6, 15),
        }
    end,
    calculateHandHeldShake = function(a1) -- Line: 66
        local v1 = math.clamp(a1.Magnitude ^ 2 / 1, 1, 5000)
        return {
            fadeIn = 5,
            fadeOut = 4,
            positionInfluence = Vector3.new(20, 20, 20),
            rotationInfluence = Vector3.new(3, 3, 3),
            intensity = ((v1 * 1) ^ 1.15 + 1) * 0.2,
            roughness = (v1 * 0.2 + 1) * 0.01,
        }
    end,
}