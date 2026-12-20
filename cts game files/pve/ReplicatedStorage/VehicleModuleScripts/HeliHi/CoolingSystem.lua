-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.CoolingSystem
-- Decompile time: 1.64 ms

game:GetService("ReplicatedStorage")

local u5 = {}
u5.__index = u5

function u5.new(a1, a2) -- Line: 5; upvalues: u5 (val)
    local v1 = setmetatable(
        {},
        u5
    )
    v1.config = a1
    v1.heliModules = a2

    return v1
end

function u5:GetHealthPercent() -- Line: 13
    if self.heliModules and self.heliModules["Cooling System"] then
        local Attribute, Attribute_2
        local v1 = 0
        local v2 = 0
        local v3 = 0

        for k, v in pairs(self.heliModules["Cooling System"]) do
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

function u5.GetCoolingEfficiency(a1) -- Line: 40
    return (a1:GetHealthPercent())
end

function u5.Update(a1, a2) -- Line: 45
end

return u5