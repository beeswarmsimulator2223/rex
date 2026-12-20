-- Script path: game:GetService("ReplicatedStorage").TANMKCameraShake
-- Decompile time: 1.29 ms

local CameraShaker = require(script.CameraShaker)
local CurrentCamera = workspace.CurrentCamera
local u10 = CameraShaker.new(
    Enum.RenderPriority.Camera.Value,
    function(a1) -- Line: 3; upvalues: CurrentCamera (val)
        CurrentCamera.CFrame = CurrentCamera.CFrame * a1
    end
)

u10:Start()

return {
    ShakeOnce = function(a1, ...) -- Line: 10; upvalues: u10 (val)
        u10:ShakeOnce(...)
    end,
}