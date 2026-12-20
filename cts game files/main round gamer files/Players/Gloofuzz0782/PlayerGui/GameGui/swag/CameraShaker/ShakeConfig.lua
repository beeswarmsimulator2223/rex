-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.GameGui.swag.CameraShaker.ShakeConfig
-- Decompile time: 2.77 ms

return {
    calculateShakeGunFX = function(a1, a2) -- Line: 3
        local v1 = math.abs((workspace.CurrentCamera.CFrame.Position - a2).Magnitude)
            / 3.57
        return {
            fadeIn = 0.2,
            intensity = (math.clamp(a1 ^ 1.73 / 800, 0.1, 10)) * (30 / math.max(v1 ^ 1.4, 11)),
            roughness = math.clamp(a1 ^ 1.65 / 700, 0.1, 8),
            fadeOut = math.clamp(a1 ^ 1.25 / 200, 0.4, 1),
        }
    end,
    calculateShakeImpact = function(a1, a2) -- Line: 18
        local v1 = math.abs((workspace.CurrentCamera.CFrame.Position - a2).Magnitude)
            / 3.57
        return {
            fadeIn = 0.1,
            intensity = (math.clamp(a1 ^ 1.73 / 700, 0.1, 10)) * (30 / math.max(v1 ^ 1.4, 11)),
            roughness = math.clamp(a1 ^ 1.65 / 500, 0.1, 8),
            fadeOut = math.clamp(a1 ^ 1.25 / 500, 1, 3),
        }
    end,
    calculateShakeTankDeath = function(a1, a2) -- Line: 34
        local v1 = math.abs((workspace.CurrentCamera.CFrame.Position - a1).Magnitude)
            / 3.57
        return {
            fadeIn = 0.1,
            intensity = (math.clamp(a2 ^ 1.73 / 400, 0.01, 10)) * (30 / math.max(v1 ^ 1.4, 20)),
            roughness = math.clamp(a2 ^ 1.65 / 500, 1, 2),
            fadeOut = math.clamp(a2 ^ 1.25 / 300, 8, 10),
        }
    end,
    calculateShakeFlyBy = function(a1, a2) -- Line: 50
        local v1 = math.abs((workspace.CurrentCamera.CFrame.Position - a2).Magnitude)
            / 3.57
        return {
            fadeIn = 0.25,
            intensity = (math.clamp(a1 ^ 2 / 1000, 0.1, 2.3)) * (30 / math.max(v1 ^ 1.3, 8)),
            roughness = math.clamp(a1 ^ 1.65 / 500, 0.1, 0.5),
            fadeOut = math.clamp(a1 ^ 1.25 / 500, 6, 15),
        }
    end,
}