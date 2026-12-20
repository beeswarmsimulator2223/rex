-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.Transmission
-- Decompile time: 3.81 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2) -- Line: 4; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.config = a1
    v1.heliModules = a2
    v1.rotorInertia = a1.ROTOR_INERTIA
    v1.minRPM = a1.ROTOR_MIN_RPM
    v1.maxRPM = a1.ROTOR_MAX_RPM
    v1.idleRPM = a1.ROTOR_IDLE_RPM

    return v1
end

function u0:GetHealthPercent() -- Line: 17
    if self.heliModules and self.heliModules.Transmission then
        local Attribute, Attribute_2
        local v1 = 0
        local v2 = 0
        local v3 = 0

        for k, v in pairs(self.heliModules.Transmission) do
            Attribute = v:GetAttribute("Health")
            Attribute_2 = v:GetAttribute("TotalHealth")

            if Attribute and Attribute_2 then
                v2 = v2 + Attribute
                v1 = v1 + Attribute_2
                v3 = v3 + 1
            end
        end

        if v3 ~= 0 and v1 ~= 0 then
            return v2 / v1
        end

        return 1
    end

    return 1
end

function u0:IsDestroyed() -- Line: 44
    if self.heliModules and self.heliModules.Transmission then
        local Attribute

        for k, v in pairs(self.heliModules.Transmission) do
            Attribute = v:GetAttribute("Health")

            if Attribute and Attribute <= 0 then
                return true
            end
        end

        return false
    end

    return false
end

function u0.UpdateRPM(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 59
    if a1:IsDestroyed() then
        return a2
    end

    local HealthPercent = a1:GetHealthPercent()
    local v1 = a3 * (HealthPercent * HealthPercent)
    local v2 = 0

    if v1 > 0 then
        v2 = v2 + v1 * 50 * a7
    end

    v1 = 1 - (a8 or 0) * 0.35
    v2 = v2 - a4 * a4 * 40 * a7 * v1
    v2 = v2 - 8 * a7

    if a5 < a1.config.AUTOROT_ENTRY_SPEED then
        v2 = v2 + math.abs(a5) * 0.5 * a7 * a1.config.AUTOROT_RPM_GAIN
    end

    return (math.max(a1.minRPM, (math.min(a1.maxRPM, a2 + v2 / a1.rotorInertia))))
end

function u0.GetIdleRPM(a1) -- Line: 91
    if a1:IsDestroyed() then
        return 1
    end

    return a1.idleRPM
end

return u0