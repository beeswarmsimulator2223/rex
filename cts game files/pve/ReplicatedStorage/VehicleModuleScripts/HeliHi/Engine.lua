-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.Engine
-- Decompile time: 18.34 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2) -- Line: 4; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.config = a1
    v1.heliModules = a2
    v1.isOn = true
    v1.throttle = 0.8
    v1.targetRPM = a1.ROTOR_MAX_RPM
    v1.throttleIntegral = 0
    v1.lastRPMError = nil
    v1.engineRPM = 0
    v1.maxEngineRPM = 6164
    v1.throttleResponseUp = 0.16
    v1.throttleResponseDown = 0.55
    v1.shutdownRate = 90
    v1.rotorEngaged = false
    v1.rotorEngagementRPM = v1.maxEngineRPM * 0.4
    v1.temperature = 15
    v1.ambientTemp = 15
    v1.idleTemp = 400
    v1.maxOperatingTemp = 650
    v1.criticalTemp = 900
    local v2 = a1.ROTOR_GOV_SPEED or 1
    v1.pidGains = {kP = 0.003 * v2, kI = 0.0005 * v2, kD = 0.001 * v2}
    v1.overspeedDamageTimer = 0
    v1.overheatDamageTimer = 0
    v1.damageTickRate = 1
    v1.enginePower = a1.ENGINE_POWER
    v1.lastHealthPercent = v1:GetHealthPercent()

    return v1
end

function u0:GetHealthPercent() -- Line: 51
    if self.heliModules and self.heliModules.Engine then
        local Attribute, Attribute_2
        local v1 = 0
        local v2 = 0

        for k, v in pairs(self.heliModules.Engine) do
            Attribute = v:GetAttribute("Health")
            Attribute_2 = v:GetAttribute("TotalHealth")

            if Attribute and Attribute_2 then
                v2 = v2 + Attribute
                v1 = v1 + Attribute_2
            end
        end

        return v1 > 0 and v2 / v1 or 1
    end

    return 1
end

function u0:ApplyOverspeedDamage(a2, a3) -- Line: 72
    if self.heliModules and self.heliModules.Engine then
        local damageown, v1, v2
        local v3 = self.config.ROTOR_MAX_RPM * 1.05

        if a2 <= v3 then
            return
        end

        self.overspeedDamageTimer = self.overspeedDamageTimer + a3

        if self.overspeedDamageTimer < self.damageTickRate then
            return
        end

        self.overspeedDamageTimer = 0
        v3 = (a2 - v3) / self.config.ROTOR_MAX_RPM * 10 * self.damageTickRate

        for k, v in pairs(self.heliModules.Engine) do
            v2 = v:GetAttribute("Health")

            if v2 and v2 > 0 then
                damageown = game.ReplicatedStorage.damageown
                v1 = math.max(0, v2 - v3)

                damageown:FireServer(v, v1, v3)
            end
        end
    end
end

function u0:ApplyOverheatDamage(a2) -- Line: 93
    if self.heliModules and self.heliModules.Engine then
        local damageown, v1, v2

        if self.temperature <= self.maxOperatingTemp then
            return
        end

        self.overheatDamageTimer = self.overheatDamageTimer + a2

        if self.overheatDamageTimer < self.damageTickRate then
            return
        end

        self.overheatDamageTimer = 0
        local v3 = (self.temperature - self.maxOperatingTemp)
            / (self.criticalTemp - self.maxOperatingTemp)
            * 15
            * self.damageTickRate

        for k, v in pairs(self.heliModules.Engine) do
            v2 = v:GetAttribute("Health")

            if v2 and v2 > 0 then
                damageown = game.ReplicatedStorage.damageown
                v1 = math.max(0, v2 - v3)

                damageown:FireServer(v, v1, v3)
            end
        end
    end
end

function u0:CheckRepairCooldown() -- Line: 113
    local HealthPercent = self:GetHealthPercent()

    if self.lastHealthPercent and self.lastHealthPercent + 0.001 < HealthPercent then
        local idleTemp = self.isOn and self.idleTemp or self.ambientTemp

        if idleTemp < self.temperature then
            self.temperature = idleTemp
        end

        self.overheatDamageTimer = 0
    end

    self.lastHealthPercent = HealthPercent
end

function u0:UpdateTemperature(a2, a3) -- Line: 127
    if not self.isOn then
        self.temperature = math.max(self.ambientTemp, self.temperature - (self.temperature - self.ambientTemp) * 0.015 * a3)
        return
    end

    self.temperature = self.temperature
        + 150 * (0.3 + self.engineRPM / self.maxEngineRPM * 0.7) * a3
    self.temperature = self.temperature
        - (self.temperature - self.ambientTemp) * 0.25 * a2 * a3
    self.temperature = math.clamp(self.temperature, self.ambientTemp, self.criticalTemp)

    self:ApplyOverheatDamage(a3)
end

function u0:UpdateGovernor(a2, a3) -- Line: 147
    if not self.rotorEngaged then
        self.throttle = 0.8
        self.throttleIntegral = 0
        self.lastRPMError = nil

        return
    end

    local v1 = self.targetRPM - a2
    self.throttleIntegral = math.clamp(self.throttleIntegral + v1 * a3, -50, 50)
    local v2 = (self.lastRPMError or v1) - v1
    self.lastRPMError = v1
    self.throttle = math.clamp(0.5 + (v1 * self.pidGains.kP + self.throttleIntegral * self.pidGains.kI + v2 * self.pidGains.kD), 0, 1)
end

function u0:UpdateEngineRPM(a2) -- Line: 173
    local v1 = self.maxEngineRPM * 0.8 + self.throttle * (self.maxEngineRPM * 0.2)
        - self.engineRPM

    if not (v1 > 0) then
        self.engineRPM = self.engineRPM + v1 * self.throttleResponseDown * a2
    else
        local v2 = 0.3 + self.engineRPM / self.maxEngineRPM * 1.5
        self.engineRPM = self.engineRPM + v1 * self.throttleResponseUp * v2 * a2
    end

    self.engineRPM = math.clamp(self.engineRPM, 0, self.maxEngineRPM)

    if not self.rotorEngaged and self.rotorEngagementRPM <= self.engineRPM then
        self.rotorEngaged = true
    end
end

function u0:CalculatePower(a2) -- Line: 196
    local v1 = self.engineRPM / self.maxEngineRPM
    local v2 = 0.4 + (self:GetHealthPercent()) * 0.6

    return v1 * self.enginePower * v2 * (a2 or 1)
end

function u0.GetEngineRPM(a1) -- Line: 204
    return a1.engineRPM
end

function u0.GetTemperature(a1) -- Line: 208
    return a1.temperature
end

function u0.IsOverheating(a1) -- Line: 212
    return a1.maxOperatingTemp < a1.temperature
end

function u0.IsRotorEngaged(a1) -- Line: 216
    return a1.rotorEngaged
end

function u0.Update(a1, a2, a3, a4, a5) -- Line: 220
    a1:CheckRepairCooldown()
    a1:ApplyOverspeedDamage(a2, a4)

    if a1.isOn and a3 then
        a1:UpdateGovernor(a2, a4)
        a1:UpdateEngineRPM(a4)
        a1:UpdateTemperature(a5, a4)

        if not a1.rotorEngaged then
            return 0
        end

        local v1 = 1

        if a1.maxOperatingTemp < a1.temperature then
            v1 = 1
                - (a1.temperature - a1.maxOperatingTemp)
                    / (a1.criticalTemp - a1.maxOperatingTemp)
                    * 0.5
        end

        return a1:CalculatePower(v1)
    end

    a1.throttle = 0
    a1.throttleIntegral = 0
    a1.rotorEngaged = false
    a1.engineRPM = math.max(0, a1.engineRPM - a1.shutdownRate * a4)

    a1:UpdateTemperature(a5, a4)

    return 0
end

function u0.SetOn(a1, a2) -- Line: 252
    a1.isOn = a2
    a1.targetRPM = a2 and a1.config.ROTOR_MAX_RPM or 0
    a1.throttleIntegral = 0
    a1.lastRPMError = nil

    if not a2 then
        a1.rotorEngaged = false
    end
end

function u0.GetThrottle(a1) -- Line: 262
    return a1.throttle
end

function u0.IsRunning(a1) -- Line: 266
    return a1.isOn
end

return u0