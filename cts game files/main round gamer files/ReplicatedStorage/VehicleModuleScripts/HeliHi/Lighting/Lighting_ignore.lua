-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.Lighting.Lighting_ignore
-- Decompile time: 9.85 ms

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
    v1.DEFAULT_STROBE_INTERVAL = a2.STROBE_INTERVAL or 1.2
    v1.DEFAULT_STROBE_DURATION = a2.STROBE_FLASH_DURATION or 0.1
    v1.BEACON_PULSE_SPEED = a2.BEACON_PULSE_SPEED or 2
    v1.STROBE_COLLECTIVE_THRESHOLD = 0.15
    v1.LANDING_LIGHT_COLLECTIVE_THRESHOLD = 0.1
    v1.navLightsEnabled = false
    v1.strobesEnabled = false
    v1.landingLightsEnabled = false
    v1.autoMode = true
    v1.engineWasRunning = false
    v1.strobesAutoEnabled = false
    v1.landingAutoEnabled = false
    v1.strobeTimer = 0
    v1.beaconTimer = 0
    v1.rpm = 0
    v1.lights = {position = {}, strobe = {}, beacon = {}, landing = {}}

    v1:FindLights()

    return v1
end

function u0:FindLights() -- Line: 43
    local Attribute, Attribute_2, Attribute_3, Light, v1
    local v2 = self

    for k, v in pairs(self.model.Parent:GetDescendants()) do
        if v:IsA("BasePart") then
            Attribute = v:GetAttribute("LightType")

            if Attribute then
                Light = v:FindFirstChildWhichIsA("Light")

                if not Light then
                    warn(string.format("Part '%s' has LightType attribute but no Light object", v.Name))
                else
                    v1 = {
                        part = v,
                        light = Light,
                        originalBrightness = Light.Brightness,
                        originalMaterial = v.Material,
                        originalTransparency = v.Transparency,
                    }

                    if Attribute == "position" then
                        table.insert(v2.lights.position, v1)
                    elseif Attribute == "strobe" then
                        Attribute_2 = v:GetAttribute("StrobeInterval") or v2.DEFAULT_STROBE_INTERVAL
                        v1.interval = Attribute_2
                        Attribute_3 = v:GetAttribute("StrobeDuration") or v2.DEFAULT_STROBE_DURATION
                        v1.duration = Attribute_3

                        table.insert(v2.lights.strobe, v1)
                    elseif Attribute == "beacon" then
                        table.insert(v2.lights.beacon, v1)
                    elseif Attribute == "landing" then
                        table.insert(v2.lights.landing, v1)
                    end

                    Light.Enabled = false
                    v.Material = Enum.Material.Glass
                    v.Transparency = 0.5
                end
            end
        end
    end
end

function u0:SetNavLights(a2) -- Line: 87
    self.navLightsEnabled = a2
    local v1, v2 = a2, self

    for k, v in pairs(self.lights.position) do
        v.light.Enabled = v1
        v.light.Brightness = v1 and v.originalBrightness or 0

        if not v1 then
            v.part.Material = Enum.Material.Glass
            v.part.Transparency = 0.5
        else
            v.part.Material = Enum.Material.Neon
            v.part.Transparency = 0
        end
    end

    if not v1 and v2.strobesEnabled then
        v2:SetStrobes(false)
    end
end

function u0:SetStrobes(a2) -- Line: 108
    if a2 and not self.navLightsEnabled then
        return
    end

    self.strobesEnabled = a2

    if not a2 then
        for k, v in pairs(self.lights.strobe) do
            v.light.Enabled = false
            v.light.Brightness = 0
            v.part.Material = Enum.Material.Glass
            v.part.Transparency = 0.5
        end
    end
end

function u0:SetLandingLights(a2) -- Line: 125
    self.landingLightsEnabled = a2
    local v1 = a2

    for k, v in pairs(self.lights.landing) do
        v.light.Enabled = v1
        v.light.Brightness = v1 and v.originalBrightness or 0

        if not v1 then
            v.part.Material = Enum.Material.Glass
            v.part.Transparency = 0.5
        else
            v.part.Material = Enum.Material.Neon
            v.part.Transparency = 0
        end
    end
end

function u0:UpdateStrobes(a2) -- Line: 142
    if self.strobesEnabled and self.navLightsEnabled then
        local duration, interval
        self.strobeTimer = self.strobeTimer + a2

        for k, v in pairs(self.lights.strobe) do
            interval = v.interval
            duration = v.duration

            if not (self.strobeTimer % interval < duration) then
                v.light.Enabled = false
                v.light.Brightness = 0
                v.part.Material = Enum.Material.Glass
                v.part.Transparency = 0.5
            else
                v.light.Enabled = true
                v.light.Brightness = v.originalBrightness
                v.part.Material = Enum.Material.Neon
                v.part.Transparency = 0
            end
        end
    end
end

function u0:UpdateBeacons(a2) -- Line: 170
    if not self.navLightsEnabled and self.rpm <= 0 then
        for k, v in pairs(self.lights.beacon) do
            v.light.Enabled = false
            v.light.Brightness = 0
            v.part.Material = Enum.Material.Glass
            v.part.Transparency = 0.5
        end

        return
    end

    self.beaconTimer = self.beaconTimer + a2
    local v1 = (math.sin(self.beaconTimer * self.BEACON_PULSE_SPEED * 3.141592653589793 * 2)
        + 1)
        / 2

    for k2, i in pairs(self.lights.beacon) do
        i.light.Enabled = true
        i.light.Brightness = i.originalBrightness * v1

        if not (v1 > 0.5) then
            i.part.Material = Enum.Material.Glass
            i.part.Transparency = 0.5 - v1 + 0.5
        else
            i.part.Material = Enum.Material.Neon
            i.part.Transparency = 1 - v1
        end
    end
end

function u0.Update(a1, a2, a3, a4, a5) -- Line: 200
    a1.rpm = a5 or 0

    if a1.autoMode then
        a1:UpdateAutomaticLights(a3, a4)
    end

    a1:UpdateStrobes(a2)
    a1:UpdateBeacons(a2)
end

function u0:UpdateAutomaticLights(a2, a3) -- Line: 211
    local v1 = a3 or 0
    local v2 = a2 or false

    if not v2 then
        if not v2 and self.engineWasRunning then
            self:SetNavLights(false)
            self:SetStrobes(false)
            self:SetLandingLights(false)

            self.strobesAutoEnabled = false
            self.landingAutoEnabled = false
        end
    elseif not self.engineWasRunning then
        self:SetNavLights(true)
    elseif not v2 and self.engineWasRunning then
        self:SetNavLights(false)
        self:SetStrobes(false)
        self:SetLandingLights(false)

        self.strobesAutoEnabled = false
        self.landingAutoEnabled = false
    end

    self.engineWasRunning = v2

    if not v2 then
        return
    end

    if self.STROBE_COLLECTIVE_THRESHOLD <= v1 and not self.strobesAutoEnabled then
        self:SetStrobes(true)

        self.strobesAutoEnabled = true
    end

    if self.LANDING_LIGHT_COLLECTIVE_THRESHOLD <= v1 and not self.landingAutoEnabled then
        self:SetLandingLights(true)

        self.landingAutoEnabled = true
    end
end

function u0.ToggleNavLights(a1) -- Line: 246
    a1:SetNavLights(not a1.navLightsEnabled)
end

function u0.ToggleStrobes(a1) -- Line: 253
    a1:SetStrobes(not a1.strobesEnabled)

    if a1.autoMode then
        a1.strobesAutoEnabled = a1.strobesEnabled
    end
end

function u0.ToggleLandingLights(a1) -- Line: 261
    a1:SetLandingLights(not a1.landingLightsEnabled)

    if a1.autoMode then
        a1.landingAutoEnabled = a1.landingLightsEnabled
    end
end

function u0:SetAutoMode(a2) -- Line: 269
    self.autoMode = a2
end

function u0.ToggleAutoMode(a1) -- Line: 274
    a1:SetAutoMode(not a1.autoMode)
end

function u0.IsAutoMode(a1) -- Line: 278
    return a1.autoMode
end

function u0.IsNavLightsEnabled(a1) -- Line: 282
    return a1.navLightsEnabled
end

function u0.IsStrobesEnabled(a1) -- Line: 286
    return a1.strobesEnabled
end

function u0.IsLandingLightsEnabled(a1) -- Line: 290
    return a1.landingLightsEnabled
end

return u0