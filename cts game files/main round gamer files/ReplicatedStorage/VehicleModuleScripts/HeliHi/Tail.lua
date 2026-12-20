-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.Tail
-- Decompile time: 4.69 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2, a3, a4) -- Line: 4; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.model = a1
    v1.config = a2
    v1.forces = a3
    v1.heliModules = a4
    v1.yawStability = a2.YAW_STABILITY
    v1.tailRotorAuthority = a2.TAIL_ROTOR_AUTHORITY

    return v1
end

function u0:_getYawMoI() -- Line: 17
    local Mass, Size, v1
    local v2 = tick()

    if self._moiCache and v2 - self._moiCacheTime < 0.5 then
        return self._moiCache
    end

    local model = self.model and self.model.Parent

    if not model then
        return 1
    end

    local CFrame = self.model.CFrame
    local v3 = 0

    for i, v in ipairs(model:GetDescendants()) do
        if v:IsA("BasePart") and not v.Massless then
            Mass = v:GetMass()
            v1 = (CFrame:PointToObjectSpace(v.Position))
                - CFrame:PointToObjectSpace(self.model.AssemblyCenterOfMass)
            Size = v.Size
            v3 = v3 + Mass * (Size.X * Size.X + Size.Z * Size.Z) / 12
                + Mass * (v1.X * v1.X + v1.Z * v1.Z)
        end
    end

    self._moiCache = v3
    self._moiCacheTime = v2

    return v3
end

function u0:GetHealthPercent() -- Line: 45
    if self.heliModules and self.heliModules.Tail then
        local Attribute, Attribute_2
        local v1 = 0
        local v2 = 0
        local v3 = 0

        for k, v in pairs(self.heliModules.Tail) do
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

function u0:CheckTailIntegrity() -- Line: 72
    if self.heliModules and self.heliModules.Tail then
        local Attribute

        for k, v in pairs(self.heliModules.Tail) do
            Attribute = v:GetAttribute("Health")

            if Attribute and Attribute <= 0 then
                return false
            end
        end

        return true
    end

    return true
end

function u0.ApplyYawControl(a1, a2, a3, a4, a5, a6) -- Line: 87
    local v1

    if not a1.forces.yaw then
        return
    end

    if not a1:CheckTailIntegrity() then
        v1 = Vector3.new(0, 1, 0) * a3 * 2
        a1.forces.yaw.Torque = v1

        return
    end

    local v2 = 0.3 + a1:GetHealthPercent() * 0.7
    v1 = -a4.Y * a1.yawStability * a5
    v2 = a2 * (a1.tailRotorAuthority * a5 * v2) + v1 + (a6 or 0)
    local CYCLIC_INERTIA_YAW = a1.config and a1.config.CYCLIC_INERTIA_YAW or 1
    a1.forces.yaw.Torque = Vector3.new(0, 1, 0) * v2 * a1:_getYawMoI() * 10
        / CYCLIC_INERTIA_YAW
end

return u0