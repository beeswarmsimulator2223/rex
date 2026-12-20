-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.testdriveclient.FreecamNormal.CameraShaker.CameraShakePresets
-- Decompile time: 2.29 ms

local CameraShakeInstance = require(script.Parent.CameraShakeInstance)
local u5 = {}

function u5.Bump() -- Line: 5; upvalues: CameraShakeInstance (val)
    local v1 = CameraShakeInstance.new(2.5, 4, 0.1, 0.75)
    v1.PositionInfluence = Vector3.new(0.15000000596046448, 0.15000000596046448, 0.15000000596046448)
    v1.RotationInfluence = Vector3.new(1, 1, 1)

    return v1
end

function u5.Explosion() -- Line: 12; upvalues: CameraShakeInstance (val)
    local v1 = CameraShakeInstance.new(5, 10, 0, 1.5)
    v1.PositionInfluence = Vector3.new(0.25, 5, 0.25)
    v1.RotationInfluence = Vector3.new(10, 1, 10)

    return v1
end

function u5.Earthquake() -- Line: 19; upvalues: CameraShakeInstance (val)
    local v1 = CameraShakeInstance.new(0.6, 3.5, 2, 10)
    v1.PositionInfluence = Vector3.new(0.25, 0.25, 0.25)
    v1.RotationInfluence = Vector3.new(1, 1, 4)

    return v1
end

function u5.BadTrip() -- Line: 26; upvalues: CameraShakeInstance (val)
    local v1 = CameraShakeInstance.new(10, 0.15, 5, 10)
    v1.PositionInfluence = Vector3.new(0, 0, 0.15000000596046448)
    v1.RotationInfluence = Vector3.new(2, 1, 4)

    return v1
end

function u5.HandheldCamera() -- Line: 33; upvalues: CameraShakeInstance (val)
    local v1 = CameraShakeInstance.new(1, 0.25, 5, 10)
    v1.PositionInfluence = Vector3.new(0, 0, 0)
    v1.RotationInfluence = Vector3.new(1, 0.5, 0.5)

    return v1
end

function u5.Vibration() -- Line: 40; upvalues: CameraShakeInstance (val)
    local v1 = CameraShakeInstance.new(0.4, 20, 2, 2)
    v1.PositionInfluence = Vector3.new(0, 0.15000000596046448, 0)
    v1.RotationInfluence = Vector3.new(1.25, 0, 4)

    return v1
end

function u5.RoughDriving() -- Line: 47; upvalues: CameraShakeInstance (val)
    local v1 = CameraShakeInstance.new(1, 2, 1, 1)
    v1.PositionInfluence = Vector3.new(0, 0, 0)
    v1.RotationInfluence = Vector3.new(1, 1, 1)

    return v1
end

return (setmetatable(
    {},
    {
        __index = function(a1, a2) -- Line: 57; upvalues: u5 (val)
            local v1 = u5[a2]

            if type(v1) == "function" then
                return v1()
            end

            error("No preset found with index \"" .. a2 .. "\"")
        end,
    }
))