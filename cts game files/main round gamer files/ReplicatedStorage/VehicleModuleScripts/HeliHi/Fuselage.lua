-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.Fuselage
-- Decompile time: 14.83 ms

local RunService = game:GetService("RunService")
local u5 = {}
u5.__index = u5

function u5.new(a1, a2, a3) -- Line: 19; upvalues: u5 (val), RunService (val)
    local u6 = setmetatable(
        {},
        u5
    )
    u6.model = a1
    u6.config = a2
    u6.heliModules = a3
    u6.parasiteDragBase = a2.PARASITE_DRAG_BASE
    u6.directionalDrag = {
        FRONT = a2.DIRECTIONAL_DRAG.FRONT,
        REAR = a2.DIRECTIONAL_DRAG.REAR,
        LEFT = a2.DIRECTIONAL_DRAG.LEFT,
        RIGHT = a2.DIRECTIONAL_DRAG.RIGHT,
        TOP = a2.DIRECTIONAL_DRAG.TOP,
        BOTTOM = a2.DIRECTIONAL_DRAG.BOTTOM,
    }
    u6.dragCurve = a2.PROFILES and a2.PROFILES.DRAG_CURVE or {}
    u6.fuselageDestroyed = false
    u6.warningIssued = false
    u6.lastCollisionTime = 0
    u6.collisionCooldown = 0.5
    u6._velBuf = {}
    u6._velBufIdx = 0
    u6._velBufFull = false
    u6._velBufConn = RunService.Heartbeat:Connect(function() -- Line: 46; upvalues: u6 (val)
        if u6.model and u6.model.Parent then
            u6._velBufIdx = u6._velBufIdx % 3 + 1
            u6._velBuf[u6._velBufIdx] = u6.model.AssemblyLinearVelocity

            if u6._velBufIdx == 3 then
                u6._velBufFull = true
            end

            return
        end

        u6._velBufConn:Disconnect()

        u6._velBufConn = nil
    end)

    u6:SetupCollisionDetection()

    return u6
end

function u5:_getPreImpactVel() -- Line: 62
    if not self._velBufFull then
        return self._velBuf[1] or self.model.AssemblyLinearVelocity
    end

    return self._velBuf[self._velBufIdx % #self._velBuf + 1]
        or self.model.AssemblyLinearVelocity
end

function u5:SetupCollisionDetection() -- Line: 72
    if self.heliModules and self.heliModules.Fuselage then
        for k, v in pairs(self.heliModules.Fuselage) do
            if v:IsA("BasePart") then
                v.Touched:Connect(function(a1) -- Line: 79; upvalues: self (val), v (val)
                    self:OnCollision(v, a1)
                end)
            end
        end
    end
end

function u5:OnCollision(a2, a3) -- Line: 86
    if a3:IsDescendantOf(self.model.Parent) or a3.CollisionGroup ~= "2MAP" then
        return
    end

    local v1 = tick()

    if v1 - self.lastCollisionTime < self.collisionCooldown then
        return
    end

    self.lastCollisionTime = v1
    local u16 = self:_getPreImpactVel()

    task.defer(function() -- Line: 103; upvalues: self (val), u16 (val), a2 (val)
        if self.model and self.model.Parent then
            local v1
            local Magnitude = (u16 - self.model.AssemblyLinearVelocity).Magnitude
            local STUDS_PER_METER = self.config.STUDS_PER_METER
            local v2 = 3.5 * STUDS_PER_METER
            local v3 = 10 * STUDS_PER_METER
            local v4 = 16 * STUDS_PER_METER
            local v5 = 0

            if v2 <= Magnitude then
                v5 = self:CalculateCollisionDamage(Magnitude, v2, v3, v4)
            end

            local Magnitude_2 = u16.Magnitude
            v3 = 6 * STUDS_PER_METER
            v2 = 15 * STUDS_PER_METER
            local v6 = 0

            if v3 <= Magnitude_2 then
                v1 = math.clamp((Magnitude_2 - v3) / math.max(v2 - v3, 0.001), 0, 1)
                v6 = v1 * 420 * v1 + 80
            end

            v3 = math.max(v5, v6)

            if self._rotorsDead then
                v1 = math.max(Magnitude, Magnitude_2)
                v3 = if not (10 * STUDS_PER_METER <= v1) then v3 * 3 else (1 / 0)
            end

            if v3 <= 0 then
                return
            end

            self:ApplyCollisionDamage(a2, v3, (math.max(Magnitude, Magnitude_2)))
        end
    end)
end

function u5.CalculateCollisionDamage(a1, a2, a3, a4, a5) -- Line: 144
    if a5 <= a2 then
        return (1 / 0)
    end

    local v1 = a4 - a3

    return math.clamp((a2 - a3) / v1, 0, 1) ^ 1.3 * 625 + 25
end

function u5:ApplyCollisionDamage(a2, a3, a4) -- Line: 156
    if self.heliModules and self.heliModules.Fuselage then
        local Attribute, Attribute_2, v1, v2
        local v3 = 0
        local v4, v5, v6, v7 = self, a4, a2, a3

        for k, v in pairs(self.heliModules.Fuselage) do
            Attribute = v:GetAttribute("Health")
            Attribute_2 = v:GetAttribute("TotalHealth")

            if Attribute and Attribute_2 and Attribute > 0 then
                v2 = v7
                    * (if v ~= v6 then
                        math.max(0, 1 / (1 + (v.Position - v6.Position).Magnitude * 0.2))
                    else
                        1)
                v1 = math.max(0, Attribute - v2)

                game.ReplicatedStorage.damageown:FireServer(v, v1, v2)

                v3 = v3 + v2
            end
        end

        local STUDS_PER_METER = v4.config.STUDS_PER_METER
        local v8 = v5 / STUDS_PER_METER

        if 5 * STUDS_PER_METER <= v5 then
            warn(string.format("CRITICAL %.1f m/s | %.1f HP", v8, v3))
            return
        end

        if v3 > 10 then
            warn(string.format("IMPACT %.1f m/s | %.1f HP", v8, v3))
        end
    end
end

function u5:GetDamageMultiplier() -- Line: 197
    if self.heliModules and self.heliModules.Fuselage then
        local Attribute, Attribute_2
        local v1 = 0
        local v2 = 0
        local v3 = 0

        for k, v in pairs(self.heliModules.Fuselage) do
            Attribute = v:GetAttribute("Health")
            Attribute_2 = v:GetAttribute("TotalHealth")

            if Attribute and Attribute_2 then
                v2 = v2 + Attribute
                v1 = v1 + Attribute_2
                v3 = v3 + 1
            end
        end

        if v3 ~= 0 and v1 ~= 0 then
            v3 = v2 / v1

            if not (v3 <= 0.25) then
                if v3 > 0.25 then
                    self.fuselageDestroyed = false
                    self.warningIssued = false
                end
            elseif not self.warningIssued then
                warn("DESTROYED")

                self.fuselageDestroyed = true
                self.warningIssued = true
            elseif v3 > 0.25 then
                self.fuselageDestroyed = false
                self.warningIssued = false
            end

            return (1 - v3) * 2 + 1
        end

        return 1
    end

    return 1
end

function u5.SetRotorsDestroyed(a1, a2) -- Line: 234
    a1._rotorsDead = a2 == true
end

function u5.IsCriticallyDamaged(a1) -- Line: 238
    local model = a1.model and a1.model.Parent
    local Attribute = model and model:GetAttribute("HullIntegrity")
    local Attribute_2 = model and model:GetAttribute("HullIntegrityMax")

    if type(Attribute) == "number" and type(Attribute_2) == "number" and Attribute_2 > 0 then
        return Attribute / Attribute_2 <= 0.25
    end

    return a1.fuselageDestroyed
end

function u5.GetHealthPercentage(a1) -- Line: 248
    if a1.heliModules and a1.heliModules.Fuselage then
        local Attribute, Attribute_2
        local v1 = 0
        local v2 = 0

        for k, v in pairs(a1.heliModules.Fuselage) do
            Attribute = v:GetAttribute("Health")
            Attribute_2 = v:GetAttribute("TotalHealth")

            if Attribute and Attribute_2 then
                v2 = v2 + Attribute
                v1 = v1 + Attribute_2
            end
        end

        if v1 == 0 then
            return 100
        end

        return v2 / v1 * 100
    end

    return 100
end

function u5:GetDragMultiplier(a2) -- Line: 270
    local v1 = math.abs(a2)
    local dragCurve = self.dragCurve

    if dragCurve and #dragCurve ~= 0 then
        local v2, v3, v4

        if v1 <= dragCurve[1].speed then
            return dragCurve[1].mult
        end

        if dragCurve[#dragCurve].speed <= v1 then
            return dragCurve[#dragCurve].mult
        end

        local v5 = #dragCurve - 1

        for i = 1, v5 do
            v2 = dragCurve[i]
            v3 = dragCurve[i + 1]

            if v2.speed <= v1 and v1 <= v3.speed then
                v4 = (v1 - v2.speed) / (v3.speed - v2.speed)
                return v2.mult + (v3.mult - v2.mult) * v4
            end
        end

        return 1
    end

    return 1
end

function u5.CalculateDrag(a1, a2) -- Line: 299
    local Magnitude = a2.Magnitude

    if Magnitude < 0.1 then
        return (Vector3.new(0, 0, 0))
    end

    local DragMultiplier = a1:GetDragMultiplier(Magnitude)
    local v1 = a1:GetDamageMultiplier()
    local v2 = math.abs(a2.X)
    local v3 = math.abs(a2.Y)
    local v4 = math.abs(a2.Z)

    return (Vector3.new(-math.sign(a2.X) * (a1.parasiteDragBase * (0 < a2.X and a1.directionalDrag.RIGHT or a1.directionalDrag.LEFT) * DragMultiplier * v2 * v2 * v1), -math.sign(a2.Y) * (a1.parasiteDragBase * (0 < a2.Y and a1.directionalDrag.TOP or a1.directionalDrag.BOTTOM) * DragMultiplier * v3 * v3 * v1), -(math.sign(a2.Z)) * (a1.parasiteDragBase * (0 < a2.Z and a1.directionalDrag.REAR or a1.directionalDrag.FRONT) * DragMultiplier * v4 * v4 * v1)))
end

function u5:GetMass() -- Line: 325
    local v1 = tick()

    if self._massCache and v1 - self._massCacheTime < 0.5 then
        return self._massCache
    end

    local v2 = 0

    for k, v in pairs(self.model.Parent:GetDescendants()) do
        if v:IsA("BasePart") and not v.Massless then
            v2 = v2 + v:GetMass()
        end
    end

    self._massCache = v2
    self._massCacheTime = v1

    return v2
end

function u5.Destroy(a1) -- Line: 342
    if a1._velBufConn then
        a1._velBufConn:Disconnect()

        a1._velBufConn = nil
    end
end

return u5