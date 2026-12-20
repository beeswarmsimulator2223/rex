-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.FuelTanks
-- Decompile time: 14.17 ms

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
    v1.totalCapacity = 0
    v1.currentFuel = 0

    v1:Initialize()

    return v1
end

function u5:Initialize() -- Line: 16
    if self.heliModules and self.heliModules["Fuel Tank"] then
        local Attribute
        local v1 = self

        for k, v in pairs(self.heliModules["Fuel Tank"]) do
            if v:IsA("BasePart") then
                if not v:GetAttribute("fuel_litres") then
                    v:GetAttributeChangedSignal("fuel_litres"):Wait()
                end

                if not v:GetAttribute("orig") then
                    Attribute = v:GetAttribute("fuel_litres")
                    v:SetAttribute("orig", Attribute)
                end

                table.insert(v1.tanks, v)

                v1.totalCapacity = v1.totalCapacity + v:GetAttribute("orig")
                v1.currentFuel = v1.currentFuel + v:GetAttribute("fuel_litres")
            end
        end
    end
end

function u5.GetTankHealthPercent(a1, a2) -- Line: 33
    local Attribute = a2:GetAttribute("Health")
    local Attribute_2 = a2:GetAttribute("TotalHealth")

    if Attribute and Attribute_2 and Attribute_2 ~= 0 then
        return Attribute / Attribute_2
    end

    return 1
end

function u5:CalculateLeakRate(a2) -- Line: 42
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

    return 5
end

function u5:ProcessLeaks(a2) -- Line: 56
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
            end
        end
    end
end

function u5.ConsumeFuel(a1, a2) -- Line: 70
    local Attribute, v1, v2
    local v3 = a2

    for k, v in pairs(a1.tanks) do
        Attribute = v:GetAttribute("fuel_litres")

        if Attribute > 0 then
            v2 = math.min(Attribute, v3)
            v1 = Attribute - v2

            v:SetAttribute("fuel_litres", v1)

            a1.currentFuel = a1.currentFuel - v2
            v3 = v3 - v2

            if v3 <= 0 then
                break
            end
        end
    end

    if v3 > 0 then
        a1.currentFuel = 0
    end

    return 0 < a1.currentFuel
end

function u5.Refuel(a1, a2, a3) -- Line: 89; upvalues: CollectionService (val)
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
                    v1 = math.min(50 * v5, Attribute - v3)
                    v2 = v3 + v1

                    i:SetAttribute("fuel_litres", v2)

                    v4.currentFuel = v4.currentFuel + v1
                    break
                end
            end
        end
    end
end

function u5.Update(a1, a2) -- Line: 111
    a1:ProcessLeaks(a2)
end

function u5.GetCurrentFuel(a1) -- Line: 114
    return a1.currentFuel
end

function u5.GetTotalCapacity(a1) -- Line: 117
    return a1.totalCapacity
end

function u5.GetFuelPercentage(a1) -- Line: 120
    if a1.totalCapacity == 0 then
        return 0
    end

    return a1.currentFuel / a1.totalCapacity * 100
end

function u5.HasFuel(a1) -- Line: 126
    return 0 < a1.currentFuel
end

return u5