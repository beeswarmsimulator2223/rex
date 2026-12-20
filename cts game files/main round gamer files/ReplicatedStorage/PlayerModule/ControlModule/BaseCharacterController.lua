-- Script path: game:GetService("ReplicatedStorage").PlayerModule.ControlModule.BaseCharacterController
-- Decompile time: 1.42 ms

local u0 = {}
u0.__index = u0

function u0.new() -- Line: 8; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.enabled = false
    v1.moveVector = Vector3.new(0, 0, 0)
    v1.moveVectorIsCameraRelative = true
    v1.isJumping = false

    return v1
end

function u0.OnRenderStepped(a1, a2) -- Line: 17; types: a1: table, a2: number
end

function u0.GetMoveVector(a1) -- Line: 21
    return a1.moveVector
end

function u0.IsMoveVectorCameraRelative(a1) -- Line: 25
    return a1.moveVectorIsCameraRelative
end

function u0.GetIsJumping(a1) -- Line: 29
    return a1.isJumping
end

function u0.Enable(a1, a2) -- Line: 33; types: a1: table, a2: boolean
    error("BaseCharacterController:Enable must be overridden in derived classes and should not be called.")
    return false
end

return u0