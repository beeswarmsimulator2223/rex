-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.GyroAim
-- Decompile time: 2.77 ms

local UserInputService = game:GetService("UserInputService")
local v1 = {}
local GyroscopeEnabled = UserInputService.GyroscopeEnabled

if GyroscopeEnabled then
    GyroscopeEnabled = not UserInputService.VREnabled
end

local u9 = nil
local u10 = -1
local zero = Vector2.zero

function v1.available() -- Line: 13; upvalues: GyroscopeEnabled (val)
    return GyroscopeEnabled
end

function v1.getDelta()
    -- Line: 17
    -- upvalues: GyroscopeEnabled (val), u10 (ref), zero (ref), UserInputService (val), u9 (ref)
    if GyroscopeEnabled and not workspace:GetAttribute("GyroAimDisabled") then
        local DeviceRotation_2, v1
        local v2 = time()

        if v2 == u10 then
            return zero
        end

        u10 = v2
        _, DeviceRotation_2 = UserInputService:GetDeviceRotation()
        local v3 = u9
        u9 = DeviceRotation_2

        if not v3 then
            zero = Vector2.zero
            return zero
        end

        v2 = (v3:Inverse() * DeviceRotation_2):ToEulerAnglesYXZ()
        _, v1 = (DeviceRotation_2 * v3:Inverse()):ToEulerAnglesYXZ()

        if (math.abs(v2)) < 0.00034906585039886593 then
            v2 = 0
        end

        if (math.abs(v1)) < 0.00034906585039886593 then
            v1 = 0
        end

        if not (0.5235987755982988 < (math.abs(v2))) and not (0.5235987755982988 < (math.abs(v1))) then
            local v4 = workspace:GetAttribute("GyroAimSensitivity") or 2
            zero = Vector2.new(-v1 * (shared.xGyroSens or v4), v2 * (shared.yGyroSens or v4))

            return zero
        end

        zero = Vector2.zero

        return zero
    end

    return Vector2.zero
end

return v1