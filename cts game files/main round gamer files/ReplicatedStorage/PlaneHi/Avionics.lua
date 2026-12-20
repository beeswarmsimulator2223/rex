-- Script path: game:GetService("ReplicatedStorage").PlaneHi.Avionics
-- Decompile time: 15.04 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2, a3) -- Line: 4; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.model = a1
    v1.config = a2
    v1.heliModules = a3
    v1.cyclicAuthority = a2.CYCLIC_AUTHORITY
    v1.cyclicDamping = a2.CYCLIC_DAMPING
    v1.cyclicTiltAngle = a2.CYCLIC_TILT_ANGLE
    v1.collectiveMin = a2.COLLECTIVE_MIN
    v1.collectiveMax = a2.COLLECTIVE_MAX
    v1.collectiveRate = a2.COLLECTIVE_RATE
    v1.collective = 0
    v1.collectiveInput = 0

    return v1
end

function u0.fitted(a1, a2) -- Line: 26
    local _pairs = pairs

    for k, v in _pairs(
        a1 and a1.Avionics or {}
    ) do
        if v:GetAttribute("FBW") == true then
            return true
        end
    end

    local v1 = false

    if a2 ~= nil then
        v1 = a2:GetAttribute("FBW") == true
    end

    return v1
end

function u0.LawCeiling(a1) -- Line: 40
    local HealthPercent = a1:GetHealthPercent()

    if HealthPercent < (a1.config.AVIONICS_DIRECT_BELOW or 0.25) then
        return 0
    end

    if HealthPercent < (a1.config.AVIONICS_ALTN_BELOW or 0.6) then
        return 1
    end

    return 2
end

function u0:GetHealthPercent() -- Line: 50
    if self.heliModules and self.heliModules.Avionics then
        local Attribute, Attribute_2, model
        local v1 = 0
        local v2 = 0
        local v3 = 0

        for k, v in pairs(self.heliModules.Avionics) do
            Attribute = v:GetAttribute("Health")
            Attribute_2 = v:GetAttribute("TotalHealth")

            if Attribute and Attribute_2 then
                model = self.model

                if not v:IsDescendantOf(model) then
                    Attribute = 0
                end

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

function u0.GetGUICapabilities(a1) -- Line: 80
    local HealthPercent = a1:GetHealthPercent()
    return {
        showRPM = HealthPercent > 0.1,
        showCollective = HealthPercent > 0.2,
        showFuel = HealthPercent > 0.3,
        showSpeed = HealthPercent > 0.4,
        showTemp = HealthPercent > 0.5,
    }
end

function u0.UpdateCollective(a1, a2, a3, a4) -- Line: 92
    if a2 then
        a1.collective = a1.collective + a1.collectiveRate * a4
    elseif a3 then
        a1.collective = a1.collective - a1.collectiveRate * a4
    end

    a1.collective = math.clamp(a1.collective, a1.collectiveMin, a1.collectiveMax)
    a1.collectiveInput = a1.collectiveInput
        + (a1.collective - a1.collectiveInput)
            * (1 - math.exp(-a1.collectiveRate * a4))

    return a1.collective
end

function u0.SetCollective(a1, a2) -- Line: 103
    a1.collective = math.clamp(a2, a1.collectiveMin, a1.collectiveMax)
end

function u0.ApplyCyclicControl(a1, a2, a3, a4, a5, a6, a7) -- Line: 107
    local v1, v2
    local v3 = math.clamp(a1.collective / 0.15, 0.08, 1)

    if a7.pitch then
        v1 = -a5.X * a1.cyclicDamping * a6
        v2 = (a2 * a1.cyclicAuthority * a6 + v1) * a6 * v3
        a7.pitch.Torque = Vector3.new(1, 0, 0) * v2 * a4 * 10
    end

    if a7.roll then
        v1 = -a5.Z * a1.cyclicDamping * a6
        v2 = (a3 * a1.cyclicAuthority * a6 + v1) * a6 * v3
        a7.roll.Torque = Vector3.new(0, 0, 1) * v2 * a4 * 10
    end

    return a2 * a6 * v3
end

function u0.GetCollective(a1) -- Line: 123
    return a1.collective
end

function u0.GetCollectiveInput(a1) -- Line: 127
    return a1.collectiveInput
end

return u0