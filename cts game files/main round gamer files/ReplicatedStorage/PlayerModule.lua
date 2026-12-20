-- Script path: game:GetService("ReplicatedStorage").PlayerModule
-- Decompile time: 0.97 ms

local u0 = {}
u0.__index = u0

function u0.new() -- Line: 6; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.cameras = require(script:WaitForChild("CameraModule"))
    v1.controls = require(script:WaitForChild("ControlModule"))

    return v1
end

function u0.GetCameras(a1) -- Line: 13
    return a1.cameras
end

function u0.GetControls(a1) -- Line: 17
    return a1.controls
end

function u0:GetClickToMoveController() -- Line: 21
    return self.controls:GetClickToMoveController()
end

return u0.new()