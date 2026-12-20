-- Script path: game:GetService("ReplicatedStorage").PlaneHi.Fuselage
-- Decompile time: 56.06 ms

local u0 = {}
u0.__index = u0
local u1 = {
    FRONT = 0.007,
    REAR = 0.028,
    LEFT = 0.055,
    RIGHT = 0.055,
    TOP = 0.012,
    BOTTOM = 0.012,
}

function u0.new(a1, a2, a3) -- Line: 13; upvalues: u0 (val), u1 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.model = a1
    v1.config = a2
    v1.heliModules = a3
    local DIRECTIONAL_DRAG = a2.DIRECTIONAL_DRAG or {}
    v1.directionalDrag = {}

    for k, v in pairs(u1) do
        v1.directionalDrag[k] = DIRECTIONAL_DRAG[k] or v
    end

    v1.legacyBase = a2.PARASITE_DRAG_BASE
    v1.dragCurve = a2.PROFILES and a2.PROFILES.DRAG_CURVE or {}
    v1.criticalThreshold = a2.FUSELAGE_CRITICAL_THRESHOLD or 0.2
    v1.fuselageDestroyed = false
    v1.warningIssued = false
    v1.lastCollisionTime = 0
    v1.collisionCooldown = 0.5

    v1:_setupCollisionDetection()

    return v1
end

function u0:_setupCollisionDetection() -- Line: 48
    self._conns = {}

    if self.heliModules and self.heliModules.Fuselage then
        for k, v in pairs(self.heliModules.Fuselage) do
            if v:IsA("BasePart") then
                table.insert(
                    self._conns,
                    (v.Touched:Connect(function(a1) -- Line: 53; upvalues: self (val), v (val)
                        self:_onCollision(v, a1)
                    end))
                )
            end
        end
    end
end

function u0.Destroy(a1) -- Line: 60
    local _ipairs = ipairs
    local _conns = a1._conns or {}

    for i, v in _ipairs(_conns) do
        v:Disconnect()
    end

    a1._conns = {}
    a1.onCatastrophic = nil
    a1._destroyed = true

    a1:_dropPartCache()
end

local u5 = {
    ["2MAP"] = true,
    Default = true,
    ["7BARRIERS"] = true,
    ["6DESTRUC"] = true,
    movers = true,
}

function u0.isWorldSolid(a1) -- Line: 75; upvalues: u5 (val)
    if a1 and a1.CanCollide then
        if not u5[a1.CollisionGroup] then
            return false
        end

        local Vehicles = workspace:FindFirstChild("Vehicles") or workspace:FindFirstChild("vehicles")

        if Vehicles and a1:IsDescendantOf(Vehicles) then
            return false
        end

        local AirframeDebris = workspace:FindFirstChild("AirframeDebris")

        if AirframeDebris and a1:IsDescendantOf(AirframeDebris) then
            return false
        end

        return true
    end

    return false
end

local u13 = RaycastParams.new()
u13.FilterType = Enum.RaycastFilterType.Include
u13.IgnoreWater = true

function u0.closingSpeed(a1, a2, a3) -- Line: 101; upvalues: u13 (val)
    local v1 = a3 or a1.AssemblyLinearVelocity
    local Magnitude = v1.Magnitude

    if Magnitude < 0.001 then
        return 0, 0, (Vector3.new(0, 1, 0))
    end

    u13.FilterDescendantsInstances = {a2}
    local v2 = a1.Size.Magnitude + 8
    local v3 = v1 / Magnitude
    local v4 = workspace:Raycast(a1.Position - v3 * v2 * 0.5, v3 * v2 * 1.5, u13)
        or workspace:Raycast(a1.Position + Vector3.new(0, 1, 0) * v2, Vector3.new(0, 1, 0) * (-v2 * 2), u13)

    if not v4 then
        return Magnitude, 0, -v3
    end

    local Normal = v4.Normal
    v4 = v1:Dot(Normal)

    return (math.max(0, -v4)), (v1 - Normal * v4).Magnitude, Normal
end

function u0:_onCollision(a2, a3) -- Line: 116; upvalues: u0 (val)
    if a3:IsDescendantOf(self.model.Parent) or not u0.isWorldSolid(a3) then
        return
    end

    local v1 = tick()

    if v1 - self.lastCollisionTime < self.collisionCooldown then
        return
    end

    local v2 = u0.closingSpeed(a2, a3, self.model:GetVelocityAtPosition(a2.Position))
    local STUDS_PER_METER = self.config.STUDS_PER_METER
    local v3 = 5 * STUDS_PER_METER
    local v4 = (self.config.CRASH_SPEED_MS or 25) * STUDS_PER_METER

    if v2 < v3 then
        return
    end

    self.lastCollisionTime = v1
    local v5 = self:_calcCollisionDamage(v2, v3, 15 * STUDS_PER_METER, v4)

    self:_applyCollisionDamage(a2, v5, v2)

    if v5 == (1 / 0) and self.onCatastrophic then
        self.onCatastrophic(a2, a3)
    end
end

function u0._calcCollisionDamage(a1, a2, a3, a4, a5) -- Line: 140
    if a5 <= a2 then
        return (1 / 0)
    end

    return math.clamp((a2 - a3) / (a4 - a3), 0, 1) ^ 1.5 * 975 + 25
end

function u0:_applyCollisionDamage(a2, a3, a4) -- Line: 146
    if self.heliModules and self.heliModules.Fuselage then
        local Attribute, Attribute_2, damageown, v1, v2
        local v3, v4, v5, v6 = self, a4, a2, a3

        for k, v in pairs(self.heliModules.Fuselage) do
            Attribute = v:GetAttribute("Health")
            Attribute_2 = v:GetAttribute("TotalHealth")

            if Attribute and Attribute_2 and Attribute > 0 then
                v1 = 1

                if v ~= v5 then
                    v1 = math.max(0, 1 / (1 + (v.Position - v5.Position).Magnitude * 0.3))
                end

                damageown = game.ReplicatedStorage.damageown
                v2 = math.max(0, Attribute - v6 * v1)

                damageown:FireServer(v, v2)
            end
        end

        local v7 = v4 / v3.config.STUDS_PER_METER

        if 15 * v3.config.STUDS_PER_METER <= v4 then
            warn(string.format("CRITICAL IMPACT %.1f m/s", v7))
        end
    end
end

function u0:_getDragMultiplier(a2) -- Line: 173
    local dragCurve = self.dragCurve

    if dragCurve and #dragCurve ~= 0 then
        local v1, v2, v3

        if a2 <= dragCurve[1].speed then
            return dragCurve[1].mult
        end

        if dragCurve[#dragCurve].speed <= a2 then
            return dragCurve[#dragCurve].mult
        end

        local v4 = #dragCurve - 1
        local v5 = a2

        for i = 1, v4 do
            v1 = dragCurve[i]
            v2 = dragCurve[i + 1]

            if v1.speed <= v5 and v5 <= v2.speed then
                v3 = (v5 - v1.speed) / (v2.speed - v1.speed)
                return v1.mult + (v2.mult - v1.mult) * v3
            end
        end

        return 1
    end

    return 1
end

function u0:_getDamageMultiplier() -- Line: 190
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

            if not (v3 <= self.criticalThreshold) then
                if self.criticalThreshold < v3 then
                    self.fuselageDestroyed = false
                    self.warningIssued = false
                end
            elseif not self.warningIssued then
                self.fuselageDestroyed = true
                self.warningIssued = true
            elseif self.criticalThreshold < v3 then
                self.fuselageDestroyed = false
                self.warningIssued = false
            end

            return (1 - v3) * 2 + 1
        end

        return 1
    end

    return 1
end

function u0.SetFrictionRatio(a1, a2) -- Line: 230
    a1._cfRatio = a2
end

function u0.CalculateDrag(a1, a2, a3, a4) -- Line: 234
    debug.profilebegin("Plane.Fuselage:CalculateDrag")

    local Magnitude = a2.Magnitude

    if Magnitude < 0.1 then
        debug.profileend()
        return (Vector3.new(0, 0, 0))
    end

    local v1 = (a1:_getDragMultiplier(Magnitude / (a1.config.STUDS_PER_METER or 3.57)))
        * (a3 or 1)
        * a1:_getDamageMultiplier()
    local directionalDrag = a1.directionalDrag

    if a1.legacyBase then
        local v2 = a1.legacyBase * (a4 or 0)
        v1 = v1 * v2

        if not a1._legacyWarned and v2 > 0 then
            a1._legacyWarned = true
            warn(string.format("[PlaneHi] %s uses legacy fuselage drag (PARASITE_DRAG_BASE x spawn mass). Same drag, new keys: delete PARASITE_DRAG_BASE and set DIRECTIONAL_DRAG = { FRONT = %.4f, REAR = %.4f, LEFT = %.4f, RIGHT = %.4f, TOP = %.4f, BOTTOM = %.4f }", a1.model.Parent and a1.model.Parent.Name or "?", directionalDrag.FRONT * v2, directionalDrag.REAR * v2, directionalDrag.LEFT * v2, directionalDrag.RIGHT * v2, directionalDrag.TOP * v2, directionalDrag.BOTTOM * v2))
        end
    end

    local RIGHT = 0 < a2.X and directionalDrag.RIGHT or directionalDrag.LEFT
    local TOP = 0 < a2.Y and directionalDrag.TOP or directionalDrag.BOTTOM
    local REAR = 0 < a2.Z and directionalDrag.REAR or directionalDrag.FRONT
    local v3 = REAR * (a1._cfRatio or 1)

    debug.profileend()

    return Vector3.new(-math.sign(a2.X) * RIGHT * a2.X * a2.X, -math.sign(a2.Y) * TOP * a2.Y * a2.Y, -math.sign(a2.Z) * v3 * a2.Z * a2.Z)
        * v1
end

local function lambK(a1) -- Line: 317
    local v1 = math.max(a1, 1.01)
    local v2 = math.sqrt(1 - 1 / (v1 * v1))
    local v3 = math.log((v2 + 1) / (1 - v2))
    local v4 = (1 - v2 * v2) * 2 / v2 ^ 3 * (v3 * 0.5 - v2)
    local v5 = 1 / (v2 * v2) - (1 - v2 * v2) / (v2 ^ 3 * 2) * v3

    return v4 / (2 - v4), v5 / (2 - v5)
end

function u0:_bodyGeometry() -- Line: 332; upvalues: lambK (val)
    if self._geo ~= nil then
        return self._geo or nil
    end

    self._geo = false
    local heliModules = self.heliModules and self.heliModules.Fuselage

    if heliModules and self.model then
        local CFrame_2, Z, v1, v2, v3, v4, v5, v6
        local v7 = {}
        local v8 = (1 / 0)
        local v9 = (-1 / 0)
        local v10 = self

        for k, v in pairs(heliModules) do
            if v:IsA("BasePart") and v.Name == "Fuselage" then
                v1 = Vector3.new(1, 1, 1) * (1 / 0)
                v2 = Vector3.new(-1, -1, -1) * (1 / 0)
                v3 = v.Size / 2

                for i, i2 in ipairs({-1, 1}) do
                    for i3, j in ipairs({-1, 1}) do
                        for i4, k2 in ipairs({-1, 1}) do
                            CFrame_2 = v.CFrame
                            v5 = i2 * v3.X
                            v6 = j * v3.Y
                            Z = v3.Z
                            v4 = self.model.CFrame:PointToObjectSpace((CFrame_2:PointToWorldSpace((Vector3.new(v5, v6, k2 * Z)))))
                            v1 = v1:Min(v4)
                            v2 = v2:Max(v4)
                        end
                    end
                end

                table.insert(
                    v7,
                    {lo = v1, hi = v2}
                )

                v8 = math.min(v8, v1.Z)
                v9 = math.max(v9, v2.Z)
            end
        end

        local v11 = v9 - v8

        if #v7 ~= 0 and not (v11 <= 0.1) then
            local v12, v13, v14, v15, v16, v17, v18, v19
            v9 = v11 / 60
            local v20 = 0
            local v21 = 0
            local v22 = 0
            local v23 = 0
            local v24 = 0
            v1 = 0
            local v25 = {}

            for n = 0, 59 do
                v12 = v8 + (n + 0.5) * v9
                v13 = (1 / 0)
                v14 = (-1 / 0)
                v15 = (1 / 0)
                v16 = (-1 / 0)

                for i5, m in ipairs(v7) do
                    if m.lo.Z <= v12 and v12 <= m.hi.Z then
                        v13 = math.min(v13, m.lo.X)
                        v14 = math.max(v14, m.hi.X)
                        v15 = math.min(v15, m.lo.Y)
                        v16 = math.max(v16, m.hi.Y)
                    end
                end

                if v13 < v14 and v15 < v16 then
                    v17 = v14 - v13
                    v18 = v16 - v15
                    v19 = 0.7853981633974483 * v17 * v18
                    v20 = v20 + v19 * v9
                    v21 = math.max(v21, v19)
                    v22 = v22 + v17 * v9
                    v23 = v23 + v17 * v12 * v9
                    v25[#v25 + 1] = {z = v12, S = v19}
                    v24 = v24 + v18 * v9
                    v1 = v1 + v18 * v12 * v9
                end
            end

            if v20 <= 0 then
                return nil
            end

            v2 = 0
            v3 = 0
            local S = 0

            for i6, i52 in ipairs(v25) do
                v9 = i52.S - S

                if v9 < 0 then
                    break
                end

                v2 = v2 + v9
                v3 = v3 + v9 * i52.z
                S = i52.S
            end

            local v26 = math.sqrt(v21 * 4 / 3.141592653589793)
            local config = v10.config and v10.config.FUSELAGE_DIAMETER_M

            if type(config) == "number" and config > 0 and v26 > 0 then
                v7 = (config * (v10.config.STUDS_PER_METER or 3.57) / v26) ^ 2

                for i7, i62 in ipairs(v25) do
                    i62.S = i62.S * v7
                end

                v20 = v20 * v7
                v2 = v2 * v7
                v3 = v3 * v7
                v26 = config * (v10.config.STUDS_PER_METER or 3.57)
            end

            v12, v13 = lambK(v11 / v26)
            v14 = {
                vol = v20,
                length = v11,
                diameter = v26,
                fineness = v11 / v26,
                k1 = v12,
                k2 = v13,
                sFore = v2,
            }
            v14.zFore = v2 > 0 and v3 / v2 or v8
            v14.zTop = v22 > 0 and v23 / v22 or 0
            v14.zSide = v24 > 0 and v1 / v24 or 0
            v10._geo = v14

            return v10._geo
        end

        return nil
    end

    return nil
end

function u0.GetBodyGeometry(a1) -- Line: 412
    return a1:_bodyGeometry()
end

function u0.GetMoment(a1, a2, a3, a4, a5) -- Line: 421
    local config = a1.config or {}

    if config.FUSELAGE_MOMENT == false then
        return (Vector3.new(0, 0, 0))
    end

    if config.FUSELAGE_MOMENT ~= true and not config.FUSELAGE_DIAMETER_M then
        return (Vector3.new(0, 0, 0))
    end

    local v1 = a1:_bodyGeometry()

    if v1 and a2 and not (a2.Magnitude < 0.1) then
        local v2 = (v1.k2 - v1.k1) * (a3 or 0) * v1.sFore
        local X = a2.X
        local Y = a2.Y
        local Z = a2.Z
        local v3 = Vector3.new(v2 * Z * X, v2 * Z * Y, 0)
        local zFore = v1.zFore
        local v4 = (Vector3.new(0, 0, zFore - (a4 and a4.Z or 0))):Cross(v3)
        v3 = Vector3.new(0, 0, 0)

        if a5 and a4 then
            local v5 = Vector3.new(0, a5.Y, 0)
            local v6 = Vector3.new(a5.X, 0, 0)
            v3 = ((Vector3.new(a4.X, a4.Y, v1.zTop) - a4):Cross(v5))
                + (Vector3.new(a4.X, a4.Y, v1.zSide) - a4):Cross(v6)
        end

        return v4 + v3
    end

    return (Vector3.new(0, 0, 0))
end

function u0:BodyForceOn() -- Line: 466
    local config = self.config or {}

    if config.FUSELAGE_BODY_FORCE == false then
        return false
    end

    local v1 = true

    if config.FUSELAGE_MOMENT ~= true then
        v1 = false

        if config.FUSELAGE_MOMENT ~= false then
            v1 = config.FUSELAGE_DIAMETER_M ~= nil
        end
    end

    return v1
end

function u0.GetBodyForce(a1, a2, a3) -- Line: 472
    if not a1:BodyForceOn() then
        return (Vector3.new(0, 0, 0))
    end

    local v1 = a1:_bodyGeometry()

    if v1 and a2 and not (a2.Magnitude < 0.1) then
        local v2 = (v1.k2 - v1.k1) * (a3 or 0) * v1.sFore
        return (Vector3.new(v2 * a2.Z * a2.X, v2 * a2.Z * a2.Y, 0))
    end

    return (Vector3.new(0, 0, 0))
end

function u0.IsCriticallyDamaged(a1) -- Line: 480
    local model = a1.model and a1.model.Parent
    local Attribute = model and model:GetAttribute("HullIntegrity")
    local Attribute_2 = model and model:GetAttribute("HullIntegrityMax")

    if type(Attribute) == "number" and type(Attribute_2) == "number" and Attribute_2 > 0 then
        local Attribute_3 = model:GetAttribute("hull_baseline")

        if type(Attribute_3) == "number" then
            local v1 = Attribute / Attribute_2

            if Attribute_3 - 0.02 <= v1 then
                return false
            end
        end

        return Attribute / Attribute_2 <= 0.25
    end

    return a1.fuselageDestroyed
end

function u0.GetHealthPercentage(a1) -- Line: 497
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

function u0:_dropPartCache() -- Line: 518
    local _ipairs = ipairs
    local _partConns = self._partConns or {}

    for i, v in _ipairs(_partConns) do
        v:Disconnect()
    end

    self._partConns = nil
    self._parts = nil
end

function u0:_massParts() -- Line: 526
    if self._parts then
        return self._parts
    end

    local Parent = self.model.Parent
    local v1 = {}

    for i, v in ipairs(Parent:GetDescendants()) do
        if v:IsA("BasePart") then
            table.insert(v1, v)
        end
    end

    if not self._destroyed then
        local function stale() -- Line: 536; upvalues: self (val)
            self._parts = nil
        end

        if not self._partConns then
            self._partConns = {
                Parent.DescendantAdded:Connect(stale),
                (Parent.DescendantRemoving:Connect(stale)),
            }
        end

        self._parts = v1
    end

    return v1
end

function u0:GetMass() -- Line: 548
    local v1 = 0

    for i, v in ipairs(self:_massParts()) do
        if not v.Massless then
            v1 = v1 + v:GetMass()
        end
    end

    return v1
end

return u0