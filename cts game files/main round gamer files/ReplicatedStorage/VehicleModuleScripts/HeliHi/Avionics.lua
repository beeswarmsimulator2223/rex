-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.Avionics
-- Decompile time: 10.71 ms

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
    v1._moiCache = nil
    v1._moiCacheTime = 0

    return v1
end

function u0:_getMoI() -- Line: 25
    local Mass, Size, v1, v2, v3
    local v4 = tick()

    if self._moiCache and v4 - self._moiCacheTime < 0.5 then
        return self._moiCache
    end

    local model = self.model and self.model.Parent

    if not model then
        return {pitch = 1, roll = 1}
    end

    local CFrame = self.model.CFrame
    local v5 = 0
    local v6 = 0

    for i, v in ipairs(model:GetDescendants()) do
        if v:IsA("BasePart") and not v.Massless then
            Mass = v:GetMass()
            v1 = (CFrame:PointToObjectSpace(v.Position))
                - CFrame:PointToObjectSpace(self.model.AssemblyCenterOfMass)
            Size = v.Size
            v2 = Size.X * Size.X
            v3 = Size.Y * Size.Y
            v5 = v5 + Mass * (v3 + Size.Z * Size.Z) / 12
                + Mass * (v1.Y * v1.Y + v1.Z * v1.Z)
            v6 = v6 + Mass * (v2 + v3) / 12
                + Mass * (v1.X * v1.X + v1.Y * v1.Y)
        end
    end

    self._moiCache = {pitch = v5, roll = v6}
    self._moiCacheTime = v4

    return self._moiCache
end

function u0.GetMoI(a1) -- Line: 55
    return a1:_getMoI()
end

function u0:GetHealthPercent() -- Line: 59
    if self.heliModules and self.heliModules.Avionics then
        local Attribute, Attribute_2
        local v1 = 0
        local v2 = 0
        local v3 = 0

        for k, v in pairs(self.heliModules.Avionics) do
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

function u0.GetGUICapabilities(a1) -- Line: 86
    local HealthPercent = a1:GetHealthPercent()
    return {
        showRPM = HealthPercent > 0.1,
        showCollective = HealthPercent > 0.2,
        showFuel = HealthPercent > 0.3,
        showSpeed = HealthPercent > 0.4,
        showTemp = HealthPercent > 0.5,
    }
end

function u0.UpdateCollective(a1, a2, a3, a4) -- Line: 98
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

function u0.SetCollective(a1, a2) -- Line: 109
    local v1 = math.clamp(a2, a1.collectiveMin, a1.collectiveMax)
    a1.collective = v1
    a1.collectiveInput = v1
end

function u0.ApplyCyclicControl(a1, a2, a3, a4, a5, a6, a7) -- Line: 115
    local v1
    local v2 = math.clamp(a1.collective / 0.15, 0.5, 1)
    local v3 = a1.config.CYCLIC_INERTIA_PITCH or 1
    local v4 = a1.config.CYCLIC_INERTIA_ROLL or 1
    local v5 = a1:_getMoI()

    if a7.pitch then
        v1 = -a5.X * a1.cyclicDamping * a6
        local v6 = (a2 * a1.cyclicAuthority * a6 + v1) * v2
        a7.pitch.Torque = Vector3.new(1, 0, 0) * v6 * v5.pitch * 10 / v3
    end

    if a7.roll then
        v3 = -a5.Z * a1.cyclicDamping * a6
        v1 = (a3 * a1.cyclicAuthority * a6 + v3) * v2
        a7.roll.Torque = Vector3.new(0, 0, 1) * v1 * v5.roll * 10 / v4
    end

    return a2 * a6 * v2
end

function u0.GetCollective(a1) -- Line: 136
    return a1.collective
end

function u0.GetCollectiveInput(a1) -- Line: 140
    return a1.collectiveInput
end

return u0