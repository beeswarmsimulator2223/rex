-- Script path: game:GetService("ReplicatedStorage").PlaneHi.FuelTanks
-- Decompile time: 35.33 ms

local CollectionService = game:GetService("CollectionService")
local u5 = {}
u5.__index = u5

function u5.new(a1, a2, a3) -- Line: 4; upvalues: u5 (val)
    local v1 = setmetatable(
        {},
        u5
    )
    v1.model = a1
    v1.config = a2
    v1.heliModules = a3
    v1.tanks = {}
    v1._tankMass = {}
    v1.totalCapacity = 0
    v1.currentFuel = 0

    v1:Initialize()

    return v1
end

function u5:Initialize() -- Line: 17
    if self.heliModules and self.heliModules["Fuel Tank"] then
        local Attribute, v1, v2
        local v3 = self

        for k, v in pairs(self.heliModules["Fuel Tank"]) do
            if v:IsA("BasePart") then
                if v:GetAttribute("fuel_litres") == nil then
                    v2 = os.clock()

                    repeat
                        task.wait()
                    until v:GetAttribute("fuel_litres") ~= nil
                        or not v.Parent
                        or 5 < os.clock() - v2
                end

                if v:GetAttribute("fuel_litres") == nil then
                    v1 = tonumber(v3.config and v3.config.DEFAULT_FUEL_LITRES)
                    v:SetAttribute("fuel_litres", v1 or 100)
                end

                if not v:GetAttribute("orig") then
                    Attribute = v:GetAttribute("fuel_litres")
                    v:SetAttribute("orig", Attribute)
                end

                table.insert(v3.tanks, v)

                v3.totalCapacity = v3.totalCapacity + v:GetAttribute("orig")
                v3.currentFuel = v3.currentFuel + v:GetAttribute("fuel_litres")

                v3:_initTankMass(v)
            end
        end
    end
end

function u5:_initTankMass(a2) -- Line: 40
    local Attribute = a2:GetAttribute("orig")

    if Attribute and not (Attribute <= 0) then
        if not a2:GetAttribute("dry_density") then
            a2:SetAttribute("dry_density", a2.CurrentPhysicalProperties.Density)
        end

        local CurrentPhysicalProperties_2 = a2.CurrentPhysicalProperties
        local Attribute_2 = a2:GetAttribute("dry_density")
        a2.Massless = false
        a2.CustomPhysicalProperties = PhysicalProperties.new(1, CurrentPhysicalProperties_2.Friction, CurrentPhysicalProperties_2.Elasticity, CurrentPhysicalProperties_2.FrictionWeight, CurrentPhysicalProperties_2.ElasticityWeight)
        local Mass = a2:GetMass()

        if Mass <= 0 then
            return
        end

        local v1 = self.config.KG_PER_MASS_UNIT or 21.952
        local v2 = self.config.FUEL_KG_PER_LITRE or 0.8
        local v3 = Attribute_2 * Mass
        local v4 = Attribute * v2 / v1

        if 100 < (v3 + v4) / Mass then
            warn(("[FuelTanks] %s: %d L needs density %.0f (max 100) -- fuel weight will be short. Author a larger tank part or fewer litres."):format(a2:GetFullName(), Attribute, (v3 + v4) / Mass))
        end

        self._tankMass[a2] = {
            volume = Mass,
            dryMass = v3,
            fuelMassFull = v4,
            friction = CurrentPhysicalProperties_2.Friction,
            elasticity = CurrentPhysicalProperties_2.Elasticity,
            frictionW = CurrentPhysicalProperties_2.FrictionWeight,
            elasticityW = CurrentPhysicalProperties_2.ElasticityWeight,
        }
        self:_applyFuelMass(a2)
    end
end

function u5:_applyFuelMass(a2) -- Line: 80
    local v1 = self._tankMass[a2]

    if not v1 then
        return
    end

    local Attribute = a2:GetAttribute("orig")
    local v2 = math.clamp((a2:GetAttribute("fuel_litres") or 0) / Attribute, 0, 1)

    if v1.lastFrac ~= nil and (math.abs(v2 - v1.lastFrac)) < 0.002 then
        return
    end

    v1.lastFrac = v2
    v2 = math.clamp((v1.dryMass + v1.fuelMassFull * v2) / v1.volume, 0.0001, 100)
    a2.CustomPhysicalProperties = PhysicalProperties.new(v2, v1.friction, v1.elasticity, v1.frictionW, v1.elasticityW)
end

function u5.GetTankHealthPercent(a1, a2) -- Line: 93
    local Attribute = a2:GetAttribute("Health")
    local Attribute_2 = a2:GetAttribute("TotalHealth")

    if Attribute and Attribute_2 and Attribute_2 ~= 0 then
        return Attribute / Attribute_2
    end

    return 1
end

function u5:CalculateLeakRate(a2) -- Line: 102; upvalues: u5 (val)
    local TankHealthPercent = self:GetTankHealthPercent(a2)

    if TankHealthPercent >= 0.75 then
        return 0
    end

    if TankHealthPercent >= 0.5 then
        return 0.5
    end

    if TankHealthPercent >= 0.25 then
        return 1.5
    end

    if TankHealthPercent > 0 then
        return 3
    end

    return u5.HoleLeakLps(a2, a2:GetAttribute("fuel_litres") or 0)
end

local u12 = nil

function u5.HoleLeakLps(a1, a2, a3) -- Line: 120; upvalues: u12 (ref)
    local v1 = a3 or a1:GetAttribute("orig") or a2

    if not (a2 <= 0) and v1 and not (v1 <= 0) then
        if not u12 then
            u12 = 3.57
            local RigConversion = (game:GetService("ReplicatedStorage")):FindFirstChild("RigConversion")
            local success, err = pcall(require, RigConversion)

            if success and err and err.WorldStudsPerMeter then
                u12 = err.WorldStudsPerMeter()
            end
        end

        return 0.0007665486074759095
            * math.sqrt((math.max(a1.Size.Y / u12 * math.clamp(a2 / v1, 0, 1), 0.02)) * 19.6133)
            * 1000
    end

    return 0
end

function u5:ProcessLeaks(a2) -- Line: 134
    local Attribute, v1, v2, v3

    for k, v in pairs(self.tanks) do
        Attribute = v:GetAttribute("fuel_litres")

        if Attribute > 0 then
            v3 = self:CalculateLeakRate(v)

            if v3 > 0 then
                v1 = math.min(Attribute, v3 * a2)
                v2 = Attribute - v1

                v:SetAttribute("fuel_litres", v2)

                self.currentFuel = self.currentFuel - v1
                self:_applyFuelMass(v)
            end
        end
    end
end

function u5.ConsumeFuel(a1, a2) -- Line: 150
    local v1 = a2
    local v2 = 0

    for k, v in pairs(a1.tanks) do
        v2 = v2 + math.max(v:GetAttribute("fuel_litres") or 0, 0)
    end

    if v2 > 0 then
        local v3, v4, v5
        local v6 = math.min(a2 / v2, 1)

        for k2, i in pairs(a1.tanks) do
            v3 = i:GetAttribute("fuel_litres") or 0

            if v3 > 0 then
                v4 = math.min(v3, v3 * v6, v1)
                v5 = v3 - v4

                i:SetAttribute("fuel_litres", v5)

                a1.currentFuel = a1.currentFuel - v4
                a1:_applyFuelMass(i)

                v1 = v1 - v4
            end
        end
    end

    if v2 <= a2 then
        a1.currentFuel = 0
    end

    return 0 < a1.currentFuel
end

function u5.Refuel(a1, a2, a3) -- Line: 176; upvalues: CollectionService (val)
    local Attribute, Position, Position_2, v1, v2, v3

    if not a3 then
        return
    end

    local v4, v5 = a1, a2

    for k, v in pairs(CollectionService:GetTagged("refuel")) do
        Position = v4.model.Position
        Position_2 = v.Position

        if (math.sqrt((Position.X - Position_2.X) ^ 2 + (Position.Z - Position_2.Z) ^ 2))
            <= math.max(v.Size.X, v.Size.Z) / 2 then
            for k2, i in pairs(v4.tanks) do
                v3 = i:GetAttribute("fuel_litres")
                Attribute = i:GetAttribute("orig")

                if v3 < Attribute then
                    v1 = math.min(5 * v5, Attribute - v3)
                    v2 = v3 + v1

                    i:SetAttribute("fuel_litres", v2)

                    v4.currentFuel = v4.currentFuel + v1
                    v4:_applyFuelMass(i)
                    break
                end
            end
        end
    end
end

function u5.Update(a1, a2) -- Line: 199
    a1:ProcessLeaks(a2)
end

function u5.GetCurrentFuel(a1) -- Line: 202
    return a1.currentFuel
end

function u5.GetFuelMassUnits(a1) -- Line: 206
    local KG_PER_MASS_UNIT = a1.config.KG_PER_MASS_UNIT
    return (math.max(a1.currentFuel, 0)) * (a1.config.FUEL_KG_PER_LITRE or 0.8)
        / (KG_PER_MASS_UNIT or 21.952)
end

function u5.GetTotalCapacity(a1) -- Line: 210
    return a1.totalCapacity
end

function u5.GetFuelPercentage(a1) -- Line: 213
    if a1.totalCapacity == 0 then
        return 0
    end

    return a1.currentFuel / a1.totalCapacity * 100
end

function u5.HasFuel(a1) -- Line: 219
    return 0 < a1.currentFuel
end

return u5