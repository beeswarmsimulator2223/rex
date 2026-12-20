-- Script path: game:GetService("ReplicatedStorage").PlaneHi.Stores
-- Decompile time: 14.45 ms

local u0 = {}
u0.__index = u0

local function launchersOf(a1) -- Line: 36
    local Parent
    local v1 = {}
    local v2 = a1

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") and v:GetAttribute("MaxAmmo") ~= nil and v:GetAttribute("Ammo") ~= nil then
            Parent = v.Parent

            while Parent do
                if Parent == v2 or Parent:GetAttribute("Mass") ~= nil then
                    break
                end

                Parent = Parent.Parent
            end

            if Parent == v2 then
                table.insert(v1, v)
            end
        end
    end

    return v1
end

function u0.new(a1, a2) -- Line: 49; upvalues: u0 (val)
    local u5 = setmetatable(
        {},
        u0
    )
    u5.model = a1
    u5.config = a2
    u5.spm = a2.STUDS_PER_METER or 3.57
    u5.kgPerPoint = a2.STORE_KG_PER_POINT or 12
    u5.allowance = math.max(tonumber(a2.PAYLOAD_KG) or 0, 0)
    u5.cd = a2.STORE_CD or 0.25
    u5.share = a2.STORE_MUNITION_SHARE or 0.9
    u5.items = {}
    u5._dirty = true
    u5._conns = {
        a1.DescendantAdded:Connect(function(a1) -- Line: 61; upvalues: u5 (val)
            if a1:IsA("Model") or a1:IsA("BasePart") then
                u5._dirty = true
            end
        end),
        (a1.DescendantRemoving:Connect(function(a1) -- Line: 64; upvalues: u5 (val)
            if a1:IsA("Model") or a1:IsA("BasePart") then
                u5._dirty = true
            end
        end)),
    }

    return u5
end

function u0:_scan() -- Line: 71; upvalues: launchersOf (val)
    local PrimaryPart, X, Y, Z, v1, v2, v3, v4
    self._dirty = false

    table.clear(self.items)

    local v5 = self

    for i, v in ipairs(self.model:GetDescendants()) do
        if v:IsA("Model") and type((v:GetAttribute("Mass"))) == "number" then
            PrimaryPart = v.PrimaryPart or v:FindFirstChildWhichIsA("BasePart", true)

            if PrimaryPart then
                v2 = tonumber((v:GetAttribute("MassKg"))) or (v:GetAttribute("Mass")) * v5.kgPerPoint
                v3 = tonumber((v:GetAttribute("CdA")))

                if not v3 then
                    v4 = (v:GetExtentsSize()) / v5.spm
                    X = v4.X
                    Y = v4.Y
                    Z = v4.Z
                    v1 = math.max(X, Y, Z)
                    v1 = X * Y * Z / math.max(v1, 0.001) * 0.7853981633974483
                    v3 = v1 * v5.cd
                end

                table.insert(
                    v5.items,
                    {
                        model = v,
                        part = PrimaryPart,
                        kg = v2,
                        cda = v3,
                        launchers = launchersOf(v),
                    }
                )
            end
        end
    end
end

function u0:_loaded(a2) -- Line: 98
    if #a2.launchers == 0 then
        return 1
    end

    local v1 = 0
    local v2 = 0

    for i, v in ipairs(a2.launchers) do
        v1 = v1 + math.max(tonumber((v:GetAttribute("Ammo"))) or 0, 0)
        v2 = v2 + math.max(tonumber((v:GetAttribute("MaxAmmo"))) or 1, 1)
    end

    local v3 = v2 > 0 and math.clamp(v1 / v2, 0, 1) or 0

    return 1 - self.share + self.share * v3
end

function u0.Update(a1, a2, a3, a4, a5) -- Line: 109
    local v1, v2, v3

    if a1._dirty then
        a1:_scan()
    end

    local v4 = Vector3.new(0, 0, 0)
    local v5 = Vector3.new(0, 0, 0)
    local v6 = 0

    if #a1.items == 0 then
        return v4, v5, 0
    end

    local Gravity = workspace.Gravity
    local Magnitude = a4.Magnitude
    local v7 = Magnitude > 1 and -a4 / Magnitude or nil
    local v8 = 0.5 * ((a5 or 1) * 1.225 / 21.952 / a1.spm ^ 3) * Magnitude * Magnitude
        * a1.spm
        * a1.spm
    local v9, v10, v11 = a1, a2, a3

    for i, v in ipairs(a1.items) do
        if v.part.Parent and v.model.Parent then
            v1 = v9:_loaded(v)
            v3 = v.kg * v1
            v6 = v6 + v3
            v2 = Vector3.new(0, -(v3 / 21.952) * Gravity, 0)

            if v7 then
                v2 = v2 + v7 * (v8 * v.cda * v1)
            end

            v4 = v4 + v2
            v5 = v5
                + ((v10:PointToObjectSpace(v.part.Position)) - v11):Cross((v10:VectorToObjectSpace(v2)))
        end
    end

    return v4 + Vector3.new(0, math.min(v6, v9.allowance) / 21.952 * Gravity, 0), v5, v6
end

function u0.Destroy(a1) -- Line: 140
    for i, v in ipairs(a1._conns) do
        v:Disconnect()
    end

    table.clear(a1._conns)
    table.clear(a1.items)
end

return u0