-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.Lighting
-- Decompile time: 4.60 ms

local u0 = {}
u0.__index = u0
local heli_lights = game:GetService("ReplicatedStorage"):WaitForChild("heli_lights")

function u0.new(a1, a2, a3) -- Line: 7; upvalues: u0 (val)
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
    v1._lastReplicatedState = {}

    return v1
end

function u0:_ReplicateState() -- Line: 39; upvalues: heli_lights (val)
    local v1 = {
        nav = self.navLightsEnabled,
        strobes = self.strobesEnabled,
        landing = self.landingLightsEnabled,
        strobeTimer = self.strobeTimer,
    }
    local _lastReplicatedState = self._lastReplicatedState

    if v1.nav == _lastReplicatedState.nav
        and v1.strobes == _lastReplicatedState.strobes
        and v1.landing == _lastReplicatedState.landing then
        return
    end

    self._lastReplicatedState = v1
    heli_lights:FireServer(v1)
end

function u0:SetNavLights(a2) -- Line: 56
    self.navLightsEnabled = a2

    if not a2 and self.strobesEnabled then
        self:SetStrobes(false)
    end

    self:_ReplicateState()
end

function u0:SetStrobes(a2) -- Line: 66
    if a2 and not self.navLightsEnabled then
        return
    end

    self.strobesEnabled = a2
    self:_ReplicateState()
end

function u0:SetLandingLights(a2) -- Line: 75
    self.landingLightsEnabled = a2
    self:_ReplicateState()
end

function u0:UpdateStrobes(a2) -- Line: 80
    if self.strobesEnabled and self.navLightsEnabled then
        self.strobeTimer = self.strobeTimer + a2
    end
end

function u0:UpdateBeacons(a2) -- Line: 88
    if not self.navLightsEnabled and self.rpm <= 0 then
        return
    end

    self.beaconTimer = self.beaconTimer + a2
end

function u0.Update(a1, a2, a3, a4, a5) -- Line: 96
    a1.rpm = a5 or 0

    if a1.autoMode then
        a1:UpdateAutomaticLights(a3, a4)
    end

    a1:UpdateStrobes(a2)
    a1:UpdateBeacons(a2)
end

function u0:UpdateAutomaticLights(a2, a3) -- Line: 107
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

function u0.ToggleNavLights(a1) -- Line: 142
    a1:SetNavLights(not a1.navLightsEnabled)
end

function u0.ToggleStrobes(a1) -- Line: 149
    a1:SetStrobes(not a1.strobesEnabled)

    if a1.autoMode then
        a1.strobesAutoEnabled = a1.strobesEnabled
    end
end

function u0.ToggleLandingLights(a1) -- Line: 157
    a1:SetLandingLights(not a1.landingLightsEnabled)

    if a1.autoMode then
        a1.landingAutoEnabled = a1.landingLightsEnabled
    end
end

function u0:SetAutoMode(a2) -- Line: 165
    self.autoMode = a2
end

function u0.ToggleAutoMode(a1) -- Line: 170
    a1:SetAutoMode(not a1.autoMode)
end

function u0.IsAutoMode(a1) -- Line: 174
    return a1.autoMode
end

function u0.IsNavLightsEnabled(a1) -- Line: 178
    return a1.navLightsEnabled
end

function u0.IsStrobesEnabled(a1) -- Line: 182
    return a1.strobesEnabled
end

function u0.IsLandingLightsEnabled(a1) -- Line: 186
    return a1.landingLightsEnabled
end

return u0